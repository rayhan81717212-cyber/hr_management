<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Salary_Range extends Model
{
    protected $table = 'salary_range';

    protected $fillable = [
        'department_id',
        'position_id',
        'starting_salary',
        'ending_salary',
    ];
}
