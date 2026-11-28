<?php

namespace Database\Factories;

use App\Models\Employee;
use Illuminate\Database\Eloquent\Factories\Factory;

class EmployeeFactory extends Factory
{
    protected $model = Employee::class;

    public function definition(): array
    {
        return [
            'employee_code' => 'EMP' . fake()->unique()->randomNumber(4, true),
            'name' => fake()->name(),
            'email' => fake()->unique()->safeEmail(),
            'designation' => fake()->jobTitle(),
            'joining_date' => fake()->dateTimeBetween('-10 years', '-1 year'),
            'is_active' => fake()->boolean(80),
        ];
    }
}
