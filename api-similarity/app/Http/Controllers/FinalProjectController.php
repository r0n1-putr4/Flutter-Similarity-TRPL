<?php

namespace App\Http\Controllers;

use App\Models\FinalProject;
use Illuminate\Http\Request;

class FinalProjectController extends Controller
{
    public function index()
    {
        // Logic to retrieve and return final projects
        $finalProjects = FinalProject::all();

        return response()->json($finalProjects);
    }
    
}
