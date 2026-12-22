<?php

namespace App\Http\Controllers;

use App\Models\FinalProject;
use Illuminate\Http\Request;

class FinalProjectController extends Controller
{
    public function index()
    {
        // Logic to retrieve and return final projects
        $finalProjects = FinalProject::orderBy('id', 'DESC')->get();
        if ($finalProjects->isEmpty()) {
            return response()->json(
                [
                    'status' => false,
                    'message' => 'No final projects found'
                ]
            );
        }

        return response()->json(
            [
                'status' => true,
                'listJudulTA' => $finalProjects
            ]
        );
    }


    public function store(Request $request)
    {
        try {
            // Logic to create a new final project
            $validatedData = $this->validate($request, [
                'judul' => 'required|string|max:255',
                'abstrak' => 'required|string',
                'tahun' => 'required|integer',
                // Add other validation rules as needed
            ]);

            $insert = FinalProject::create($validatedData);

            return response()->json(
                [
                    'status' => true,
                    'message' => 'Judul Tugas Akhir berhasil ditambahkan',
                    'finalProject' => $insert
                ]
            );
        } catch (\Exception $e) {
            return response()->json(
                [
                    'status' => false,
                    'message' => $e->getMessage(),
                ]
            );
        }
    }

    public function update(Request $request, $id)
    {
        try {
            $finalProject = FinalProject::find($id);

            if (!$finalProject) {
                return response()->json(
                    [
                        'status' => false,
                        'message' => 'Judul Tugas Akhir tidak ditemukan'
                    ]
                );
            }

            $validatedData = $this->validate($request, [
                'judul' => 'sometimes|required|string|max:255',
                'abstrak' => 'sometimes|required|string',
                'tahun' => 'sometimes|required|integer',
                // Add other validation rules as needed
            ]);

            $finalProject->update($validatedData);

            return response()->json(
                [
                    'status' => true,
                    'message' => 'Judul Tugas Akhir berhasil diperbarui',
                    'finalProject' => $finalProject
                ]
            );
        } catch (\Exception $e) {
            return response()->json(
                [
                    'status' => false,
                    'message' => $e->getMessage(),
                ]
            );
        }
        // Logic to update an existing final project

    }

    public function destroy($id)
    {
        
        try {
            // Logic to delete a final project
            $finalProject = FinalProject::find($id);

            if (!$finalProject) {
                return response()->json(
                    [
                        'status' => false,
                        'message' => 'Judul Tugas Akhir tidak ditemukan'
                    ]
                );
            }

            $finalProject->delete();

            return response()->json(
                [
                    'status' => true,
                    'message' => 'Judul Tugas Akhir berhasil dihapus'
                ]
            );
        } catch (\Exception $e) {
            return response()->json(
                [
                    'status' => false,
                    'message' => $e->getMessage(),
                ]
            );
        }
    }
}
