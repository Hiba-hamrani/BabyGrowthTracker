<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Baby;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class BabyController extends Controller
{
    public function index()
    {
        // Return babies for the authenticated user
        return response()->json(Auth::user()->babies);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'birth_date' => 'required|date',
            'gender' => 'required|in:M,F',
            'photo_url' => 'nullable|string',
        ]);

        $baby = Auth::user()->babies()->create($validated);

        return response()->json($baby, 201);
    }

    public function show(Baby $baby)
    {
        $this->authorize('view', $baby);
        return response()->json($baby->load(['growthRecords', 'vaccinations']));
    }

    public function update(Request $request, Baby $baby)
    {
        $this->authorize('update', $baby);

        $validated = $request->validate([
            'name' => 'string|max:255',
            'birth_date' => 'date',
            'gender' => 'in:M,F',
            'photo_url' => 'nullable|string',
        ]);

        $baby->update($validated);

        return response()->json($baby);
    }
}
