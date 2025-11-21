import {
    Body,
    Controller,
    Delete,
    Get,
    Param,
    Patch,
    Post,
    UseGuards,
} from '@nestjs/common';
import { CurrentUser } from '../../common/decorators/current-user.decorator';
import { Roles } from '../../common/decorators/roles.decorator';
import { JwtAuthGuard } from '../../common/guards/jwt-auth.guard';
import { RolesGuard } from '../../common/guards/roles.guard';
import { ApproveLinkDto } from './dto/approve-link.dto';
import { LinkRequestDto } from './dto/link-request.dto';
import { UpdateUserDto } from './dto/update-user.dto';
import { UsersService } from './users.service';

@Controller('users')
@UseGuards(JwtAuthGuard, RolesGuard)
export class UsersController {
  constructor(private readonly usersService: UsersService) {}

  @Get('profile')
  async getProfile(@CurrentUser('userId') userId: string) {
    return this.usersService.getProfile(userId);
  }

  @Patch('profile')
  async updateProfile(
    @CurrentUser('userId') userId: string,
    @Body() updateUserDto: UpdateUserDto,
  ) {
    return this.usersService.updateProfile(userId, updateUserDto);
  }

  @Post('link-request')
  @Roles('student')
  async createLinkRequest(
    @CurrentUser('userId') userId: string,
    @Body() linkRequestDto: LinkRequestDto,
  ) {
    return this.usersService.createLinkRequest(userId, linkRequestDto);
  }

  @Post('approve-link')
  @Roles('parent')
  async approveLinkRequest(
    @CurrentUser('userId') userId: string,
    @Body() approveLinkDto: ApproveLinkDto,
  ) {
    return this.usersService.approveLinkRequest(userId, approveLinkDto.requestCode);
  }

  @Get('children')
  @Roles('parent')
  async getChildren(@CurrentUser('userId') userId: string) {
    return this.usersService.getChildren(userId);
  }

  @Delete('children/:childId')
  @Roles('parent')
  async removeChildLink(
    @CurrentUser('userId') userId: string,
    @Param('childId') childId: string,
  ) {
    return this.usersService.removeChildLink(userId, childId);
  }
}
