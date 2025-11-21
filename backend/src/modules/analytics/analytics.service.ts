import {
    ForbiddenException,
    Injectable,
    NotFoundException,
} from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model, Types } from 'mongoose';
import { StatusHistoryService } from '../status-history/status-history.service';
import { Subject, SubjectDocument } from '../subjects/schemas/subject.schema';
import { User, UserDocument } from '../users/schemas/user.schema';

@Injectable()
export class AnalyticsService {
  constructor(
    @InjectModel(Subject.name) private subjectModel: Model<SubjectDocument>,
    @InjectModel(User.name) private userModel: Model<UserDocument>,
    private statusHistoryService: StatusHistoryService,
  ) {}

  async getStudentAnalytics(userId: string, userRole: string, studentId: string) {
    // Verify access
    if (userRole === 'student' && studentId !== userId) {
      throw new ForbiddenException('Students can only view their own analytics');
    }

    if (userRole === 'parent') {
      const parent = await this.userModel.findById(userId);
      const isChild = parent.children?.some(
        (childId) => childId.toString() === studentId,
      );

      if (!isChild) {
        throw new ForbiddenException('You can only view analytics for your children');
      }
    }

    const student = await this.userModel.findById(studentId);
    if (!student) {
      throw new NotFoundException('Student not found');
    }

    // Get all subjects for student
    const subjects = await this.subjectModel.find({
      studentId: new Types.ObjectId(studentId),
    });

    const total = subjects.length;
    const todo = subjects.filter((s) => s.status === 'todo').length;
    const doing = subjects.filter((s) => s.status === 'doing').length;
    const done = subjects.filter((s) => s.status === 'done').length;
    const completionRate = total > 0 ? Math.round((done / total) * 100) : 0;

    // Priority breakdown
    const priorityBreakdown = {
      low: subjects.filter((s) => s.priority === 'low').length,
      medium: subjects.filter((s) => s.priority === 'medium').length,
      high: subjects.filter((s) => s.priority === 'high').length,
    };

    // Weekly progress (last 7 days)
    const weeklyProgress = await this.getWeeklyProgress(studentId);

    // Recent activity (last 10 status changes)
    const recentHistory = await this.statusHistoryService.getStudentHistory(
      studentId,
      10,
    );

    const recentActivity = recentHistory.map((item: any) => ({
      subjectName: item.subjectId?.name || 'Unknown',
      status: item.newStatus,
      changedAt: item.changedAt,
      changedBy: item.changedBy?.name || 'Unknown',
    }));

    return {
      success: true,
      stats: {
        total,
        todo,
        doing,
        done,
        completionRate,
        weeklyProgress,
        priorityBreakdown,
        recentActivity,
      },
    };
  }

  private async getWeeklyProgress(studentId: string) {
    const sevenDaysAgo = new Date();
    sevenDaysAgo.setDate(sevenDaysAgo.getDate() - 7);

    const history = await this.statusHistoryService.getStudentHistory(studentId);

    // Filter history from last 7 days and count 'done' completions
    const weeklyData = new Map<string, number>();

    for (let i = 0; i < 7; i++) {
      const date = new Date();
      date.setDate(date.getDate() - i);
      const dateStr = date.toISOString().split('T')[0];
      weeklyData.set(dateStr, 0);
    }

    history.forEach((item: any) => {
      const itemDate = new Date(item.changedAt);
      if (itemDate >= sevenDaysAgo && item.newStatus === 'done') {
        const dateStr = itemDate.toISOString().split('T')[0];
        if (weeklyData.has(dateStr)) {
          weeklyData.set(dateStr, weeklyData.get(dateStr) + 1);
        }
      }
    });

    return Array.from(weeklyData.entries())
      .map(([date, completed]) => ({ date, completed }))
      .reverse();
  }
}
