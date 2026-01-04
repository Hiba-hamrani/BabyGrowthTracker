<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Vaccination extends Model
{
    use HasFactory;

    protected $fillable = [
        'baby_id',
        'vaccine_id',
        'date_administered',
        'doctor_name',
        'batch_number',
        'notes',
    ];

    protected $casts = [
        'date_administered' => 'date',
    ];

    public function baby()
    {
        return $this->belongsTo(Baby::class);
    }

    public function vaccine()
    {
        return $this->belongsTo(Vaccine::class);
    }
}
