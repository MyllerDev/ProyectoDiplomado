<?php

namespace App\Http\Controllers;

use App\Http\Requests\Auth\LoginRequest;
use App\Http\Requests\Auth\RegisterClienteRequest;
use App\Http\Resources\UserResource;
use App\Models\Cliente;
use App\Models\User;
use Illuminate\Http\JsonResponse;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;

class AuthController extends Controller
{
    /**
     * Registro de un nuevo cliente (e-commerce).
     */
    public function registerCliente(RegisterClienteRequest $request): JsonResponse
    {
        $data = $request->validated();

        return DB::transaction(function () use ($data) {

            $user = User::create([
                'nombre'   => $data['nombre'],
                'email'    => $data['email'],
                'password' => Hash::make($data['password']),
                'telefono' => $data['telefono'] ?? null,
                'direccion'=> $data['direccion'] ?? null,
                'estado'   => 'activo',
            ]);

            Cliente::create([
                'usuario_id' => $user->id,
                'nombre'     => $user->nombre,
                'email'      => $user->email,
                'telefono'   => $user->telefono,
                'direccion'  => $user->direccion,
            ]);

            $token = $user->createToken('auth_token')->plainTextToken;

            return response()->json([
                'user'  => new UserResource($user),
                'token' => $token,
            ], 201);
        });
    }

    /**
     * Login de usuario (interno o cliente).
     */
    public function login(LoginRequest $request): JsonResponse
    {
        $data = $request->validated();

        $user = User::where('email', $data['email'])->first();

        if (!$user) {
            return response()->json([
                'message' => 'Credenciales incorrectas'
            ], 401);
        }

        if ($user->estado !== 'activo') {
            return response()->json([
                'message' => 'Usuario inactivo'
            ], 403);
        }

        $token = $user->createToken('auth_token')->plainTextToken;

        return response()->json([
            'user'  => new UserResource($user),
            'token' => $token,
        ]);
    }

    /**
     * Información del usuario autenticado.
     */
    public function me(): JsonResponse
    {
        $user = auth()->user();

        return response()->json(new UserResource($user));
    }

    /**
     * Cerrar sesión (revocar solo el token actual).
     */
    public function logout(): JsonResponse
    {
        $user = auth()->user();

        if ($user && $user->currentAccessToken()) {
            $user->currentAccessToken()->delete();
        }

        return response()->json(['message' => 'Sesión cerrada correctamente']);
    }
}
