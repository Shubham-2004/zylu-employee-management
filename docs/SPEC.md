# Project Specification - Employee Management Application

## 1. Overview
A full-stack Employee Management application that fetches, displays, and manages employee data with visual eligibility highlighting based on service tenure and employment status.

## 2. Features
- RESTful API for CRUD operations on employees
- Employee listing with detailed information
- Visual highlighting of employees who have completed more than 5 years of service and are currently active
- Responsive Flutter UI with loading, error, and empty states
- Employee statistics (total count, active count)
- Anniversary-aware service year calculation

## 3. Technology Stack
- **Backend**: Laravel 10+ (PHP 8.1+)
- **Database**: SQLite
- **Frontend**: Flutter 3.x
- **State Management**: Riverpod
- **HTTP Client**: http package
- **Version Control**: Git

## 4. Business Rules
- An employee is eligible for green highlighting if:
  - `is_active == true` AND
  - `completed_years_of_service > 5` (strictly greater than)
- Employees with exactly 5 years are NOT eligible
- Inactive employees are NEVER eligible regardless of tenure
- Eligibility is calculated dynamically, not stored in the database

## 5. Employee Data Fields
- `id`: Unique identifier
- `employee_code`: Unique code (e.g., EMP001)
- `name`: Full name
- `email`: Email address
- `designation`: Job title/role
- `joining_date`: Date of joining
- `is_active`: Employment status (true/false)
- `created_at`: Record creation timestamp
- `updated_at`: Record update timestamp

## 6. API Endpoints
| Method | Path | Description |
|--------|------|-------------|
| GET | /api/employees | List all employees |
| GET | /api/employees/{id} | Get employee by ID |
| POST | /api/employees | Create employee |
| PUT | /api/employees/{id} | Update employee |
| DELETE | /api/employees/{id} | Delete employee |

## 7. Test Scenarios
1. Active employee, >5 years → GREEN
2. Active employee, <5 years → Normal
3. Active employee, =5 years → Normal
4. Inactive employee, >5 years → Normal
5. Inactive employee, <5 years → Normal
6. Validation errors for invalid data
7. 404 for non-existent employee
8. Empty list handling
9. Network error handling
