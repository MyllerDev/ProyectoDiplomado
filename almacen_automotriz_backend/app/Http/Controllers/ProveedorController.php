<?php

namespace App\Http\Controllers;

use App\Models\Proveedor;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class ProveedorController extends Controller
{
    /**
     * Mostrar lista de proveedores (con búsqueda y paginación opcional)
     */
    public function index(Request $request)
    {
        $query = Proveedor::query();

        if ($request->has('buscar') && $request->buscar !== '') {
            $query->buscar($request->buscar);
        }

        // Paginación opcional
        $proveedores = $query->orderBy('id', 'desc')->paginate(10);

        return response()->json($proveedores);
    }

    /**
     * Crear un nuevo proveedor
     */
    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'nombre'    => 'required|string|max:255',
            'email'     => 'nullable|email|max:255',
            'telefono'  => 'nullable|string|max:50',
            'direccion' => 'nullable|string|max:255',
            'nit'       => 'nullable|string|max:100',
            'contacto'  => 'nullable|string|max:150',
            'estado'    => 'nullable|in:activo,inactivo',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'message' => 'Datos inválidos',
                'errors'  => $validator->errors(),
            ], 422);
        }

        $proveedor = Proveedor::create([
            ...$validator->validated(),
            'estado' => $request->estado ?? 'activo',
            'creado_en' => now(),
            'actualizado_en' => now(),
        ]);

        return response()->json([
            'message' => 'Proveedor creado correctamente',
            'data'    => $proveedor,
        ], 201);
    }

    /**
     * Mostrar proveedor por ID
     */
    public function show($id)
    {
        $proveedor = Proveedor::find($id);

        if (!$proveedor) {
            return response()->json(['message' => 'Proveedor no encontrado'], 404);
        }

        return response()->json($proveedor);
    }

    /**
     * Actualizar proveedor
     */
    public function update(Request $request, $id)
    {
        $proveedor = Proveedor::find($id);

        if (!$proveedor) {
            return response()->json(['message' => 'Proveedor no encontrado'], 404);
        }

        $validator = Validator::make($request->all(), [
            'nombre'    => 'nullable|string|max:255',
            'email'     => 'nullable|email|max:255',
            'telefono'  => 'nullable|string|max:50',
            'direccion' => 'nullable|string|max:255',
            'nit'       => 'nullable|string|max:100',
            'contacto'  => 'nullable|string|max:150',
            'estado'    => 'nullable|in:activo,inactivo',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'message' => 'Datos inválidos',
                'errors'  => $validator->errors(),
            ], 422);
        }

        $proveedor->update([
            ...$validator->validated(),
            'actualizado_en' => now(),
        ]);

        return response()->json([
            'message' => 'Proveedor actualizado correctamente',
            'data'    => $proveedor,
        ]);
    }

    /**
     * Eliminar proveedor
     */
    public function destroy($id)
    {
        $proveedor = Proveedor::find($id);

        if (!$proveedor) {
            return response()->json(['message' => 'Proveedor no encontrado'], 404);
        }

        // OPCIONAL: prevenir eliminar proveedores con compras
        if ($proveedor->compras()->exists()) {
            return response()->json([
                'message' => 'No se puede eliminar: el proveedor tiene compras registradas',
            ], 409);
        }

        $proveedor->delete();

        return response()->json([
            'message' => 'Proveedor eliminado correctamente',
        ]);
    }
}
