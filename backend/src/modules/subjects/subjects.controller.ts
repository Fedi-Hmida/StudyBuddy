import {
    Body,
    Controller,
    Delete,
    Get,
    Param,
    Patch,
    Post,
    Put,
    Query,
    UseGuards,
} from '@nestjs/common';
import { CurrentUser } from '../../common/decorators/current-user.decorator';
import { JwtAuthGuard } from '../../common/guards/jwt-auth.guard';
import { RolesGuard } from '../../common/guards/roles.guard';
import { CreateSubjectDto } from './dto/create-subject.dto';
import { UpdateStatusDto } from './dto/update-status.dto';
import { UpdateSubjectDto } from './dto/update-subject.dto';
import { SubjectsService } from './subjects.service';

@Controller('subjects')
@UseGuards(JwtAuthGuard, RolesGuard)
export class SubjectsController {
  constructor(private readonly subjectsService: SubjectsService) {}

  @Post()
  async createSubject(
    @CurrentUser('userId') userId: string,
    @CurrentUser('role') userRole: string,
    @Body() createSubjectDto: CreateSubjectDto,
  ) {
    return this.subjectsService.createSubject(userId, userRole, createSubjectDto);
  }

  @Get(':studentId')
  async getSubjects(
    @CurrentUser('userId') userId: string,
    @CurrentUser('role') userRole: string,
    @Param('studentId') studentId: string,
    @Query('status') status?: string,
  ) {
    return this.subjectsService.getSubjects(userId, userRole, studentId, status);
  }

  @Get('detail/:subjectId')
  async getSubjectById(
    @CurrentUser('userId') userId: string,
    @CurrentUser('role') userRole: string,
    @Param('subjectId') subjectId: string,
  ) {
    return this.subjectsService.getSubjectById(userId, userRole, subjectId);
  }

  @Patch(':subjectId/status')
  async updateSubjectStatus(
    @CurrentUser('userId') userId: string,
    @CurrentUser('role') userRole: string,
    @Param('subjectId') subjectId: string,
    @Body() updateStatusDto: UpdateStatusDto,
  ) {
    return this.subjectsService.updateSubjectStatus(
      userId,
      userRole,
      subjectId,
      updateStatusDto,
    );
  }

  @Put(':subjectId')
  async updateSubject(
    @CurrentUser('userId') userId: string,
    @CurrentUser('role') userRole: string,
    @Param('subjectId') subjectId: string,
    @Body() updateSubjectDto: UpdateSubjectDto,
  ) {
    return this.subjectsService.updateSubject(
      userId,
      userRole,
      subjectId,
      updateSubjectDto,
    );
  }

  @Delete(':subjectId')
  async deleteSubject(
    @CurrentUser('userId') userId: string,
    @CurrentUser('role') userRole: string,
    @Param('subjectId') subjectId: string,
  ) {
    return this.subjectsService.deleteSubject(userId, userRole, subjectId);
  }

  @Get(':subjectId/history')
  async getSubjectHistory(
    @CurrentUser('userId') userId: string,
    @CurrentUser('role') userRole: string,
    @Param('subjectId') subjectId: string,
  ) {
    return this.subjectsService.getSubjectHistory(userId, userRole, subjectId);
  }
}
