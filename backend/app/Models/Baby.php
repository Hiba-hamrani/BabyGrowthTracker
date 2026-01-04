<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Baby extends Model
{
    use HasFactory;

    protected $fillable = [
        'user_id',
        'name',
        'birth_date',
        'gender',
        'photo_url',
    ];

    protected $casts = [
        'birth_date' => 'date',
    ];

    public function user()
    {
        return $this->belongsTo(User::class);
    }

    public function growthRecords()
    {
        return $this->hasMany(GrowthRecord::class);
    }

    public function vaccinations()
    {
        return $this->hasMany(Vaccination::class);
    }

    public function appointments()
    {
        return $this->hasMany(Appointment::class);
    }

    public function feedings()
    {
        return $this->hasMany(Feeding::class);
    }

    public function sleepRecords()
    {
        return $this->hasMany(SleepRecord::class);
    }

    public function diaperChanges()
    {
        return $this->hasMany(DiaperChange::class);
    }
}
