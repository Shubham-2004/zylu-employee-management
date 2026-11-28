# Architecture - Employee Management Application

## System Architecture

```
┌──────────────────────────────────────────────────────────┐
│                    Flutter Frontend                       │
│  ┌─────────┐  ┌──────────────┐  ┌───────────────────┐   │
│  │ Screens │  │ Riverpod     │  │ API Service       │   │
│  │         │  │ Providers    │  │ (http package)    │   │
│  └────┬────┘  └──────┬───────┘  └─────────┬─────────┘   │
│       │              │                     │             │
│       └──────────────┴─────────────────────┘             │
└─────────────────────────────┬────────────────────────────┘
                              │ HTTP (JSON)
                              │
┌─────────────────────────────┴────────────────────────────┐
│                    Laravel Backend                        │
│  ┌──────────────┐  ┌─────────────┐  ┌────────────────┐  │
│  │ API Routes   │  │ Controllers │  │ Eloquent ORM   │  │
│  │ (api.php)    │  │             │  │ Models         │  │
│  └──────┬───────┘  └──────┬──────┘  └───────┬────────┘  │
│         │                 │                  │           │
│         └─────────────────┴──────────────────┘           │
└─────────────────────────────┬────────────────────────────┘
                              │
┌─────────────────────────────┴────────────────────────────┐
│                    SQLite Database                        │
│  ┌──────────────────────────────────────────────────┐    │
│  │  employees table                                 │    │
│  │  - id, employee_code, name, email, designation   │    │
│  │  - joining_date, is_active, created_at, updated  │    │
│  └──────────────────────────────────────────────────┘    │
└──────────────────────────────────────────────────────────┘
```

## Data Flow

1. **Flutter app starts** → Riverpod providers initialize
2. **API service fetches** → `GET /api/employees` from Laravel
3. **Laravel routes** → EmployeeController@index
4. **Controller queries** → Employee model via Eloquent
5. **Model returns** → Collection of Employee objects
6. **Controller calculates** → completed_years using Carbon
7. **Controller adds** → is_eligible flag based on business rules
8. **Response serialized** → JSON with all employee data
9. **Flutter parses** → JSON to Employee models
10. **UI renders** → Cards with green highlighting for eligible employees

## Eligibility Calculation

```
completed_years = Carbon::now()->diffInYears(joining_date, false)
is_eligible = is_active && completed_years > 5
```

The calculation uses `diffInYears()` with the `false` parameter to get the floor value,
ensuring anniversary-aware year calculation rather than calendar year subtraction.

## Project Structure

```
zylu-employee-management/
├── backend/                 # Laravel application
│   ├── app/
│   │   ├── Http/
│   │   │   └── Controllers/
│   │   │       └── EmployeeController.php
│   │   └── Models/
│   │       └── Employee.php
│   ├── database/
│   │   ├── migrations/
│   │   └── seeders/
│   ├── routes/
│   │   └── api.php
│   └── tests/
│       └── Feature/
│           └── EmployeeApiTest.php
├── frontend/                # Flutter application
│   └── lib/
│       ├── main.dart
│       ├── models/
│       │   └── employee.dart
│       ├── providers/
│       │   └── employee_provider.dart
│       ├── services/
│       │   └── api_service.dart
│       ├── screens/
│       │   └── employee_list_screen.dart
│       └── widgets/
│           └── employee_card.dart
└── docs/                    # Documentation
    ├── SPEC.md
    ├── ARCHITECTURE.md
    ├── API.md
    ├── DEVELOPMENT_PLAN.md
    └── GIT_WORKFLOW.md
```
