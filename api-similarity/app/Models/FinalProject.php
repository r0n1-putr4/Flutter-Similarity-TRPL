<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class FinalProject extends Model
{
    use HasFactory; 

    protected $guarded = ['id']; // Prevent mass assignment on the 'id' field
}
