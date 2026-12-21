<?php

namespace App\Http\Controllers;

use App\Models\User;
use Exception;
use Illuminate\Http\Request;

class UserController extends Controller
{
    public function login(Request $request)
    {

        try {
            $validasi = $this->validate($request, [
                "email" => 'required|string',
                "password" => 'required|string',

            ]);
            $password = md5($validasi['password']);
            $user = User::where('email', $request->email)
                ->where('password',$password)
                ->first();

            if($user){
                return response()->json([
                    'status' => true,
                    'message' => "Berhasil login",
                    'dataUser'=> $user
                ]);

            }else{
                return response()->json([
                    'status' => false,
                    'message' => "User atau Password Salah!",
                ]);

            }

        } catch (Exception $e) {
            return response()->json([
                'status' => false,
                'message' => $e->getMessage(),
            ]);
        }
    }
}
