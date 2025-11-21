export class AnalyticsResponseDto {
  success: boolean;
  stats: {
    total: number;
    todo: number;
    doing: number;
    done: number;
    completionRate: number;
    weeklyProgress: Array<{
      date: string;
      completed: number;
    }>;
    priorityBreakdown: {
      low: number;
      medium: number;
      high: number;
    };
    recentActivity: Array<{
      subjectName: string;
      status: string;
      changedAt: Date;
      changedBy: string;
    }>;
  };
}
