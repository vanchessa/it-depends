import {
  CanActivate,
  ExecutionContext,
  Injectable,
  ServiceUnavailableException,
  UnauthorizedException,
} from '@nestjs/common';
import type { Request } from 'express';
import { readSession, readSessionConfig } from './admin-session';

export type AdminRequest = Request & { adminLogin: string };

@Injectable()
export class AdminSessionGuard implements CanActivate {
  canActivate(context: ExecutionContext): boolean {
    const config = readSessionConfig();
    if (!config) {
      throw new ServiceUnavailableException('Sign-in is not available.');
    }

    const request = context.switchToHttp().getRequest<AdminRequest>();
    const header = request.header('authorization') ?? '';
    const token = header.startsWith('Bearer ')
      ? header.slice('Bearer '.length)
      : '';
    const session = token ? readSession(token, config.secret) : null;
    if (!session || session.login !== config.login) {
      throw new UnauthorizedException('Session expired.');
    }

    request.adminLogin = session.login;
    return true;
  }
}
