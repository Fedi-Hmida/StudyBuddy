import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { Document, Types } from 'mongoose';

export type UserDocument = User & Document;

@Schema({ timestamps: true })
export class User {
  @Prop({ required: true, trim: true })
  name: string;

  @Prop({ required: true, unique: true, lowercase: true, trim: true })
  email: string;

  @Prop({ required: true, select: false })
  password: string;

  @Prop({ required: true, enum: ['student', 'parent'] })
  role: string;

  // Student-specific fields
  @Prop({ 
    required: function() { 
      return this.role === 'student'; 
    } 
  })
  grade?: string;

  @Prop({ type: Types.ObjectId, ref: 'User', default: null })
  parentId?: Types.ObjectId;

  // Parent-specific fields
  @Prop({ type: [{ type: Types.ObjectId, ref: 'User' }], default: [] })
  children?: Types.ObjectId[];

  // Common fields
  @Prop({ default: false })
  isVerified: boolean;

  @Prop()
  profilePicture?: string;

  @Prop()
  refreshToken?: string;
}

export const UserSchema = SchemaFactory.createForClass(User);

// Indexes for performance
UserSchema.index({ email: 1 });
UserSchema.index({ role: 1 });
UserSchema.index({ parentId: 1 });
UserSchema.index({ children: 1 });
