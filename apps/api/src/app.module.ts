import { Module } from '@nestjs/common';
import { AppController } from './app.controller';
import { AppService } from './app.service';
import { AdminAuthModule } from './admin-auth/admin-auth.module';
import { ContentModule } from './content/content.module';
import { DatabaseModule } from './database/database.module';

@Module({
  imports: [DatabaseModule, AdminAuthModule, ContentModule],
  controllers: [AppController],
  providers: [AppService],
})
export class AppModule {}
