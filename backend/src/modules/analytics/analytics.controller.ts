import { Controller, Get, Param, UseGuards } from '@nestjs/common';
import { CurrentUser } from '../../common/decorators/current-user.decorator';
import { JwtAuthGuard } from '../../common/guards/jwt-auth.guard';
import { RolesGuard } from '../../common/guards/roles.guard';
import { AnalyticsService } from './analytics.service';

@Controller('analytics')
@UseGuards(JwtAuthGuard, RolesGuard)
export class AnalyticsController {
  constructor(private readonly analyticsService: AnalyticsService) {}

  @Get(':studentId')
  async getStudentAnalytics(
    @CurrentUser('userId') userId: string,
    @CurrentUser('role') userRole: string,
    @Param('studentId') studentId: string,
  ) {
    return this.analyticsService.getStudentAnalytics(userId, userRole, studentId);
  }
}
