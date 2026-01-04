<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class GrowthRecord extends Model
{
    use HasFactory;

    protected $fillable = [
        'baby_id',
        'date_recorded',
        'weight_kg',
        'height_cm',
        'head_circumference_cm',
    ];

    protected $casts = [
        'date_recorded' => 'date',
        'weight_kg' => 'float',
        'height_cm' => 'float',
        'head_circumference_cm' => 'float',
    ];

    public function baby()
    {
        return $this->belongsTo(Baby::class);
    }
}
