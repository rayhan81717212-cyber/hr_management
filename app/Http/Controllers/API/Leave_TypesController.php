<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Leave_Types;

class Leave_TypesController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
         $leave_type= Leave_Types::all();
        return response()->json([
            'status' => true,
            'data' => $leave_type
        ], 200);
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
         $request->validate([
            'leave_type' => 'required|string|max:255'
        ]);

        Leave_Types::create([
            'leave_type' => $request->leave_type
        ]);

        return response()->json([
            'status' => true,
            'message' => 'Leave Type created successfully',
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
