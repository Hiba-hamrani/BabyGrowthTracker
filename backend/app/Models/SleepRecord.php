<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class SleepRecord extends Model
{
    use HasFactory;

    protected $fillable = [
        'baby_id',
        'start_time',
        'end_time',
        'notes',
    ];

    protected $casts = [
        'start_time' => 'datetime',
        'end_time' => 'datetime',
    ];

    public function baby()
    {
        return $this->belongsTo(Baby::class);
    }
}
