<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Employee_Status;

class Employee_StatusController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
         $status = Employee_Status::all();
        return response()->json([
            'status' => true,
            'data' => $status
        ], 200);
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
         $request->validate([
            'status_name' => 'required|string|max:255'
        ]);

        Employee_Status::create([
            'status_name' => $request->status_name
        ]);

        return response()->json([
            'status' => true,
            'message' => 'Employee Status created successfully',
        ], 201);
    }


    /**
     * Display the specified resource.
     */
    public function show(string $id)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $id)
    {
        //
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $id)
    {
        //
    }
}
