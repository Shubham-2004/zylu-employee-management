# Employee Management Application

A full-stack Employee Management system built with Laravel and Flutter for the Zylu technical coding assignment.

## Features
- RESTful API for employee CRUD operations
- Employee listing with visual status indicators
- Green highlighting for employees with >5 years of active service
- Responsive Flutter UI with loading, error, and empty states
- Employee statistics dashboard
- Anniversary-aware service year calculation
- Search by name, email, or designation
- Filter chips: All / Active / Inactive / Eligible
- Tappable employee cards opening a detail bottom sheet
- Mock data fallback when the backend is unreachable (demo/screenshots)

## UI Overview

**Employee list screen**
- Large title header with refresh button
- Team overview stat cards: Total / Active / Eligible
- Search field for filtering by name, email, or designation
- Filter chips: All / Active / Inactive / Eligible
- Employee cards with green border + "Eligible for recognition" badge for eligible employees

**Employee detail bottom sheet**
- Tap any employee card to open a bottom sheet
- Shows profile avatar, name, designation, employee ID, email, joining date, years of service, and status
- Displays an eligibility callout banner

## Screenshots

### Employee list with stats and filters
![Employee list with stats and filters](docs/images/employee-list-stats.jpeg)

### Employee detail bottom sheet
![Employee detail bottom sheet](docs/images/employee-detail-sheet.jpeg)

### Eligible employees list
![Eligible employees list](docs/images/employee-eligible-list.jpeg)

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

API base URL defaults:
- Android emulator: `http://10.0.2.2:8000/api`
- iOS/Web/Desktop: `http://127.0.0.1:8000/api`
- Physical device (same WiFi): `flutter run --dart-define=API_BASE_URL=http://10.115.148.229:8000/api`

Backend for LAN testing:
```bash
cd backend
php artisan serve --host=0.0.0.0 --port=8000
```

See `frontend/lib/services/api_service.dart` for the default base URL logic.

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

## Commit History

```
*   0ae9180 merge: integrate frontend into main
|\  
| * fa1c67a chore(frontend): initialize Flutter application
* |   134e1f6 merge: integrate backend into main
|\ \  
| * 69ea3bf chore(backend): initialize Laravel application
|/  
* aee0695 chore: initialize project structure
```

## Test Results

- **Backend**: 16 tests passing (76 assertions)
  - CRUD operations: index, show, store, update, destroy
  - Validation: required fields, unique employee_code, email format
  - Error handling: 404 for non-existent employees
  - Business logic: eligibility calculation for all scenarios

## Seed Data Scenarios

| Employee | Status | Years | Eligible |
|----------|--------|-------|----------|
| EMP001 John Smith | Active | 7+ | Yes (Green) |
| EMP002 Jane Doe | Active | 2 | No |
| EMP003 Bob Wilson | Active | 5 | No (exactly 5) |
| EMP004 Alice Brown | Inactive | 8+ | No |
| EMP005 Charlie Lee | Inactive | <1 | No |
| EMP006 Sarah Connor | Active | 6+ | Yes (Green) |
| EMP007 Mike Johnson | Active | 4 | No |
| EMP008 Emily Davis | Active | 1 | No |

## Documentation
- [Specification](docs/SPEC.md)
- [Architecture](docs/ARCHITECTURE.md)
- [API Reference](docs/API.md)
- [Development Plan](docs/DEVELOPMENT_PLAN.md)
- [Git Workflow](docs/GIT_WORKFLOW.md)
