import { Injectable, NotFoundException } from '@nestjs/common';
import { Prisma } from '../generated/prisma/client';
import { PrismaService } from '../prisma/prisma.service';

export interface DeviceFilterParams {
  category?: string;
  protocol?: string;
  q?: string;
}

@Injectable()
export class DevicesService {
  constructor(private readonly prisma: PrismaService) {}

  async findCategories() {
    return this.prisma.category.findMany({
      select: { id: true, code: true, title: true },
      orderBy: { title: 'asc' },
    });
  }

  async findDevices(filters: DeviceFilterParams) {
    const where: Prisma.DeviceWhereInput = {};

    if (filters.category?.trim()) {
      where.category = { code: filters.category.trim() };
    }

    if (filters.protocol?.trim()) {
      where.protocol = { contains: filters.protocol.trim() };
    }

    if (filters.q?.trim()) {
      const search = filters.q.trim();
      where.OR = [
        { name: { contains: search } },
        { protocol: { contains: search } },
        { unit: { contains: search } },
      ];
    }

    return this.prisma.device.findMany({
      where,
      select: {
        id: true,
        name: true,
        protocol: true,
        unit: true,
        category: {
          select: { id: true, code: true, title: true },
        },
      },
      orderBy: { id: 'asc' },
    });
  }

  async findOneDevice(id: number) {
    const device = await this.prisma.device.findUnique({
      where: { id },
      select: {
        id: true,
        name: true,
        protocol: true,
        unit: true,
        category: {
          select: { id: true, code: true, title: true },
        },
      },
    });

    if (!device) {
      throw new NotFoundException(`Пристрій з ID ${id} не знайдено`);
    }

    return device;
  }
}