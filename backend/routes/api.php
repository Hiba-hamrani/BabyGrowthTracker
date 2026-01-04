<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\BabyController;
use App\Http\Controllers\Api\SyncController;

// Public routes
Route::post('/register', [AuthController::class, 'register']);
Route::post('/login', [AuthController::class, 'login']);

// Protected routes (Sanctum)
Route::middleware('auth:sanctum')->group(function () {
    Route::get('/user', [AuthController::class, 'user']);
    Route::put('/user/profile', [AuthController::class, 'updateProfile']);
    Route::put('/user/password', [AuthController::class, 'updatePassword']);

    // Monthly Info
    Route::get('/monthly-infos', [\App\Http\Controllers\Api\MonthlyInfoController::class, 'index']);

    // Baby CRUD
    Route::apiResource('babies', BabyController::class);

    // Sync
    Route::post('/sync', [SyncController::class, 'sync']);

    // Daily Tracking
    Route::post('/feedings', [\App\Http\Controllers\Api\DailyTrackingController::class, 'storeFeeding']);
    Route::post('/sleep-records', [\App\Http\Controllers\Api\DailyTrackingController::class, 'storeSleep']);
    Route::post('/diaper-changes', [\App\Http\Controllers\Api\DailyTrackingController::class, 'storeDiaper']);
    Route::get('/daily-tracking/{baby_id}', [\App\Http\Controllers\Api\DailyTrackingController::class, 'getDailySummary']);

    // Delete Routes
    Route::delete('/feedings/{id}', [\App\Http\Controllers\Api\DailyTrackingController::class, 'deleteFeeding']);
    Route::delete('/sleep-records/{id}', [\App\Http\Controllers\Api\DailyTrackingController::class, 'deleteSleep']);
    Route::delete('/diaper-changes/{id}', [\App\Http\Controllers\Api\DailyTrackingController::class, 'deleteDiaper']);

    // Growth, Vaccines, etc. can be added here
});
