import {
    BadRequestException,
    ForbiddenException,
    Injectable,
    NotFoundException,
} from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model, Types } from 'mongoose';
import { CodeGeneratorUtil } from '../../utils/code-generator.util';
import { LinkRequest, LinkRequestDocument } from '../link-requests/schemas/link-request.schema';
import { LinkRequestDto } from './dto/link-request.dto';
import { UpdateUserDto } from './dto/update-user.dto';
import { User, UserDocument } from './schemas/user.schema';

@Injectable()
export class UsersService {
  constructor(
    @InjectModel(User.name) private userModel: Model<UserDocument>,
    @InjectModel(LinkRequest.name) private linkRequestModel: Model<LinkRequestDocument>,
  ) {}

  async getProfile(userId: string) {
    const user = await this.userModel
      .findById(userId)
      .populate('parentId', 'name email')
      .populate('children', 'name email grade')
      .select('-password -refreshToken');

    if (!user) {
      throw new NotFoundException('User not found');
    }

    return {
      success: true,
      user,
    };
  }

  async updateProfile(userId: string, updateUserDto: UpdateUserDto) {
    const user = await this.userModel.findById(userId);

    if (!user) {
      throw new NotFoundException('User not found');
    }

    // Update allowed fields
    if (updateUserDto.name) user.name = updateUserDto.name;
    if (updateUserDto.grade && user.role === 'student') user.grade = updateUserDto.grade;
    if (updateUserDto.profilePicture) user.profilePicture = updateUserDto.profilePicture;

    await user.save();

    const updatedUser = user.toObject();
    delete updatedUser.password;
    delete updatedUser.refreshToken;

    return {
      success: true,
      message: 'Profile updated successfully',
      user: updatedUser,
    };
  }

  async createLinkRequest(studentId: string, linkRequestDto: LinkRequestDto) {
    const student = await this.userModel.findById(studentId);

    if (!student || student.role !== 'student') {
      throw new BadRequestException('Only students can send link requests');
    }

    if (student.parentId) {
      throw new BadRequestException('You are already linked to a parent');
    }

    const parent = await this.userModel.findOne({ email: linkRequestDto.parentEmail });

    if (!parent) {
      throw new NotFoundException('Parent with this email not found');
    }

    if (parent.role !== 'parent') {
      throw new BadRequestException('The specified user is not a parent');
    }

    // Check if there's already a pending request
    const existingRequest = await this.linkRequestModel.findOne({
      studentId: new Types.ObjectId(studentId),
      parentId: parent._id,
      status: 'pending',
    });

    if (existingRequest) {
      return {
        success: true,
        message: 'Link request already exists',
        requestCode: existingRequest.requestCode,
      };
    }

    // Generate unique code
    let requestCode = CodeGeneratorUtil.generateLinkCode();
    let isUnique = false;

    while (!isUnique) {
      const existing = await this.linkRequestModel.findOne({ requestCode });
      if (!existing) {
        isUnique = true;
      } else {
        requestCode = CodeGeneratorUtil.generateLinkCode();
      }
    }

    // Create link request
    const linkRequest = new this.linkRequestModel({
      studentId: new Types.ObjectId(studentId),
      parentId: parent._id,
      requestCode,
      status: 'pending',
    });

    await linkRequest.save();

    return {
      success: true,
      message: 'Link request sent successfully',
      requestCode,
    };
  }

  async approveLinkRequest(parentId: string, requestCode: string) {
    const parent = await this.userModel.findById(parentId);

    if (!parent || parent.role !== 'parent') {
      throw new BadRequestException('Only parents can approve link requests');
    }

    const linkRequest = await this.linkRequestModel.findOne({
      requestCode,
      status: 'pending',
    }).populate('studentId');

    if (!linkRequest) {
      throw new NotFoundException('Link request not found or already processed');
    }

    if (linkRequest.parentId.toString() !== parentId) {
      throw new ForbiddenException('This link request is not for you');
    }

    // Check if expired
    if (new Date() > linkRequest.expiresAt) {
      linkRequest.status = 'rejected';
      await linkRequest.save();
      throw new BadRequestException('Link request has expired');
    }

    // Update link request
    linkRequest.status = 'approved';
    await linkRequest.save();

    // Update student
    const student = await this.userModel.findById(linkRequest.studentId);
    student.parentId = new Types.ObjectId(parentId);
    await student.save();

    // Update parent
    if (!parent.children) {
      parent.children = [];
    }
    parent.children.push(linkRequest.studentId as any);
    await parent.save();

    return {
      success: true,
      message: 'Link request approved successfully',
      student: {
        _id: student._id,
        name: student.name,
        email: student.email,
        grade: student.grade,
      },
    };
  }

  async getChildren(parentId: string) {
    const parent = await this.userModel
      .findById(parentId)
      .populate('children', 'name email grade profilePicture');

    if (!parent || parent.role !== 'parent') {
      throw new BadRequestException('Only parents can view children');
    }

    return {
      success: true,
      children: parent.children || [],
    };
  }

  async removeChildLink(parentId: string, childId: string) {
    const parent = await this.userModel.findById(parentId);

    if (!parent || parent.role !== 'parent') {
      throw new BadRequestException('Only parents can remove child links');
    }

    const child = await this.userModel.findById(childId);

    if (!child || child.role !== 'student') {
      throw new NotFoundException('Child not found');
    }

    if (child.parentId?.toString() !== parentId) {
      throw new ForbiddenException('This child is not linked to you');
    }

    // Remove link
    child.parentId = null;
    await child.save();

    parent.children = parent.children.filter(
      (id) => id.toString() !== childId,
    );
    await parent.save();

    return {
      success: true,
      message: 'Child link removed successfully',
    };
  }
}
