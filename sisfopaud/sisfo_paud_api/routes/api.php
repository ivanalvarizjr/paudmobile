<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\PendaftaranController;
use App\Http\Controllers\AdminController;

/*
|--------------------------------------------------------------------------
| PUBLIC ROUTES
|--------------------------------------------------------------------------
*/
Route::post('/register', [AuthController::class, 'register']);
Route::post('/login', [AuthController::class, 'login']);
Route::post('/pendaftaran', [PendaftaranController::class, 'store']);

/*
|--------------------------------------------------------------------------
| AUTHENTICATED ROUTES
|--------------------------------------------------------------------------
*/
Route::middleware('auth:sanctum')->group(function () {
    // User
    Route::get('/user', [AuthController::class, 'user']);
    Route::post('/logout', [AuthController::class, 'logout']);

    // User pendaftaran
    Route::get('/pendaftaran', [PendaftaranController::class, 'index']);
    Route::get('/pendaftaran/{id}', [PendaftaranController::class, 'show']);

    /*
    |--------------------------------------------------------------------------
    | ADMIN ROUTES (AUTH + ROLE CHECK)
    |--------------------------------------------------------------------------
    */
    Route::prefix('admin')->group(function () {
        // User Management
        Route::get('/users', [AdminController::class, 'getAllUsers']);
        Route::get('/users/{id}', [AdminController::class, 'getUser']);
        Route::post('/users', [AdminController::class, 'addUser']);
        Route::put('/users/{id}', [AdminController::class, 'updateUser']);
        Route::delete('/users/{id}', [AdminController::class, 'deleteUser']);
        
        // Pendaftaran Management
        Route::get('/pendaftaran', [AdminController::class, 'getAllPendaftaran']);
        Route::put('/pendaftaran/{id}/status', [AdminController::class, 'updateStatusPendaftaran']);
        Route::delete('/pendaftaran/{id}', [AdminController::class, 'deletePendaftaran']);
    });
});