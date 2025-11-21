import {
    BadRequestException,
    ConflictException,
    Injectable,
    UnauthorizedException,
} from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import { JwtService } from '@nestjs/jwt';
import { InjectModel } from '@nestjs/mongoose';
import { Model } from 'mongoose';
import { BcryptUtil } from '../../utils/bcrypt.util';
import { User, UserDocument } from '../users/schemas/user.schema';
import { SignInDto } from './dto/signin.dto';
import { SignUpDto } from './dto/signup.dto';
import { JwtPayload } from './interfaces/jwt-payload.interface';

@Injectable()
export class AuthService {
  constructor(
    @InjectModel(User.name) private userModel: Model<UserDocument>,
    private jwtService: JwtService,
    private configService: ConfigService,
  ) {}

  async signUp(signUpDto: SignUpDto) {
    const { name, email, password, role, grade } = signUpDto;

    // Validate student must have grade
    if (role === 'student' && !grade) {
      throw new BadRequestException('Grade is required for students');
    }

    // Check if user already exists
    const existingUser = await this.userModel.findOne({ email });
    if (existingUser) {
      throw new ConflictException('User with this email already exists');
    }

    // Hash password
    const hashedPassword = await BcryptUtil.hashPassword(password);

    // Create user
    const user = new this.userModel({
      name,
      email,
      password: hashedPassword,
      role,
      ...(role === 'student' && { grade }),
    });

    await user.save();

    // Generate tokens
    const { accessToken, refreshToken } = await this.generateTokens({
      userId: user._id.toString(),
      email: user.email,
      role: user.role,
    });

    // Save refresh token
    user.refreshToken = refreshToken;
    await user.save();

    // Return user without password
    const userObject = user.toObject();
    delete userObject.password;
    delete userObject.refreshToken;

    return {
      success: true,
      message: 'User created successfully',
      token: accessToken,
      refreshToken,
      user: userObject,
    };
  }

  async signIn(signInDto: SignInDto) {
    const { email, password } = signInDto;

    // Find user with password field
    const user = await this.userModel.findOne({ email }).select('+password');

    if (!user) {
      throw new UnauthorizedException('Invalid email or password');
    }

    // Verify password
    const isPasswordValid = await BcryptUtil.comparePassword(
      password,
      user.password,
    );

    if (!isPasswordValid) {
      throw new UnauthorizedException('Invalid email or password');
    }

    // Generate tokens
    const { accessToken, refreshToken } = await this.generateTokens({
      userId: user._id.toString(),
      email: user.email,
      role: user.role,
    });

    // Save refresh token
    user.refreshToken = refreshToken;
    await user.save();

    // Return user without password
    const userObject = user.toObject();
    delete userObject.password;
    delete userObject.refreshToken;

    return {
      success: true,
      token: accessToken,
      refreshToken,
      user: userObject,
    };
  }

  async refreshToken(userId: string, refreshToken: string) {
    const user = await this.userModel.findById(userId);

    if (!user || user.refreshToken !== refreshToken) {
      throw new UnauthorizedException('Invalid refresh token');
    }

    const { accessToken, refreshToken: newRefreshToken } =
      await this.generateTokens({
        userId: user._id.toString(),
        email: user.email,
        role: user.role,
      });

    user.refreshToken = newRefreshToken;
    await user.save();

    return {
      success: true,
      token: accessToken,
      refreshToken: newRefreshToken,
    };
  }

  async logout(userId: string) {
    await this.userModel.findByIdAndUpdate(userId, { refreshToken: null });

    return {
      success: true,
      message: 'Logged out successfully',
    };
  }

  private async generateTokens(payload: JwtPayload) {
    const accessToken = this.jwtService.sign(payload, {
      secret: this.configService.get<string>('jwt.secret'),
      expiresIn: this.configService.get<string>('jwt.expiresIn'),
    });

    const refreshToken = this.jwtService.sign(payload, {
      secret: this.configService.get<string>('jwt.refreshSecret'),
      expiresIn: this.configService.get<string>('jwt.refreshExpiresIn'),
    });

    return { accessToken, refreshToken };
  }
}
