<?php

namespace App\Http\Controllers;

use App\Models\Employee;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class EmployeeController extends Controller
{
    public function index(): JsonResponse
    {
        $employees = Employee::orderBy('joining_date', 'desc')->get();

        return response()->json(['data' => $employees]);
    }

    public function show(int $id): JsonResponse
    {
        $employee = Employee::find($id);

        if (!$employee) {
            return response()->json(['error' => 'Employee not found'], 404);
        }

        return response()->json(['data' => $employee]);
    }

    public function store(Request $request): JsonResponse
    {
        $validated = $request->validate([
            'employee_code' => 'required|string|unique:employees,employee_code',
            'name' => 'required|string|max:255',
            'email' => 'required|email|unique:employees,email',
            'designation' => 'required|string|max:255',
            'joining_date' => 'required|date',
            'is_active' => 'sometimes|boolean',
        ]);

        $employee = Employee::create($validated);

        return response()->json(['data' => $employee], 201);
    }

    public function update(Request $request, int $id): JsonResponse
    {
        $employee = Employee::find($id);

        if (!$employee) {
            return response()->json(['error' => 'Employee not found'], 404);
        }

        $validated = $request->validate([
            'employee_code' => 'sometimes|string|unique:employees,employee_code,' . $id,
            'name' => 'sometimes|string|max:255',
            'email' => 'sometimes|email|unique:employees,email,' . $id,
            'designation' => 'sometimes|string|max:255',
            'joining_date' => 'sometimes|date',
            'is_active' => 'sometimes|boolean',
        ]);

        $employee->update($validated);

        return response()->json(['data' => $employee]);
    }

    public function destroy(int $id): JsonResponse
    {
        $employee = Employee::find($id);

        if (!$employee) {
            return response()->json(['error' => 'Employee not found'], 404);
        }

        $employee->delete();

        return response()->json(null, 204);
    }
}
