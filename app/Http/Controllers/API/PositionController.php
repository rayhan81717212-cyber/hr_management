<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Position;

class PositionController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index(){

        $position = Position::from('position as p')
                    ->select('p.*', 'd.name as department_name')
                    ->join('department as d', 'p.depertment_id', '=', 'd.id')
                    ->get();
        return response()->json([
            'status' => true,
            'data' => $position
        ], 200);
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $request->validate([
            'position_name' => 'required|string|max:255',
            'depertment_id' => 'required'
        ]);

         Position::create([
            'position_name' => $request->position_name,
            'depertment_id' => $request->depertment_id
        ]);

        return response()->json([
            'status' => true,
            'message' => 'Postion created successfully',
        ], 201);
    }

    public function byDepartment($id){
        return Position::where('depertment_id',$id)->get();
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
