import { Controller, Get, Param, ParseIntPipe, Query } from '@nestjs/common';
import { ApiQuery, ApiTags } from '@nestjs/swagger';
import { DevicesService } from './devices.service';

@ApiTags('SCADA')
@Controller()
export class DevicesController {
  constructor(private readonly devicesService: DevicesService) {}

  @Get('categories')
  getCategories() {
    return this.devicesService.findCategories();
  }

  @Get('devices')
  @ApiQuery({
    name: 'category',
    required: false,
    description: 'Код категорії (наприклад: 01, 02, 03)',
  })
  @ApiQuery({
    name: 'protocol',
    required: false,
    description: 'Протокол звʼязку (наприклад: Modbus, 4-20mA, HART)',
  })
  @ApiQuery({
    name: 'q',
    required: false,
    description: 'Пошук за назвою, протоколом або одиницями вимірювання',
  })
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