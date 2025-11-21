import { Module } from '@nestjs/common';
import { ConfigModule } from '@nestjs/config';
import { MongooseModule } from '@nestjs/mongoose';
import { ThrottlerModule } from '@nestjs/throttler';
import configuration from './config/configuration';
import { databaseConfig } from './config/database.config';
import { AnalyticsModule } from './modules/analytics/analytics.module';
import { AuthModule } from './modules/auth/auth.module';
import { LinkRequestsModule } from './modules/link-requests/link-requests.module';
import { StatusHistoryModule } from './modules/status-history/status-history.module';
import { SubjectsModule } from './modules/subjects/subjects.module';
import { UsersModule } from './modules/users/users.module';

@Module({
  imports: [
    // Configuration
    ConfigModule.forRoot({
      isGlobal: true,
      load: [configuration],
    }),

    // Database
    MongooseModule.forRootAsync(databaseConfig),

    // Rate Limiting
    ThrottlerModule.forRoot([{
      ttl: 60000, // 60 seconds
      limit: 10, // 10 requests per ttl
    }]),

    // Feature Modules
    AuthModule,
    UsersModule,
    SubjectsModule,
    StatusHistoryModule,
    LinkRequestsModule,
    AnalyticsModule,
  ],
})
export class AppModule {}
