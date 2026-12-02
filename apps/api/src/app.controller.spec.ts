import { Test, TestingModule } from '@nestjs/testing';
import { AppController } from './app.controller';
import { AppService } from './app.service';
import { DatabaseService } from './database/database.service';

describe('AppController', () => {
  let appController: AppController;

  beforeEach(async () => {
    const app: TestingModule = await Test.createTestingModule({
      controllers: [AppController],
      providers: [
        AppService,
        {
          provide: DatabaseService,
          useValue: { configured: false, ping: () => Promise.resolve(false) },
        },
      ],
    }).compile();

    appController = app.get<AppController>(AppController);
  });

  describe('root', () => {
    it('should return hello payload', () => {
      expect(appController.getHello()).toEqual({ message: 'It Depends API' });
    });
  });

  describe('health', () => {
    it('should return ok', async () => {
      expect(await appController.getHealth()).toEqual({
        status: 'ok',
        databaseConfigured: false,
        database: 'unconfigured',
      });
    });
  });
});
