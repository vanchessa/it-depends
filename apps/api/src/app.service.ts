import { Injectable } from '@nestjs/common';
import { DatabaseService } from './database/database.service';

@Injectable()
export class AppService {
  constructor(private readonly database: DatabaseService) {}

  getHello(): { message: string } {
    return { message: 'It Depends API' };
  }

  async getHealth(): Promise<{
    status: string;
    databaseConfigured: boolean;
    database: 'unconfigured' | 'up' | 'down';
  }> {
    if (!this.database.configured) {
      return {
        status: 'ok',
        databaseConfigured: false,
        database: 'unconfigured',
      };
    }
    return {
      status: 'ok',
      databaseConfigured: true,
      database: (await this.database.ping()) ? 'up' : 'down',
    };
  }
}
