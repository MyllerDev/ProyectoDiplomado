<?php

namespace App\Http\Controllers;

use App\Http\Resources\InventarioMovimientoResource;
use App\Models\InventarioMovimiento;
use App\Models\Producto;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class InventarioController extends Controller
{
    /**
     * Listar movimientos de inventario con filtros.
     */
    public function index(Request $request): JsonResponse
    {
        $query = InventarioMovimiento::with(['producto', 'usuario']);

        if ($productoId = $request->get('producto_id')) {
            $query->where('producto_id', $productoId);
        }

        if ($tipo = $request->get('tipo')) {
            $query->where('tipo', $tipo); // entrada, salida, ajuste
        }

        if ($desde = $request->get('desde')) {
            $query->whereDate('created_at', '>=', $desde);
        }

        if ($hasta = $request->get('hasta')) {
            $query->whereDate('created_at', '<=', $hasta);
        }

        $query->orderBy('created_at', 'desc');

        $perPage = (int) $request->get('per_page', 20);

        $movimientos = $query->paginate($perPage);

        return response()->json(
            InventarioMovimientoResource::collection($movimientos)->response()->getData(true)
        );
    }

    /**
     * Crear un movimiento manual de inventario.
     * tipos: entrada, salida, ajuste (delta).
     */
    public function store(Request $request): JsonResponse
    {
        $data = $request->validate([
            'producto_id' => ['required', 'exists:productos,id'],
            'tipo'        => ['required', 'in:entrada,salida,ajuste'],
            'cantidad'    => ['required', 'integer', 'min:1'],
            'motivo'      => ['nullable', 'string', 'max:255'],
        ]);

        $user = $request->user();

        return DB::transaction(function () use ($data, $user) {

            /** @var Producto $producto */
            $producto = Producto::lockForUpdate()->findOrFail($data['producto_id']);

            $cantidad = $data['cantidad'];

            if ($data['tipo'] === 'entrada' || $data['tipo'] === 'ajuste') {
                $nuevoStock = $producto->stock + $cantidad;
            } else { // salida
                $nuevoStock = $producto->stock - $cantidad;
            }

            if ($nuevoStock < 0) {
                abort(422, 'La operación dejaría el stock en negativo.');
            }

            $producto->stock = $nuevoStock;
            $producto->save();

            $mov = InventarioMovimiento::create([
                'producto_id' => $producto->id,
                'tipo'        => $data['tipo'],
                'cantidad'    => $cantidad,
                'motivo'      => $data['motivo'] ?? null,
                'usuario_id'  => $user->id,
            ]);

            return response()->json(new InventarioMovimientoResource($mov->load('producto', 'usuario')), 201);
        });
    }
}
