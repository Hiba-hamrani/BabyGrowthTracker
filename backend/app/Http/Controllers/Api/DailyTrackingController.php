<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Feeding;
use App\Models\SleepRecord;
use App\Models\DiaperChange;
use App\Models\Baby;
use Carbon\Carbon;

class DailyTrackingController extends Controller
{
    // Store Feeding
    public function storeFeeding(Request $request)
    {
        $validated = $request->validate([
            'baby_id' => 'required|exists:babies,id',
            'type' => 'required|in:breast,bottle,solid',
            'side' => 'nullable|in:left,right,both',
            'quantity' => 'nullable|numeric',
            'start_time' => 'required|date',
            'end_time' => 'nullable|date',
            'notes' => 'nullable|string',
        ]);

        $feeding = Feeding::create($validated);

        return response()->json($feeding, 201);
    }

    // Store Sleep
    public function storeSleep(Request $request)
    {
        $validated = $request->validate([
            'baby_id' => 'required|exists:babies,id',
            'start_time' => 'required|date',
            'end_time' => 'nullable|date',
            'notes' => 'nullable|string',
        ]);

        $sleep = SleepRecord::create($validated);

        return response()->json($sleep, 201);
    }

    // Store Diaper
    public function storeDiaper(Request $request)
    {
        $validated = $request->validate([
            'baby_id' => 'required|exists:babies,id',
            'time' => 'required|date',
            'type' => 'required|in:urine,stool,mixed',
            'texture' => 'nullable|string',
            'color' => 'nullable|string',
            'notes' => 'nullable|string',
        ]);

        $diaper = DiaperChange::create($validated);

        return response()->json($diaper, 201);
    }

    // Get Daily Summary
    public function getDailySummary($baby_id, Request $request)
    {
        $date = $request->query('date', Carbon::today()->toDateString());

        $baby = Baby::findOrFail($baby_id);

        $feedings = Feeding::where('baby_id', $baby_id)
            ->whereDate('start_time', $date)
            ->orderBy('start_time', 'desc')
            ->get();

        $sleeps = SleepRecord::where('baby_id', $baby_id)
            ->whereDate('start_time', $date)
            ->orderBy('start_time', 'desc')
            ->get();

        $diapers = DiaperChange::where('baby_id', $baby_id)
            ->whereDate('time', $date)
            ->orderBy('time', 'desc')
            ->get();

        return response()->json([
            'date' => $date,
            'feedings' => $feedings,
            'sleep_records' => $sleeps,
            'diaper_changes' => $diapers,
        ]);
    }

    // Delete Operations
    public function deleteFeeding($id)
    {
        Feeding::findOrFail($id)->delete();
        return response()->json(['message' => 'Deleted successfully']);
    }

    public function deleteSleep($id)
    {
        SleepRecord::findOrFail($id)->delete();
        return response()->json(['message' => 'Deleted successfully']);
    }

    public function deleteDiaper($id)
    {
        DiaperChange::findOrFail($id)->delete();
        return response()->json(['message' => 'Deleted successfully']);
    }
}
