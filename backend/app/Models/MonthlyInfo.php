<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class MonthlyInfo extends Model
{
    use HasFactory;

    protected $table = 'quarterly_infos'; // Mapping to the table created in migration

    protected $fillable = [
        'month_age',
        'description',
        'food_advice',
    ];
}
