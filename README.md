# SCADA API (NestJS + Prisma 7) & Frontend (Vue 3)

## Backend (scada-api)
1. cd scada-api
2. npm install
3. Copy .env.example to .env and configure DATABASE_URL (MySQL sensors_db)
4. npx prisma generate
5. npm run start:dev (http://localhost:3000/api)

## Frontend (scada-frontend)
1. cd scada-frontend
2. npm install
3. npm run dev (http://localhost:5173)

## Endpoints
- GET /api/health
- GET /api/categories
- GET /api/devices?category=01&protocol=Modbus&q=Pt100
- GET /api/devices/:id
