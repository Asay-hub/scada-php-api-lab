import { Controller, Get, Param, ParseIntPipe, Query } from '@nestjs/common';
import { DevicesService } from './devices.service';

@Controller()
export class DevicesController {
  constructor(private readonly devicesService: DevicesService) {}

  @Get('categories')
  getCategories() {
    return this.devicesService.findCategories();
  }

  @Get('devices')
  getDevices(
    @Query('category') category?: string,
    @Query('protocol') protocol?: string,
    @Query('q') q?: string,
  ) {
    return this.devicesService.findDevices({ category, protocol, q });
  }

  @Get('devices/:id')
  getDeviceById(@Param('id', ParseIntPipe) id: number) {
    return this.devicesService.findOneDevice(id);
  }
}