<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Salary_Range;

class Salary_RangeController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index(){

        $salaryRange = Salary_Range::from('salary_range as s')
                    ->select('s.*', 'd.name as department_name', 'p.position_name as position_name')
                    ->join('department as d', 's.department_id', '=', 'd.id')
                    ->join('position as p', 's.position_id', '=', 'p.id')
                    ->get();
        return response()->json([
            'status' => true,
            'data' => $salaryRange
        ], 200);
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $request->validate([
            'department_id'   => 'required|integer',
            'position_id'     => 'required|integer',
            'starting_salary' => 'required|numeric|min:0',
            'ending_salary'   => 'required|numeric|min:0|gte:starting_salary',
        ]);

         Salary_Range::create([
            'department_id' => $request->department_id,
            'position_id' => $request->position_id,
            'starting_salary' => $request->starting_salary,
            'ending_salary' => $request->ending_salary
        ]);

        return response()->json([
            'status' => true,
            'message' => 'Postion created successfully',
        ], 201);
    }

    public function bySalaryRange($id){
        return salary_range::where('position_id', $id)->get();
    }
}
