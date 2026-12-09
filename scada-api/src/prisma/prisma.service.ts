import { Injectable, OnModuleDestroy } from '@nestjs/common';
import { PrismaMariaDb } from '@prisma/adapter-mariadb';
import { PrismaClient } from '../generated/prisma/client';

@Injectable()
export class PrismaService extends PrismaClient implements OnModuleDestroy {
  constructor() {
    const databaseUrl = process.env.DATABASE_URL;
    if (!databaseUrl) {
      throw new Error('DATABASE_URL не задано у файлі .env');
    }
    const adapter = new PrismaMariaDb(databaseUrl);
    super({ adapter });
  }

  async onModuleDestroy() {
    await this.$disconnect();
  }
}