import {
  Body,
  Controller,
  Delete,
  Get,
  Param,
  Post,
  Query,
} from '@nestjs/common';
import { PublicContentService } from './public-content.service';

@Controller()
export class PublicContentController {
  constructor(private readonly content: PublicContentService) {}

  @Get('topics/:id')
  topic(@Param('id') id: string, @Query() query: Record<string, unknown>) {
    return this.content.topic(id, query);
  }

  @Get('dilemmas')
  dilemmas(@Query() query: Record<string, unknown>) {
    return this.content.listDilemmas(query);
  }

  @Get('dilemmas/day')
  day(@Query() query: Record<string, unknown>) {
    return this.content.dilemmaOfTheDay(query);
  }

  @Get('dilemmas/:slug')
  dilemma(
    @Param('slug') slug: string,
    @Query() query: Record<string, unknown>,
  ) {
    return this.content.dilemma(slug, query);
  }

  @Delete('dilemmas/day/votes')
  resetDayVote(
    @Body() body: Record<string, unknown> | undefined,
    @Query() query: Record<string, unknown>,
  ) {
    const payload = body ?? {};
    return this.content.resetDayVote({
      ...payload,
      lang: payload.lang ?? query.lang,
      date: payload.date ?? query.date,
      deviceId: payload.deviceId ?? query.deviceId,
    });
  }

  @Post('dilemmas/:slug/votes')
  vote(
    @Param('slug') slug: string,
    @Body() body: Record<string, unknown>,
    @Query() query: Record<string, unknown>,
  ) {
    return this.content.vote(slug, { ...body, lang: body.lang ?? query.lang });
  }
}
