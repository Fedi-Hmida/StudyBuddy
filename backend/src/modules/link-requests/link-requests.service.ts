import { Injectable } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model } from 'mongoose';
import { LinkRequest, LinkRequestDocument } from './schemas/link-request.schema';

@Injectable()
export class LinkRequestsService {
  constructor(
    @InjectModel(LinkRequest.name)
    private linkRequestModel: Model<LinkRequestDocument>,
  ) {}

  async getPendingRequests(parentId: string) {
    return this.linkRequestModel
      .find({ parentId, status: 'pending' })
      .populate('studentId', 'name email grade')
      .sort({ createdAt: -1 });
  }

  async cleanupExpiredRequests() {
    const now = new Date();
    return this.linkRequestModel.updateMany(
      { status: 'pending', expiresAt: { $lt: now } },
      { status: 'rejected' },
    );
  }
}
