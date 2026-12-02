import { Module } from '@nestjs/common';
import { ContentController } from './content.controller';
import { ContentService } from './content.service';
import { PublicContentController } from './public-content.controller';
import { PublicContentService } from './public-content.service';

@Module({
  controllers: [ContentController, PublicContentController],
  providers: [ContentService, PublicContentService],
})
export class ContentModule {}
