<?php

namespace App\Http\Controllers;

use App\Models\Carrito;
use App\Models\CarritoItem;
use App\Models\Cliente;
use App\Models\Producto;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class CarritoController extends Controller
{
    /**
     * Obtener o crear carrito del cliente según el usuario autenticado.
     */
    protected function getOrCreateCarritoForUser($user): array
    {
        if (!$user) {
            return [null, response()->json([
                'message' => 'No autenticado'
            ], 401)];
        }

        // 1. Buscar cliente ligado al usuario
        $cliente = Cliente::where('usuario_id', $user->id)->first();

        if (!$cliente) {
            return [null, response()->json([
                'message' => 'El usuario no tiene un cliente asociado'
            ], 400)];
        }

        // 2. Buscar o crear carrito
        $carrito = Carrito::firstOrCreate([
            'cliente_id' => $cliente->id,
        ]);

        return [$carrito, null];
    }

    /**
     * Ver carrito actual.
     */
    public function index(Request $request)
    {
        [$carrito, $error] = $this->getOrCreateCarritoForUser($request->user());
        if ($error) {
            return $error;
        }

        $carrito->load(['items.producto']);

        return response()->json([
            'carrito_id' => $carrito->id,
            'items' => $carrito->items->map(function ($item) {
                return [
                    'id'              => $item->id,
                    'producto_id'     => $item->producto_id,
                    'nombre'          => optional($item->producto)->nombre,
                    'precio_unitario' => $item->precio_unitario,
                    'cantidad'        => $item->cantidad,
                    'subtotal'        => $item->subtotal,
                ];
            }),
            'total' => (float) $carrito->items->sum('subtotal'),
        ]);
    }

    /**
     * Agregar producto al carrito.
     */
    public function agregar(Request $request)
    {
        $request->validate([
            'producto_id' => 'required|integer|exists:productos,id',
            'cantidad'    => 'nullable|integer|min:1',
        ]);

        $cantidad = $request->input('cantidad', 1);

        [$carrito, $error] = $this->getOrCreateCarritoForUser($request->user());
        if ($error) {
            return $error;
        }

        $producto = Producto::findOrFail($request->producto_id);

        if ($producto->estado !== 'activo') {
            return response()->json([
                'message' => 'El producto no está disponible'
            ], 400);
        }

        DB::beginTransaction();

        try {
            // Buscar ítem existente en el carrito del cliente
            $item = CarritoItem::where('carrito_id', $carrito->id)
                ->where('producto_id', $producto->id)
                ->first();

            if ($item) {
                $item->cantidad += $cantidad;
                $item->precio_unitario = $producto->precio;
                $item->subtotal = $item->cantidad * $item->precio_unitario;
                $item->save();
            } else {
                $item = CarritoItem::create([
                    'carrito_id'      => $carrito->id,
                    'producto_id'     => $producto->id,
                    'cantidad'        => $cantidad,
                    'precio_unitario' => $producto->precio,
                    'subtotal'        => $cantidad * $producto->precio,
                ]);
            }

            DB::commit();

            return response()->json([
                'message' => 'Producto agregado al carrito',
                'item'    => $item,
            ]);

        } catch (\Exception $e) {
            DB::rollBack();

            return response()->json([
                'message' => 'Error al agregar al carrito',
                'error'   => $e->getMessage(),
            ], 500);
        }
    }

    /**
     * Actualizar cantidad de un ítem.
     */
    public function actualizar(Request $request)
    {
        $request->validate([
            'item_id'  => 'required|integer|exists:carrito_items,id',
            'cantidad' => 'required|integer|min:1',
        ]);

        [$carrito, $error] = $this->getOrCreateCarritoForUser($request->user());
        if ($error) {
            return $error;
        }

        // Asegurarse de que el ítem pertenezca al carrito del usuario
        $item = CarritoItem::where('id', $request->item_id)
            ->where('carrito_id', $carrito->id)
            ->first();

        if (!$item) {
            return response()->json([
                'message' => 'Ítem no pertenece a tu carrito',
            ], 404);
        }

        $item->cantidad = $request->cantidad;
        $item->subtotal = $item->cantidad * $item->precio_unitario;
        $item->save();

        return response()->json([
            'message' => 'Cantidad actualizada',
            'item'    => $item,
        ]);
    }

    /**
     * Eliminar ítem del carrito.
     */
    public function eliminar(Request $request)
    {
        $request->validate([
            'item_id' => 'required|integer|exists:carrito_items,id',
        ]);

        [$carrito, $error] = $this->getOrCreateCarritoForUser($request->user());
        if ($error) {
            return $error;
        }

        $item = CarritoItem::where('id', $request->item_id)
            ->where('carrito_id', $carrito->id)
            ->first();

        if (!$item) {
            return response()->json([
                'message' => 'Ítem no pertenece a tu carrito',
            ], 404);
        }

        $item->delete();

        return response()->json([
            'message' => 'Ítem eliminado del carrito',
        ]);
    }

    /**
     * Vaciar carrito completo.
     */
    public function vaciar(Request $request)
    {
        [$carrito, $error] = $this->getOrCreateCarritoForUser($request->user());
        if ($error) {
            return $error;
        }

        CarritoItem::where('carrito_id', $carrito->id)->delete();

        return response()->json([
            'message' => 'Carrito vaciado',
        ]);
    }
}
