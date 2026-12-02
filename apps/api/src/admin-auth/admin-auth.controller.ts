import { Body, Controller, Get, Post, Req, UseGuards } from '@nestjs/common';
import type { Request } from 'express';
import { AdminAuthService } from './admin-auth.service';
import { AdminSessionGuard } from './admin-session.guard';
import type { AdminRequest } from './admin-session.guard';

@Controller('admin')
export class AdminAuthController {
  constructor(private readonly auth: AdminAuthService) {}

  @Post('session')
  create(@Body() body: unknown, @Req() request: Request) {
    return this.auth.login(body, request.ip ?? 'unknown');
  }

  @Get('session')
  @UseGuards(AdminSessionGuard)
  current(@Req() request: AdminRequest) {
    return { login: request.adminLogin };
  }
}
