<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Attendance;
use App\Models\User;


class AttendanceController extends Controller
{
    public function checkIn(Request $request)
    {
        $request->validate(['employee_id' => 'required|exists:users,id']);

        $today = date('Y-m-d');

        $attendance = Attendance::updateOrCreate(
            ['employee_id' => $request->employee_id, 'check_in' => $today],
            ['check_in' => now(), 'status' => 'present']
        );

        return response()->json([
            'status' => 'success',
            'message' => 'Employee checked in successfully',
            'data' => $attendance
        ]);
    }

    public function checkOut(Request $request)
    {
        $request->validate(['employee_id' => 'required|exists:users,id']);

        $attendance = Attendance::where('employee_id', $request->employee_id)
                        ->whereDate('check_in', date('Y-m-d'))
                        ->first();

        if ($attendance) {
            $attendance->update(['check_out' => now()]);

            return response()->json([
                'status' => 'success',
                'message' => 'Employee checked out successfully',
                'data' => $attendance
            ]);
        }

        return response()->json([
            'status' => 'error',
            'message' => 'Employee has not checked in yet'
        ], 400);
    }



    public function getAttendance()
    {
        $today = date('Y-m-d');

        $employees = User::select(
                                'u.id',
                                'u.employee_name',
                                'u.photo',
                                'p.position_name as position',
                                'd.name as department'
                            )
                            ->from('users as u')
                            ->leftJoin('position as p', 'p.id', '=', 'u.positions_id')
                            ->leftJoin('department as d', 'd.id', '=', 'u.departments_id')
                            ->get();

        //  return response()->json(['status' => 'success', 'data' => $employees]);

        // map attendance info
        $attendanceData = $employees->map(function ($emp) use ($today) {
        $attendance = Attendance::where('employee_id', $emp->id)
                        ->whereDate('check_in', $today)
                        ->first();

        return [
            'id' => $emp->id,
            'employee_name' => $emp->employee_name,
            'photo' => $emp->photo,
            'position' => $emp->position ?? 'No Position',
            'department' => $emp->department ?? 'No Department',
            'check_in' => $attendance?->check_in,
            'check_out' => $attendance?->check_out,
            'status' => $attendance?->status ?? 'Absent',
        ];
    });

    return response()->json(['status' => 'success', 'data' => $attendanceData]);



    }

}
