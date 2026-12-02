import { Controller, Get, Param, Query, Res, UseGuards } from '@nestjs/common';
import type { Response } from 'express';
import { AdminSessionGuard } from '../admin-auth/admin-session.guard';
import { ContentService } from './content.service';

@Controller('admin')
@UseGuards(AdminSessionGuard)
export class ContentController {
  constructor(private readonly content: ContentService) {}

  @Get('topics')
  topics(
    @Query() query: Record<string, unknown>,
    @Res({ passthrough: true }) response: Response,
  ) {
    return this.sendList(this.content.listTopics(query), response);
  }

  @Get('topics/:id')
  topic(@Param('id') id: string) {
    return this.content.getTopic(id);
  }

  @Get('dilemmas')
  dilemmas(
    @Query() query: Record<string, unknown>,
    @Res({ passthrough: true }) response: Response,
  ) {
    return this.sendList(this.content.listDilemmas(query), response);
  }

  @Get('dilemmas/:id')
  dilemma(@Param('id') id: string) {
    return this.content.getDilemma(id);
  }

  @Get('practices')
  practices(
    @Query() query: Record<string, unknown>,
    @Res({ passthrough: true }) response: Response,
  ) {
    return this.sendList(this.content.listPractices(query), response);
  }

  @Get('practices/:id')
  practice(@Param('id') id: string) {
    return this.content.getPractice(id);
  }

  private async sendList(
    result: ReturnType<ContentService['listTopics']>,
    response: Response,
  ) {
    const list = await result;
    response.setHeader('x-total-count', String(list.total));
    return list.rows;
  }
}
