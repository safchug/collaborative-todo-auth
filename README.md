# Auth Service

A NestJS-based authentication microservice for the collaborative todo/kanban application.

## Features

- ✅ User registration with email and password
- ✅ User login with JWT tokens
- ✅ JWT access and refresh token mechanism
- ✅ Password change functionality
- ✅ User profile management
- ✅ Secure password hashing with bcrypt
- ✅ Token-based authentication with Passport
- ✅ PostgreSQL database with TypeORM
- ✅ API documentation with Swagger
- ✅ Docker support
- ✅ RabbitMQ integration for event-driven architecture

## Architecture

This service follows the microservices architecture pattern and implements:

- **CQRS principles** for separation of concerns
- **Event-driven communication** via RabbitMQ
- **JWT authentication** with access and refresh tokens
- **Password security** with bcrypt hashing
- **Database migrations** with TypeORM

## Tech Stack

- **Framework**: NestJS 10
- **Database**: PostgreSQL with TypeORM
- **Authentication**: Passport JWT
- **Message Broker**: RabbitMQ
- **API Documentation**: Swagger/OpenAPI
- **Validation**: class-validator, class-transformer

## Prerequisites

- Node.js 18+
- PostgreSQL 15+
- RabbitMQ 3+ (optional, for event publishing)
- Docker & Docker Compose (optional)

## Installation

```bash
# Install dependencies
npm install

# Copy environment file
cp .env.example .env

# Update .env with your configuration
```

## Configuration

Create a `.env` file based on `.env.example`:

```env
# Application
NODE_ENV=development
PORT=3001

# Database
DB_HOST=localhost
DB_PORT=5432
DB_USERNAME=postgres
DB_PASSWORD=postgres
DB_DATABASE=auth_db

# JWT
JWT_SECRET=your-super-secret-jwt-key-change-in-production
JWT_EXPIRATION=24h
JWT_REFRESH_SECRET=your-super-secret-refresh-key-change-in-production
JWT_REFRESH_EXPIRATION=7d

# CORS
ALLOWED_ORIGINS=http://localhost:3000,http://localhost:5173

# RabbitMQ
RABBITMQ_URL=amqp://localhost:5672
RABBITMQ_QUEUE=auth_events
```

## Running the Application

### Development Mode

```bash
# Start the development server
npm run start:dev
```

### Production Mode

```bash
# Build the application
npm run build

# Start the production server
npm run start:prod
```

### Using Docker

```bash
# Start all services (PostgreSQL, RabbitMQ, Auth Service)
docker-compose up -d

# View logs
docker-compose logs -f auth-service

# Stop all services
docker-compose down
```

## Database

### Migrations

```bash
# Generate a new migration
npm run migration:generate -- src/migrations/MigrationName

# Run migrations
npm run migration:run

# Revert last migration
npm run migration:revert
```

### Auto-Sync (Development Only)

In development mode, TypeORM synchronize is enabled and will automatically create/update tables based on entities.

## API Documentation

Once the application is running, access the Swagger documentation at:

```
http://localhost:3001/api/docs
```

## API Endpoints

### Authentication

| Method | Endpoint                  | Description           | Auth Required |
|--------|---------------------------|-----------------------|---------------|
| POST   | /api/v1/auth/register     | Register new user     | No            |
| POST   | /api/v1/auth/login        | Login user            | No            |
| POST   | /api/v1/auth/refresh      | Refresh access token  | No            |
| POST   | /api/v1/auth/logout       | Logout user           | Yes           |
| POST   | /api/v1/auth/change-password | Change password    | Yes           |

### Users

| Method | Endpoint                  | Description           | Auth Required |
|--------|---------------------------|-----------------------|---------------|
| GET    | /api/v1/users/profile     | Get user profile      | Yes           |
| PUT    | /api/v1/users/profile     | Update user profile   | Yes           |

## Example Requests

### Register

```bash
curl -X POST http://localhost:3001/api/v1/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "user@example.com",
    "password": "Password123",
    "displayName": "John Doe"
  }'
```

### Login

```bash
curl -X POST http://localhost:3001/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "user@example.com",
    "password": "Password123"
  }'
```

### Get Profile

```bash
curl -X GET http://localhost:3001/api/v1/users/profile \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN"
```

### Update Profile

```bash
curl -X PUT http://localhost:3001/api/v1/users/profile \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "displayName": "Jane Doe",
    "avatar": "https://example.com/avatar.jpg"
  }'
```

### Change Password

```bash
curl -X POST http://localhost:3001/api/v1/auth/change-password \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "currentPassword": "Password123",
    "newPassword": "NewPassword123"
  }'
```

### Refresh Token

```bash
curl -X POST http://localhost:3001/api/v1/auth/refresh \
  -H "Content-Type: application/json" \
  -d '{
    "refreshToken": "YOUR_REFRESH_TOKEN"
  }'
```

## Testing

```bash
# Unit tests
npm run test

# E2E tests
npm run test:e2e

# Test coverage
npm run test:cov
```

## Project Structure

```
auth-service/
├── src/
│   ├── auth/
│   │   ├── dto/
│   │   │   └── auth.dto.ts
│   │   ├── guards/
│   │   │   ├── jwt-auth.guard.ts
│   │   │   └── local-auth.guard.ts
│   │   ├── strategies/
│   │   │   ├── jwt.strategy.ts
│   │   │   └── local.strategy.ts
│   │   ├── auth.controller.ts
│   │   ├── auth.module.ts
│   │   └── auth.service.ts
│   ├── users/
│   │   ├── entities/
│   │   │   └── user.entity.ts
│   │   ├── users.controller.ts
│   │   ├── users.module.ts
│   │   └── users.service.ts
│   ├── config/
│   │   └── typeorm.config.ts
│   ├── app.module.ts
│   └── main.ts
├── .env.example
├── .eslintrc.js
├── .gitignore
├── .prettierrc
├── docker-compose.yml
├── Dockerfile
├── nest-cli.json
├── package.json
├── README.md
└── tsconfig.json
```

## Security Considerations

- Passwords are hashed using bcrypt with salt rounds
- JWT tokens have configurable expiration times
- Refresh tokens are stored hashed in the database
- All endpoints use HTTPS in production
- CORS is configured to allow only specific origins
- Input validation is enforced using class-validator
- SQL injection protection via TypeORM parameterized queries

## Event Publishing

This service publishes events to RabbitMQ for other microservices to consume:

- `user.registered` - When a new user registers
- `user.login` - When a user logs in
- `user.profile.updated` - When a user updates their profile
- `user.password.changed` - When a user changes their password

## Integration with Other Services

This auth service is designed to work with:

- **Board Service** - For board ownership and permissions
- **Task Service** - For task creation and assignment
- **Notification Service** - For user notifications
- **Presence Service** - For online/offline status

## License

MIT

## Support

For issues and questions, please create an issue in the repository.
