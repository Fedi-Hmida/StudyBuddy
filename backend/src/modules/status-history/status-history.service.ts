import { Injectable } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model, Types } from 'mongoose';
import { StatusHistory, StatusHistoryDocument } from './schemas/status-history.schema';

@Injectable()
export class StatusHistoryService {
  constructor(
    @InjectModel(StatusHistory.name)
    private statusHistoryModel: Model<StatusHistoryDocument>,
  ) {}

  async createStatusHistory(
    subjectId: string,
    studentId: string,
    previousStatus: string | undefined,
    newStatus: string,
    changedBy: string,
  ) {
    const history = new this.statusHistoryModel({
      subjectId: new Types.ObjectId(subjectId),
      studentId: new Types.ObjectId(studentId),
      previousStatus,
      newStatus,
      changedBy: new Types.ObjectId(changedBy),
      changedAt: new Date(),
    });

    return history.save();
  }

  async getSubjectHistory(subjectId: string) {
    return this.statusHistoryModel
      .find({ subjectId: new Types.ObjectId(subjectId) })
      .sort({ changedAt: -1 })
      .populate('changedBy', 'name email role')
      .exec();
  }

  async getStudentHistory(studentId: string, limit?: number) {
    const query = this.statusHistoryModel
      .find({ studentId: new Types.ObjectId(studentId) })
      .sort({ changedAt: -1 })
      .populate('subjectId', 'name')
      .populate('changedBy', 'name email role');

    if (limit) {
      query.limit(limit);
    }

    return query.exec();
  }
}
