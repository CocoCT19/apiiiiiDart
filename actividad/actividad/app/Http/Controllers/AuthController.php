<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\User;
use Illuminate\Support\Facades\Hash;

class AuthController extends Controller
{

    public function login(Request $request)
    {

        $usuario = $request->usuario;
        $password = $request->password;

        $user = User::where('usuario', $usuario)->first();

        if(!$user){
            return response()->json([
                "success" => false,
                "message" => "usuario no existe"
            ]);
        }

        if(!Hash::check($password, $user->password)){
            return response()->json([
                "success" => false,
                "message" => "password incorrecto"
            ]);
        }

        $token = bin2hex(random_bytes(32));

        return response()->json([
            "success" => true,
            "token" => $token,
            "usuario" => $user->usuario
        ]);

    }

   public function register(Request $request)
{
  
    $request->validate([
        'usuario' => 'required|string|unique:users,usuario',
        'password' => 'required|string|min:4',
    ]);


    $usuario = $request->usuario;
    $password = $request->password;


    $user = User::create([
        'usuario' => $usuario,
        'password' => Hash::make($password)
    ]);

    return response()->json([
        "success" => true,
        "message" => "usuario creado correctamente"
    ]);
}


}