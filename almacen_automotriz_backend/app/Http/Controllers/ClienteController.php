<?php

namespace App\Http\Controllers;

use App\Models\Cliente;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;

class ClienteController extends Controller
{
    /**
     * Listar clientes
     */
    public function index(): JsonResponse
    {
        $clientes = Cliente::orderBy('id', 'desc')->get();

        return response()->json([
            'data' => $clientes
        ]);
    }

    /**
     * Crear cliente
     */
    public function store(Request $request): JsonResponse
    {
        $data = $request->validate([
            'nombre'    => 'required|string|max:255',
            'email'     => 'required|email|unique:clientes,email',
            'telefono'  => 'nullable|string|max:20',
            'direccion' => 'nullable|string|max:255',
        ]);

        $cliente = Cliente::create($data);

        return response()->json([
            'message' => 'Cliente creado correctamente',
            'data'    => $cliente
        ], 201);
    }

    /**
     * Mostrar un cliente
     */
    public function show($id): JsonResponse
    {
        $cliente = Cliente::find($id);

        if (!$cliente) {
            return response()->json(['message' => 'Cliente no encontrado'], 404);
        }

        return response()->json(['data' => $cliente]);
    }

    /**
     * Actualizar cliente
     */
    public function update(Request $request, $id): JsonResponse
    {
        $cliente = Cliente::find($id);

        if (!$cliente) {
            return response()->json(['message' => 'Cliente no encontrado'], 404);
        }

        $data = $request->validate([
            'nombre'    => 'sometimes|required|string|max:255',
            'email'     => 'sometimes|required|email|unique:clientes,email,' . $cliente->id,
            'telefono'  => 'nullable|string|max:20',
            'direccion' => 'nullable|string|max:255',
        ]);

        $cliente->update($data);

        return response()->json([
            'message' => 'Cliente actualizado correctamente',
            'data'    => $cliente
        ]);
    }

    /**
     * Eliminar cliente
     */
    public function destroy($id): JsonResponse
    {
        $cliente = Cliente::find($id);

        if (!$cliente) {
            return response()->json(['message' => 'Cliente no encontrado'], 404);
        }

        $cliente->delete();

        return response()->json(['message' => 'Cliente eliminado correctamente']);
    }
}
