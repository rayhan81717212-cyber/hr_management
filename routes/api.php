<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\API\VideoCallController;
use App\Http\Controllers\API\RoleController;
use App\Http\Controllers\API\DepartmentController;
use App\Http\Controllers\API\Blood_GroupController;
use App\Http\Controllers\API\GenderController;
use App\Http\Controllers\API\Employee_StatusController;
use App\Http\Controllers\API\Leave_TypesController;
use App\Http\Controllers\API\Salary_RangeController;
use App\Http\Controllers\API\PositionController;
use App\Http\Controllers\API\UserController;
use App\Http\Controllers\API\AttendanceController;

Route::middleware('auth:sanctum')->group(function () {

    // Logged in user check
    // Route::get('/user', function (Request $request) {
    //     return $request->user();
    // });

    // WebRTC Signaling Route
    Route::post('/video/signal', [VideoCallController::class, 'sendSignal']);
});

// employee Api
Route::get('/salary_range/{position_id}', [Salary_RangeController::class, 'bySalaryRange']);
Route::apiResource('user', UserController::class);

// Attendance Api
Route::get('/attendance', [AttendanceController::class, 'getAttendance']);
Route::post('/attendance/check-in', [AttendanceController::class, 'checkIn']);
Route::post('/attendance/check-out', [AttendanceController::class, 'checkOut']);



// =========================
     //Database api start
// =========================

// Role Api
Route::ApiResource('/role', RoleController::class);

// Department Api
Route::ApiResource('/department', DepartmentController::class);

// Position Api
Route::ApiResource('/position', PositionController::class);

// Blood Api
Route::ApiResource('/blood_group', Blood_GroupController::class);

// gender Api
Route::ApiResource('/gender', GenderController::class);

// Employee Status Api
Route::ApiResource('/employee-status', Employee_StatusController::class);

// Leave Type Api
Route::ApiResource('/leave-type', Leave_TypesController::class);

// salary Range Api
Route::ApiResource('/salary-range', Salary_RangeController::class);
Route::get('/positions/{department_id}', [PositionController::class,'byDepartment']);

// ========================
     //Database api End
// ========================