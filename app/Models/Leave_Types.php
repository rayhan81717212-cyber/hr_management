<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Leave_Types extends Model
{
    protected $table = "leave_types";

    protected $fillable = [
        'leave_type'
    ];
}
