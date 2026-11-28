<?php

namespace Database\Seeders;

use App\Models\Employee;
use Illuminate\Database\Seeder;

class EmployeeSeeder extends Seeder
{
    public function run(): void
    {
        $today = now();

        $employees = [
            [
                'employee_code' => 'EMP001',
                'name' => 'John Smith',
                'email' => 'john.smith@company.com',
                'designation' => 'Senior Developer',
                'joining_date' => $today->copy()->subYears(7)->subMonths(2)->format('Y-m-d'),
                'is_active' => true,
            ],
            [
                'employee_code' => 'EMP002',
                'name' => 'Jane Doe',
                'email' => 'jane.doe@company.com',
                'designation' => 'Junior Developer',
                'joining_date' => $today->copy()->subYears(2)->subMonths(6)->format('Y-m-d'),
                'is_active' => true,
            ],
            [
                'employee_code' => 'EMP003',
                'name' => 'Bob Wilson',
                'email' => 'bob.wilson@company.com',
                'designation' => 'Team Lead',
                'joining_date' => $today->copy()->subYears(5)->format('Y-m-d'),
                'is_active' => true,
            ],
            [
                'employee_code' => 'EMP004',
                'name' => 'Alice Brown',
                'email' => 'alice.brown@company.com',
                'designation' => 'Project Manager',
                'joining_date' => $today->copy()->subYears(8)->subMonths(4)->format('Y-m-d'),
                'is_active' => false,
            ],
            [
                'employee_code' => 'EMP005',
                'name' => 'Charlie Lee',
                'email' => 'charlie.lee@company.com',
                'designation' => 'Intern',
                'joining_date' => $today->copy()->subMonths(3)->format('Y-m-d'),
                'is_active' => false,
            ],
            [
                'employee_code' => 'EMP006',
                'name' => 'Sarah Connor',
                'email' => 'sarah.connor@company.com',
                'designation' => 'DevOps Engineer',
                'joining_date' => $today->copy()->subYears(6)->subDays(10)->format('Y-m-d'),
                'is_active' => true,
            ],
            [
                'employee_code' => 'EMP007',
                'name' => 'Mike Johnson',
                'email' => 'mike.johnson@company.com',
                'designation' => 'QA Engineer',
                'joining_date' => $today->copy()->subYears(4)->subMonths(1)->format('Y-m-d'),
                'is_active' => true,
            ],
            [
                'employee_code' => 'EMP008',
                'name' => 'Emily Davis',
                'email' => 'emily.davis@company.com',
                'designation' => 'UI/UX Designer',
                'joining_date' => $today->copy()->subYears(1)->subMonths(8)->format('Y-m-d'),
                'is_active' => true,
            ],
        ];

        foreach ($employees as $employee) {
            Employee::create($employee);
        }
    }
}
