<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\User;
use App\Models\Department;
use Illuminate\Support\Facades\Hash;

class UserController extends Controller
{

    public function index (){

        $user = User::from('users as u')
                ->select('u.employee_name', 'd.name as department', 'p.position_name as position', 'u.photo')
                ->join('department as d', 'd.id', '=', 'u.departments_id')
                ->join('position as p', 'p.id', '=', 'u.positions_id')
                ->get();
    
        return response()->json([
            'status' => "success",
            'data'=> $user
        ], 200);
    }


    public function store(Request $request)
    {   
        // return response()->json([
        //     'file' => $request->file('photo') ? $request->file('photo')->getClientOriginalName() : 'missing'
        // ]);
    //    $user = $request->all();
        // $request->validate([
        //     'employee_name'       => 'required|string|max:255',
        //     'positions_id'        => 'required|integer|exists:positions,id',
        //     'departments_id'      => 'required|integer|exists:departments,id',
        //     'join_date'           => 'required|date',
        //     'date_of_birth'       => 'required|date',
        //     'email'               => 'required|email|unique:users,email',
        //     'employee_address'    => 'required|string',
        //     'employee_contact'    => 'required|string|max:20',
        //     'blood_group'         => 'nullable|string|max:10',
        //     'employee_status_id'  => 'required|integer',
        //     'current_salary'      => 'required|numeric',
        //     'employee_gender'     => 'required|in:male,female',
        //     'employee_role_id'    => 'required|integer',
        //     'password'            => 'required|string|min:6',
        //     'photo'               => 'nullable|image|mimes:jpeg,png,jpg,gif|max:2048'
        // ]);

        $photo = $request->hasFile("photo") ? $request->file('photo')->store("user", 'public') : null;

        $user = User::create([
            'employee_name'       => $request->employee_name,
            'positions_id'        => $request->positions_id,
            'departments_id'      => $request->departments_id,
            'join_date'           => $request->join_date,
            'date_of_birth'       => $request->date_of_birth,
            'email'               => $request->email,
            'employee_address'    => $request->employee_address,
            'employee_contact'    => $request->employee_contact,
            'blood_group'         => $request->blood_group,
            'employee_status_id'  => $request->employee_status_id,
            'current_salary'      => $request->current_salary,
            'employee_gender'     => $request->employee_gender,
            'employee_role_id'    => $request->employee_role_id,
            'password'            => Hash::make($request->password),
            'photo'               => $photo
        ]);

        return response()->json([
            'status' => 'success',
            'data' => $user
        ], 201);
    }
}
