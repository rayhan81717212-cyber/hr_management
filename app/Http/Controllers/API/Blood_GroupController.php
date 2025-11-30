<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Blood_Group;

class Blood_GroupController extends Controller
{
    /**
     * Display a listing of the resource.
     */
   public function index(){

        $blood_group = Blood_Group::all();
        return response()->json([
            'status' => true,
            'data' => $blood_group
        ], 200);
    }
    public function store(Request $request)
    {
        $request->validate([
            'blood_group' => 'required|string|max:255'
        ]);

         Blood_Group::create([
            'blood_group' => $request->blood_group
        ]);

        return response()->json([
            'status' => true,
            'message' => 'Blood Group created successfully',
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
