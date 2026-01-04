<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class DiaperChange extends Model
{
    use HasFactory;

    protected $fillable = [
        'baby_id',
        'time',
        'type',
        'texture',
        'color',
        'notes',
    ];

    protected $casts = [
        'time' => 'datetime',
    ];

    public function baby()
    {
        return $this->belongsTo(Baby::class);
    }
}
