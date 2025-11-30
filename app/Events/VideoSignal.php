<?php

namespace App\Events;

use Illuminate\Broadcasting\Channel;
use Illuminate\Contracts\Broadcasting\ShouldBroadcast;
use Illuminate\Queue\SerializesModels;

class VideoSignal implements ShouldBroadcast
{
    use SerializesModels;

    public $data;
    public $receiverId;

    public function __construct($data, $receiverId)
    {
        $this->data = $data;
        $this->receiverId = $receiverId;
    }

    public function broadcastOn()
    {
        return new Channel('video-call.' . $this->receiverId);
    }
}

