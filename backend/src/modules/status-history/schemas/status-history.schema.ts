import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { Document, Types } from 'mongoose';

export type StatusHistoryDocument = StatusHistory & Document;

@Schema({ timestamps: true })
export class StatusHistory {
  @Prop({ type: Types.ObjectId, ref: 'Subject', required: true })
  subjectId: Types.ObjectId;

  @Prop({ type: Types.ObjectId, ref: 'User', required: true })
  studentId: Types.ObjectId;

  @Prop({ enum: ['todo', 'doing', 'done'], required: false })
  previousStatus?: string;

  @Prop({ enum: ['todo', 'doing', 'done'], required: true })
  newStatus: string;

  @Prop({ type: Types.ObjectId, ref: 'User', required: true })
  changedBy: Types.ObjectId;

  @Prop({ default: Date.now })
  changedAt: Date;
}

export const StatusHistorySchema = SchemaFactory.createForClass(StatusHistory);

// Indexes for performance
StatusHistorySchema.index({ subjectId: 1, changedAt: -1 });
StatusHistorySchema.index({ studentId: 1, changedAt: -1 });
StatusHistorySchema.index({ changedBy: 1 });
