# Employee Management Application

A full-stack Employee Management system built with Laravel and Flutter for the Zylu technical coding assignment.

## Features
- RESTful API for employee CRUD operations
- Employee listing with visual status indicators
- Green highlighting for employees with >5 years of active service
- Responsive Flutter UI with loading, error, and empty states
- Employee statistics dashboard
- Anniversary-aware service year calculation

## Technology Stack
- **Backend**: Laravel (PHP 8.1+)
- **Database**: SQLite
- **Frontend**: Flutter 3.x
- **State Management**: Riverpod
- **Version Control**: Git

## Project Structure
```
├── backend/          # Laravel API
├── frontend/         # Flutter app
├── docs/             # Documentation
├── .gitignore
├── .env.example
└── README.md
```

## Prerequisites
- PHP 8.1+
- Composer
- Flutter 3.x
- Git

## Backend Setup

```bash
cd backend
composer install
cp .env.example .env
php artisan key:generate
php artisan migrate --seed
php artisan serve
```

The API will be available at `http://localhost:8000/api`.

## Frontend Setup

```bash
cd frontend
flutter pub get
flutter run
```

Configure the API base URL in `lib/services/api_service.dart` to match your backend URL.

## API Endpoints

| Method | Path | Description |
|--------|------|-------------|
| GET | /api/employees | List all employees |
| GET | /api/employees/{id} | Get employee by ID |
| POST | /api/employees | Create employee |
| PUT | /api/employees/{id} | Update employee |
| DELETE | /api/employees/{id} | Delete employee |

See [docs/API.md](docs/API.md) for detailed API documentation.

## Business Rules

An employee is highlighted in **green** if BOTH conditions are met:
1. The employee is currently active (`is_active == true`)
2. The employee has completed **more than 5 years** of service (`completed_years > 5`)

Employees with exactly 5 years are NOT highlighted. Inactive employees are never highlighted.

## Git Branch Strategy
- `main` - Final stable, integrated application
- `backend` - Laravel backend development
- `frontend` - Flutter frontend development

See [docs/GIT_WORKFLOW.md](docs/GIT_WORKFLOW.md) for details.

## Documentation
- [Specification](docs/SPEC.md)
- [Architecture](docs/ARCHITECTURE.md)
- [API Reference](docs/API.md)
- [Development Plan](docs/DEVELOPMENT_PLAN.md)
- [Git Workflow](docs/GIT_WORKFLOW.md)
