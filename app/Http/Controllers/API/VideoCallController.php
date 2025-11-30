<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use App\Events\VideoSignal;
use Illuminate\Http\Request;

class VideoCallController extends Controller
{
    public function sendSignal(Request $request)
    {
        broadcast(new VideoSignal($request->data, $request->receiver_id));
        return response()->json(['status'=>'signal sent']);
    }
}
