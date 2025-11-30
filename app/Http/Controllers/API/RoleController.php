<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Role;

class RoleController extends Controller
{
    public function index(){

        $role = Role::all();
        return response()->json([
            'status' => true,
            'data' => $role
        ], 200);
    }
    public function store(Request $request)
    {
        $request->validate([
            'name' => 'required|string|max:255'
        ]);

        $role = Role::create([
            'name' => $request->name
        ]);

        return response()->json([
            'status' => true,
            'message' => 'Role created successfully',
        ], 201);
    }
}
