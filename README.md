# Залікова робота: SCADA API (NestJS + Prisma 7) та фронтенд (Vue 3)

## База даних (MySQL)
Схема БД `sensors_db` спільна з Symfony-проєктом (гілка `main`). Для швидкого локального розгортання без Symfony імпортуйте файл `scada-api/sensors_db.sql` у MySQL.

## Запуск Backend (`scada-api`)
1. `cd scada-api`
2. `npm install`
3. Скопіюйте `.env.example` у `.env` та вкажіть `DATABASE_URL`
4. `npx prisma generate`
5. `npm run start:dev`
   - API: `http://localhost:3000/api`
   - Swagger UI: `http://localhost:3000/api/docs`

## Запуск Frontend (`scada-frontend`)
1. `cd scada-frontend`
2. `npm install`
3. `npm run dev` (`http://localhost:5173`)

## Основні ендпоінти
- `GET /api/health` — перевірка стану сервера
- `GET /api/categories` — список категорій обладнання
- `GET /api/devices?category=01&protocol=Modbus&q=Pt100` — фільтрація пристроїв на боці СУБД
- `GET /api/devices/:id` — отримання одного пристрою за ID
