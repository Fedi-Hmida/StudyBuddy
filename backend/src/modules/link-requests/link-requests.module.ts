import { Module } from '@nestjs/common';
import { MongooseModule } from '@nestjs/mongoose';
import { LinkRequestsService } from './link-requests.service';
import { LinkRequest, LinkRequestSchema } from './schemas/link-request.schema';

@Module({
  imports: [
    MongooseModule.forFeature([
      { name: LinkRequest.name, schema: LinkRequestSchema },
    ]),
  ],
  providers: [LinkRequestsService],
  exports: [LinkRequestsService],
})
export class LinkRequestsModule {}
