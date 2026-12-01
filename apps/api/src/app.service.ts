import { Injectable } from '@nestjs/common';

@Injectable()
export class AppService {
  getHello(): { message: string } {
    return { message: 'It Depends API' };
  }

  getHealth(): { status: string; databaseConfigured: boolean } {
    return {
      status: 'ok',
      databaseConfigured: Boolean(process.env.DATABASE_URL),
    };
  }
}
