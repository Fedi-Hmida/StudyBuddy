import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { Document, Types } from 'mongoose';

export type LinkRequestDocument = LinkRequest & Document;

@Schema({ timestamps: true })
export class LinkRequest {
  @Prop({ type: Types.ObjectId, ref: 'User', required: true })
  studentId: Types.ObjectId;

  @Prop({ type: Types.ObjectId, ref: 'User', required: true })
  parentId: Types.ObjectId;

  @Prop({ enum: ['pending', 'approved', 'rejected'], default: 'pending' })
  status: string;

  @Prop({ required: true, unique: true })
  requestCode: string;

  @Prop({ default: Date.now })
  createdAt: Date;

  @Prop({ 
    type: Date,
    default: () => new Date(Date.now() + 7 * 24 * 60 * 60 * 1000) 
  })
  expiresAt: Date;
}

export const LinkRequestSchema = SchemaFactory.createForClass(LinkRequest);

// Indexes for performance
LinkRequestSchema.index({ requestCode: 1 });
LinkRequestSchema.index({ studentId: 1, parentId: 1 });
LinkRequestSchema.index({ status: 1 });
// TTL index to auto-delete expired requests
LinkRequestSchema.index({ expiresAt: 1 }, { expireAfterSeconds: 0 });
