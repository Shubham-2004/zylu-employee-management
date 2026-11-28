# API Documentation - Employee Management

## Base URL
```
http://localhost:8000/api
```

## Endpoints

### GET /api/employees
Fetch all employees.

**Request:**
```
GET /api/employees
```

**Response (200):**
```json
{
  "data": [
    {
      "id": 1,
      "employee_code": "EMP001",
      "name": "John Smith",
      "email": "john@example.com",
      "designation": "Senior Developer",
      "joining_date": "2019-01-15",
      "is_active": true,
      "completed_years": 7,
      "is_eligible": true,
      "created_at": "2024-01-01T00:00:00.000000Z",
      "updated_at": "2024-01-01T00:00:00.000000Z"
    }
  ]
}
```

---

### GET /api/employees/{id}
Fetch a specific employee by ID.

**Request:**
```
GET /api/employees/1
```

**Response (200):**
```json
{
  "data": {
    "id": 1,
    "employee_code": "EMP001",
    "name": "John Smith",
    "email": "john@example.com",
    "designation": "Senior Developer",
    "joining_date": "2019-01-15",
    "is_active": true,
    "completed_years": 7,
    "is_eligible": true,
    "created_at": "2024-01-01T00:00:00.000000Z",
    "updated_at": "2024-01-01T00:00:00.000000Z"
  }
}
```

**Response (404):**
```json
{
  "error": "Employee not found"
}
```

---

### POST /api/employees
Create a new employee.

**Request:**
```
POST /api/employees
Content-Type: application/json

{
  "employee_code": "EMP006",
  "name": "New Employee",
  "email": "new@example.com",
  "designation": "Developer",
  "joining_date": "2024-01-01",
  "is_active": true
}
```

**Response (201):**
```json
{
  "data": {
    "id": 6,
    "employee_code": "EMP006",
    "name": "New Employee",
    "email": "new@example.com",
    "designation": "Developer",
    "joining_date": "2024-01-01",
    "is_active": true,
    "completed_years": 2,
    "is_eligible": false,
    "created_at": "2024-01-01T00:00:00.000000Z",
    "updated_at": "2024-01-01T00:00:00.000000Z"
  }
}
```

**Validation Errors (422):**
```json
{
  "error": "Validation failed",
  "messages": {
    "employee_code": ["The employee code has already been taken."],
    "email": ["The email has already been taken."]
  }
}
```

**Required Fields:**
- `employee_code` (string, unique)
- `name` (string)
- `email` (string, unique, email format)
- `designation` (string)
- `joining_date` (date)

**Optional Fields:**
- `is_active` (boolean, default: true)

---

### PUT /api/employees/{id}
Update an existing employee.

**Request:**
```
PUT /api/employees/1
Content-Type: application/json

{
  "name": "Updated Name",
  "designation": "Lead Developer",
  "is_active": false
}
```

**Response (200):**
```json
{
  "data": {
    "id": 1,
    "employee_code": "EMP001",
    "name": "Updated Name",
    "email": "john@example.com",
    "designation": "Lead Developer",
    "joining_date": "2019-01-15",
    "is_active": false,
    "completed_years": 7,
    "is_eligible": false,
    "created_at": "2024-01-01T00:00:00.000000Z",
    "updated_at": "2024-01-01T00:00:00.000000Z"
  }
}
```

---

### DELETE /api/employees/{id}
Delete an employee.

**Request:**
```
DELETE /api/employees/1
```

**Response (204):** No Content

**Response (404):**
```json
{
  "error": "Employee not found"
}
```

---

## Error Responses

| Status Code | Description |
|-------------|-------------|
| 200 | Success |
| 201 | Created |
| 204 | No Content (successful delete) |
| 400 | Bad Request |
| 404 | Not Found |
| 422 | Validation Error |
| 500 | Internal Server Error |

**Error Response Format:**
```json
{
  "error": "Error message description"
}
```

For validation errors:
```json
{
  "error": "Validation failed",
  "messages": {
    "field_name": ["Error message"]
  }
}
```

## Employee Response Fields

| Field | Type | Description |
|-------|------|-------------|
| id | integer | Unique identifier |
| employee_code | string | Unique employee code |
| name | string | Full name |
| email | string | Email address |
| designation | string | Job title |
| joining_date | string (date) | Date of joining (YYYY-MM-DD) |
| is_active | boolean | Employment status |
| completed_years | integer | Years of service (calculated) |
| is_eligible | boolean | Eligible for green highlight (calculated) |
| created_at | string (datetime) | Record creation timestamp |
| updated_at | string (datetime) | Record update timestamp |
