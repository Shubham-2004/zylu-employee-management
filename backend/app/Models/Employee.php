<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Carbon\Carbon;

class Employee extends Model
{
    use HasFactory;
    protected $fillable = [
        'employee_code',
        'name',
        'email',
        'designation',
        'joining_date',
        'is_active',
    ];

    protected $casts = [
        'joining_date' => 'date',
        'is_active' => 'boolean',
    ];

    public function getCompletedYearsAttribute(): int
    {
        return $this->joining_date->diffInYears(Carbon::now());
    }

    public function getIsEligibleAttribute(): bool
    {
        return $this->is_active && $this->completed_years > 5;
    }

    public function toArray(): array
    {
        $array = parent::toArray();
        $array['completed_years'] = $this->completed_years;
        $array['is_eligible'] = $this->is_eligible;
        return $array;
    }
}
