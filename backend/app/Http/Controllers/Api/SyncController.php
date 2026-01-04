<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use App\Models\Baby;
use App\Models\GrowthRecord;
use App\Models\Vaccination;
use App\Models\Appointment;
use App\Models\BabyMilestone;

use App\Models\Feeding;
use App\Models\SleepRecord;
use App\Models\DiaperChange;

class SyncController extends Controller
{
    public function sync(Request $request)
    {
        $user = Auth::user();
        $input = $request->all();
        $syncedIds = [];

        // 1. Sync Babies (Upload)
        if (isset($input['babies']) && is_array($input['babies'])) {
            foreach ($input['babies'] as $babyData) {
                $localId = $babyData['local_id'] ?? null;

                // Create or update baby
                $baby = Baby::updateOrCreate(
                    ['user_id' => $user->id, 'name' => $babyData['name'], 'birth_date' => $babyData['birth_date']],
                    [
                        'gender' => $babyData['gender'] ?? null,
                        'photo_url' => $babyData['photo_url'] ?? null,
                    ]
                );

                if ($localId) {
                    $syncedIds['babies'][$localId] = $baby->id;
                }
            }
        }

        // 2. Sync Growth Records (Upload)
        if (isset($input['growth_records']) && is_array($input['growth_records'])) {
            foreach ($input['growth_records'] as $record) {
                $babyId = $syncedIds['babies'][$record['baby_local_id']] ?? $record['baby_id'] ?? null;
                if ($babyId) {
                    GrowthRecord::updateOrCreate(
                        ['baby_id' => $babyId, 'date_recorded' => $record['date_recorded']],
                        [
                            'weight_kg' => $record['weight_kg'] ?? null,
                            'height_cm' => $record['height_cm'] ?? null,
                            'head_circumference_cm' => $record['head_circumference_cm'] ?? null,
                        ]
                    );
                }
            }
        }

        // 3. Sync Vaccinations (Upload)
        if (isset($input['vaccinations']) && is_array($input['vaccinations'])) {
            foreach ($input['vaccinations'] as $vacc) {
                $babyId = $syncedIds['babies'][$vacc['baby_local_id']] ?? $vacc['baby_id'] ?? null;
                if ($babyId) {
                    Vaccination::updateOrCreate(
                        ['baby_id' => $babyId, 'vaccine_id' => $vacc['vaccine_id']],
                        ['date_given' => $vacc['date_given']]
                    );
                }
            }
        }

        // 4. Sync Appointments (Upload)
        if (isset($input['appointments']) && is_array($input['appointments'])) {
            foreach ($input['appointments'] as $appt) {
                $babyId = $syncedIds['babies'][$appt['baby_local_id']] ?? $appt['baby_id'] ?? null;
                if ($babyId) {
                    Appointment::updateOrCreate(
                        ['baby_id' => $babyId, 'appointment_date' => $appt['appointment_date'], 'reason' => $appt['title']],
                        [
                            'doctor_name' => $appt['doctor_name'] ?? null,
                            'notes' => $appt['notes'] ?? null,
                        ]
                    );
                }
            }
        }

        // 5. Sync Feedings (Upload)
        if (isset($input['feedings']) && is_array($input['feedings'])) {
            foreach ($input['feedings'] as $item) {
                $babyId = $syncedIds['babies'][$item['baby_local_id']] ?? $item['baby_id'] ?? null;
                if ($babyId) {
                    Feeding::updateOrCreate(
                        ['baby_id' => $babyId, 'start_time' => $item['start_time']],
                        [
                            'type' => $item['type'],
                            'side' => $item['side'] ?? null,
                            'quantity' => $item['quantity'] ?? null,
                            'end_time' => $item['end_time'] ?? null,
                            'notes' => $item['notes'] ?? null,
                        ]
                    );
                }
            }
        }

        // 6. Sync Sleep Records (Upload)
        if (isset($input['sleep_records']) && is_array($input['sleep_records'])) {
            foreach ($input['sleep_records'] as $item) {
                $babyId = $syncedIds['babies'][$item['baby_local_id']] ?? $item['baby_id'] ?? null;
                if ($babyId) {
                    SleepRecord::updateOrCreate(
                        ['baby_id' => $babyId, 'start_time' => $item['start_time']],
                        [
                            'end_time' => $item['end_time'] ?? null,
                            'notes' => $item['notes'] ?? null,
                        ]
                    );
                }
            }
        }

        // 7. Sync Diaper Changes (Upload)
        if (isset($input['diaper_changes']) && is_array($input['diaper_changes'])) {
            foreach ($input['diaper_changes'] as $item) {
                $babyId = $syncedIds['babies'][$item['baby_local_id']] ?? $item['baby_id'] ?? null;
                if ($babyId) {
                    DiaperChange::updateOrCreate(
                        ['baby_id' => $babyId, 'time' => $item['time']],
                        [
                            'type' => $item['type'],
                            'texture' => $item['texture'] ?? null,
                            'color' => $item['color'] ?? null,
                            'notes' => $item['notes'] ?? null,
                        ]
                    );
                }
            }
        }

        // 8. Fetch Latest Data to Download (for this user)
        $babies = $user->babies()
            ->with(['growthRecords', 'vaccinations', 'appointments', 'feedings', 'sleepRecords', 'diaperChanges'])
            ->get();

        return response()->json([
            'status' => 'success',
            'message' => 'Synchronisation réussie',
            'data' => [
                'babies' => $babies,
            ]
        ]);
    }
}
