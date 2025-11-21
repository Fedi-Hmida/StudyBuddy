# StudyBuddy Backend API

## Description

StudyBuddy is a collaborative study management platform backend built with NestJS, MongoDB, and TypeScript. It enables students to organize their revision tasks with visual progress tracking while parents maintain oversight and can assist by managing the study plan.

## Features

- **JWT Authentication** with refresh tokens
- **Role-Based Access Control** (Student/Parent)
- **MongoDB** with Mongoose ODM
- **Subject Management** with status tracking (To Do → Doing → Done)
- **Parent-Child Account Linking**
- **Progress Analytics**
- **Status History Tracking**
- **Rate Limiting** for security
- **Input Validation** with class-validator

## Installation

```bash
$ npm install
```

## Configuration

1. Copy `.env.example` to `.env`
2. Update the environment variables with your configuration
3. Ensure MongoDB is running

## Running the app

```bash
# development
$ npm run start

# watch mode
$ npm run start:dev

# production mode
$ npm run start:prod
```

## Test

```bash
# unit tests
$ npm run test

# e2e tests
$ npm run test:e2e

# test coverage
$ npm run test:cov
```

## API Documentation

Base URL: `http://localhost:3000/api`

### Authentication Endpoints
- `POST /api/auth/signup` - Register new user
- `POST /api/auth/signin` - Login user
- `POST /api/auth/refresh` - Refresh JWT token
- `POST /api/auth/logout` - Logout user

### User Endpoints
- `GET /api/users/profile` - Get current user profile
- `PATCH /api/users/profile` - Update user profile
- `POST /api/users/link-request` - Send parent link request (Student)
- `POST /api/users/approve-link` - Approve child link (Parent)
- `GET /api/users/children` - Get linked children (Parent)

### Subject Endpoints
- `POST /api/subjects` - Create subject
- `GET /api/subjects/:studentId` - Get all subjects for student
- `PATCH /api/subjects/:subjectId/status` - Update subject status
- `PUT /api/subjects/:subjectId` - Update subject details (Parent only)
- `DELETE /api/subjects/:subjectId` - Delete subject (Parent only)
- `GET /api/subjects/:subjectId/history` - Get status change history

### Analytics Endpoints
- `GET /api/analytics/:studentId` - Get progress statistics

## Project Structure

```
src/
├── main.ts                 # Application entry point
├── app.module.ts          # Root module
├── common/                # Shared utilities
│   ├── decorators/        # Custom decorators
│   ├── filters/           # Exception filters
│   ├── guards/            # Auth & role guards
│   ├── interceptors/      # Response transformers
│   └── pipes/             # Validation pipes
├── config/                # Configuration
├── modules/               # Feature modules
│   ├── auth/             # Authentication
│   ├── users/            # User management
│   ├── subjects/         # Subject CRUD
│   ├── status-history/   # Status tracking
│   ├── link-requests/    # Parent-child linking
│   └── analytics/        # Progress analytics
└── utils/                # Utility functions
```

## Security Features

- Password hashing with bcrypt (12 rounds)
- JWT authentication with expiry
- Refresh token mechanism
- Role-based access control (RBAC)
- Input validation on all endpoints
- Rate limiting
- CORS protection
- Environment variable management

## License

MIT
