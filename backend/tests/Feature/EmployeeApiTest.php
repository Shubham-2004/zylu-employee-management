<?php

namespace Tests\Feature;

use App\Models\Employee;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class EmployeeApiTest extends TestCase
{
    use RefreshDatabase;

    public function test_can_list_all_employees(): void
    {
        Employee::factory()->count(3)->create();

        $response = $this->getJson('/api/employees');

        $response->assertStatus(200)
            ->assertJsonCount(3, 'data')
            ->assertJsonStructure(['data' => ['*' => [
                'id', 'employee_code', 'name', 'email', 'designation',
                'joining_date', 'is_active', 'completed_years', 'is_eligible',
                'created_at', 'updated_at',
            ]]]);
    }

    public function test_can_get_employee_by_id(): void
    {
        $employee = Employee::factory()->create();

        $response = $this->getJson("/api/employees/{$employee->id}");

        $response->assertStatus(200)
            ->assertJsonPath('data.id', $employee->id)
            ->assertJsonPath('data.name', $employee->name);
    }

    public function test_returns_404_for_non_existent_employee(): void
    {
        $response = $this->getJson('/api/employees/999');

        $response->assertStatus(404)
            ->assertJsonPath('error', 'Employee not found');
    }

    public function test_can_create_employee(): void
    {
        $data = [
            'employee_code' => 'EMP100',
            'name' => 'Test Employee',
            'email' => 'test@example.com',
            'designation' => 'Developer',
            'joining_date' => '2023-01-15',
            'is_active' => true,
        ];

        $response = $this->postJson('/api/employees', $data);

        $response->assertStatus(201)
            ->assertJsonPath('data.employee_code', 'EMP100')
            ->assertJsonPath('data.name', 'Test Employee');

        $this->assertDatabaseHas('employees', ['employee_code' => 'EMP100']);
    }

    public function test_validates_required_fields_on_create(): void
    {
        $response = $this->postJson('/api/employees', []);

        $response->assertStatus(422)
            ->assertJsonValidationErrors([
                'employee_code', 'name', 'email', 'designation', 'joining_date',
            ]);
    }

    public function test_validates_unique_employee_code(): void
    {
        Employee::factory()->create(['employee_code' => 'EMP001']);

        $response = $this->postJson('/api/employees', [
            'employee_code' => 'EMP001',
            'name' => 'Duplicate',
            'email' => 'unique@example.com',
            'designation' => 'Developer',
            'joining_date' => '2023-01-01',
        ]);

        $response->assertStatus(422)
            ->assertJsonValidationErrors(['employee_code']);
    }

    public function test_validates_email_format(): void
    {
        $response = $this->postJson('/api/employees', [
            'employee_code' => 'EMP002',
            'name' => 'Bad Email',
            'email' => 'not-an-email',
            'designation' => 'Developer',
            'joining_date' => '2023-01-01',
        ]);

        $response->assertStatus(422)
            ->assertJsonValidationErrors(['email']);
    }

    public function test_can_update_employee(): void
    {
        $employee = Employee::factory()->create();

        $response = $this->putJson("/api/employees/{$employee->id}", [
            'name' => 'Updated Name',
        ]);

        $response->assertStatus(200)
            ->assertJsonPath('data.name', 'Updated Name');

        $this->assertDatabaseHas('employees', ['name' => 'Updated Name']);
    }

    public function test_returns_404_on_update_non_existent(): void
    {
        $response = $this->putJson('/api/employees/999', ['name' => 'Test']);

        $response->assertStatus(404)
            ->assertJsonPath('error', 'Employee not found');
    }

    public function test_can_delete_employee(): void
    {
        $employee = Employee::factory()->create();

        $response = $this->deleteJson("/api/employees/{$employee->id}");

        $response->assertStatus(204);
        $this->assertDatabaseMissing('employees', ['id' => $employee->id]);
    }

    public function test_returns_404_on_delete_non_existent(): void
    {
        $response = $this->deleteJson('/api/employees/999');

        $response->assertStatus(404)
            ->assertJsonPath('error', 'Employee not found');
    }

    public function test_active_employee_with_more_than_5_years_is_eligible(): void
    {
        $employee = Employee::factory()->create([
            'is_active' => true,
            'joining_date' => now()->subYears(7),
        ]);

        $response = $this->getJson("/api/employees/{$employee->id}");

        $response->assertJsonPath('data.is_eligible', true)
            ->assertJsonPath('data.completed_years', 7);
    }

    public function test_active_employee_with_exactly_5_years_is_not_eligible(): void
    {
        $employee = Employee::factory()->create([
            'is_active' => true,
            'joining_date' => now()->subYears(5),
        ]);

        $response = $this->getJson("/api/employees/{$employee->id}");

        $response->assertJsonPath('data.is_eligible', false)
            ->assertJsonPath('data.completed_years', 5);
    }

    public function test_active_employee_with_less_than_5_years_is_not_eligible(): void
    {
        $employee = Employee::factory()->create([
            'is_active' => true,
            'joining_date' => now()->subYears(2),
        ]);

        $response = $this->getJson("/api/employees/{$employee->id}");

        $response->assertJsonPath('data.is_eligible', false);
    }

    public function test_inactive_employee_with_more_than_5_years_is_not_eligible(): void
    {
        $employee = Employee::factory()->create([
            'is_active' => false,
            'joining_date' => now()->subYears(8),
        ]);

        $response = $this->getJson("/api/employees/{$employee->id}");

        $response->assertJsonPath('data.is_eligible', false);
    }

    public function test_empty_employee_list(): void
    {
        $response = $this->getJson('/api/employees');

        $response->assertStatus(200)
            ->assertJsonCount(0, 'data');
    }
}
