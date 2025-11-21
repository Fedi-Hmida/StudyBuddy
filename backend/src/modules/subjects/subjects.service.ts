import {
    BadRequestException,
    ForbiddenException,
    Injectable,
    NotFoundException,
} from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model, Types } from 'mongoose';
import { StatusHistoryService } from '../status-history/status-history.service';
import { User, UserDocument } from '../users/schemas/user.schema';
import { CreateSubjectDto } from './dto/create-subject.dto';
import { UpdateStatusDto } from './dto/update-status.dto';
import { UpdateSubjectDto } from './dto/update-subject.dto';
import { Subject, SubjectDocument } from './schemas/subject.schema';

@Injectable()
export class SubjectsService {
  constructor(
    @InjectModel(Subject.name) private subjectModel: Model<SubjectDocument>,
    @InjectModel(User.name) private userModel: Model<UserDocument>,
    private statusHistoryService: StatusHistoryService,
  ) {}

  async createSubject(
    userId: string,
    userRole: string,
    createSubjectDto: CreateSubjectDto,
  ) {
    let targetStudentId: string;

    if (userRole === 'student') {
      // Student can only create for themselves
      targetStudentId = userId;
    } else if (userRole === 'parent') {
      // Parent must specify studentId
      if (!createSubjectDto.studentId) {
        throw new BadRequestException('Parent must specify studentId');
      }

      // Verify the student is their child
      const parent = await this.userModel.findById(userId);
      const isChild = parent.children?.some(
        (childId) => childId.toString() === createSubjectDto.studentId,
      );

      if (!isChild) {
        throw new ForbiddenException('You can only create subjects for your children');
      }

      targetStudentId = createSubjectDto.studentId;
    } else {
      throw new ForbiddenException('Invalid user role');
    }

    const subject = new this.subjectModel({
      studentId: new Types.ObjectId(targetStudentId),
      name: createSubjectDto.name,
      description: createSubjectDto.description || '',
      priority: createSubjectDto.priority || 'medium',
      deadline: createSubjectDto.deadline,
      estimatedHours: createSubjectDto.estimatedHours || 0,
      createdBy: new Types.ObjectId(userId),
    });

    await subject.save();

    // Create status history
    await this.statusHistoryService.createStatusHistory(
      subject._id.toString(),
      targetStudentId,
      undefined,
      'todo',
      userId,
    );

    return {
      success: true,
      message: 'Subject created successfully',
      subject,
    };
  }

  async getSubjects(userId: string, userRole: string, studentId: string, status?: string) {
    // Verify access
    if (userRole === 'student' && studentId !== userId) {
      throw new ForbiddenException('Students can only view their own subjects');
    }

    if (userRole === 'parent') {
      const parent = await this.userModel.findById(userId);
      const isChild = parent.children?.some(
        (childId) => childId.toString() === studentId,
      );

      if (!isChild && studentId !== userId) {
        throw new ForbiddenException('You can only view subjects for your children');
      }
    }

    const filter: any = { studentId: new Types.ObjectId(studentId) };
    if (status) {
      filter.status = status;
    }

    const subjects = await this.subjectModel
      .find(filter)
      .sort({ createdAt: -1 })
      .populate('createdBy', 'name email role')
      .populate('lastModifiedBy', 'name email role');

    return {
      success: true,
      subjects,
    };
  }

  async getSubjectById(userId: string, userRole: string, subjectId: string) {
    const subject = await this.subjectModel
      .findById(subjectId)
      .populate('createdBy', 'name email role')
      .populate('lastModifiedBy', 'name email role');

    if (!subject) {
      throw new NotFoundException('Subject not found');
    }

    // Verify access
    await this.verifySubjectAccess(userId, userRole, subject.studentId.toString());

    return {
      success: true,
      subject,
    };
  }

  async updateSubjectStatus(
    userId: string,
    userRole: string,
    subjectId: string,
    updateStatusDto: UpdateStatusDto,
  ) {
    const subject = await this.subjectModel.findById(subjectId);

    if (!subject) {
      throw new NotFoundException('Subject not found');
    }

    // Verify access
    await this.verifySubjectAccess(userId, userRole, subject.studentId.toString());

    const previousStatus = subject.status;
    subject.status = updateStatusDto.status;
    subject.lastModifiedBy = new Types.ObjectId(userId);

    await subject.save();

    // Create status history
    await this.statusHistoryService.createStatusHistory(
      subject._id.toString(),
      subject.studentId.toString(),
      previousStatus,
      updateStatusDto.status,
      userId,
    );

    return {
      success: true,
      message: 'Subject status updated successfully',
      subject,
    };
  }

  async updateSubject(
    userId: string,
    userRole: string,
    subjectId: string,
    updateSubjectDto: UpdateSubjectDto,
  ) {
    // Only parents can update full subject details
    if (userRole !== 'parent') {
      throw new ForbiddenException('Only parents can update subject details');
    }

    const subject = await this.subjectModel.findById(subjectId);

    if (!subject) {
      throw new NotFoundException('Subject not found');
    }

    // Verify access
    await this.verifySubjectAccess(userId, userRole, subject.studentId.toString());

    // Update fields
    if (updateSubjectDto.name) subject.name = updateSubjectDto.name;
    if (updateSubjectDto.description !== undefined) subject.description = updateSubjectDto.description;
    if (updateSubjectDto.priority) subject.priority = updateSubjectDto.priority;
    if (updateSubjectDto.deadline !== undefined) subject.deadline = updateSubjectDto.deadline ? new Date(updateSubjectDto.deadline) : undefined;
    if (updateSubjectDto.estimatedHours !== undefined) subject.estimatedHours = updateSubjectDto.estimatedHours;
    if (updateSubjectDto.actualHours !== undefined) subject.actualHours = updateSubjectDto.actualHours;
    if (updateSubjectDto.notes !== undefined) subject.notes = updateSubjectDto.notes;

    subject.lastModifiedBy = new Types.ObjectId(userId);

    await subject.save();

    return {
      success: true,
      message: 'Subject updated successfully',
      subject,
    };
  }

  async deleteSubject(userId: string, userRole: string, subjectId: string) {
    // Only parents can delete subjects
    if (userRole !== 'parent') {
      throw new ForbiddenException('Only parents can delete subjects');
    }

    const subject = await this.subjectModel.findById(subjectId);

    if (!subject) {
      throw new NotFoundException('Subject not found');
    }

    // Verify access
    await this.verifySubjectAccess(userId, userRole, subject.studentId.toString());

    await this.subjectModel.findByIdAndDelete(subjectId);

    return {
      success: true,
      message: 'Subject deleted successfully',
    };
  }

  async getSubjectHistory(userId: string, userRole: string, subjectId: string) {
    const subject = await this.subjectModel.findById(subjectId);

    if (!subject) {
      throw new NotFoundException('Subject not found');
    }

    // Verify access
    await this.verifySubjectAccess(userId, userRole, subject.studentId.toString());

    const history = await this.statusHistoryService.getSubjectHistory(subjectId);

    return {
      success: true,
      history,
    };
  }

  private async verifySubjectAccess(userId: string, userRole: string, studentId: string) {
    if (userRole === 'student' && studentId !== userId) {
      throw new ForbiddenException('You can only access your own subjects');
    }

    if (userRole === 'parent') {
      const parent = await this.userModel.findById(userId);
      const isChild = parent.children?.some(
        (childId) => childId.toString() === studentId,
      );

      if (!isChild) {
        throw new ForbiddenException('You can only access subjects for your children');
      }
    }
  }
}
