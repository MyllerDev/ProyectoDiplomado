<?php

namespace App\Http\Controllers;

use App\Models\Carrito;
use App\Models\CarritoItem;
use App\Models\Pedido;
use App\Models\PedidoItem;
use App\Models\InventarioMovimiento;
use App\Models\Cliente;
use App\Models\Producto;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class PedidoController extends Controller
{
    /**
     * Crear pedido desde el carrito (CHECKOUT)
     */
    public function crearPedido(Request $request)
    {
        $request->validate([
            'direccion_id'    => 'required|integer|exists:direcciones,id',
            'metodo_pago_id'  => 'required|integer|exists:metodos_pago,id',
            'cupon_id'        => 'nullable|integer|exists:cupones,id',
            'notas'           => 'nullable|string',
        ]);

        $user = $request->user();

        // Obtener cliente asociado
        $cliente = Cliente::where('usuario_id', $user->id)->first();
        if (!$cliente) {
            return response()->json(['message' => 'El usuario no tiene un cliente asociado'], 400);
        }

        // Buscar carrito
        $carrito = Carrito::where('cliente_id', $cliente->id)
            ->with('items.producto')
            ->first();

        if (!$carrito || $carrito->items->count() == 0) {
            return response()->json(['message' => 'El carrito está vacío'], 400);
        }

        DB::beginTransaction();

        try {
            // Calcular totales
            $subtotal = $carrito->items->sum('subtotal');
            $descuento = 0;
            $total = $subtotal;

            // Crear pedido
            $pedido = Pedido::create([
                'cliente_id'      => $cliente->id,
                'direccion_id'    => $request->direccion_id,
                'cupon_id'        => $request->cupon_id,
                'metodo_pago_id'  => $request->metodo_pago_id,
                'estado'          => 'pendiente',
                'notas'           => $request->notas,
                'subtotal'        => $subtotal,
                'descuento'       => $descuento,
                'total'           => $total,
            ]);

            // Registrar items del pedido + descontar stock
            foreach ($carrito->items as $item) {

                PedidoItem::create([
                    'pedido_id'      => $pedido->id,
                    'producto_id'    => $item->producto_id,
                    'cantidad'       => $item->cantidad,
                    'precio_unitario'=> $item->precio_unitario,
                    'subtotal'       => $item->subtotal,
                ]);

                // Descontar stock
                $producto = Producto::find($item->producto_id);
                $producto->stock -= $item->cantidad;
                $producto->save();

                // Registrar movimiento inventario
                InventarioMovimiento::create([
                    'producto_id' => $item->producto_id,
                    'tipo'        => 'salida',
                    'cantidad'    => $item->cantidad,
                    'motivo'      => 'Pedido #' . $pedido->id,
                    'usuario_id'  => $user->id,
                ]);
            }

            // Vaciar carrito
            CarritoItem::where('carrito_id', $carrito->id)->delete();

            DB::commit();

            return response()->json([
                'message' => 'Pedido creado con éxito',
                'pedido_id' => $pedido->id,
                'total' => $total
            ]);

        } catch (\Exception $e) {
            DB::rollBack();
            return response()->json([
                'message' => 'Error al crear pedido',
                'error'   => $e->getMessage()
            ], 500);
        }
    }

    /**
     * Listar pedidos del usuario autenticado
     */
    public function index(Request $request)
    {
        $cliente = Cliente::where('usuario_id', $request->user()->id)->first();

        if (!$cliente) {
            return response()->json(['message' => 'El usuario no tiene cliente asociado'], 400);
        }

        $pedidos = Pedido::where('cliente_id', $cliente->id)
            ->orderBy('creado_en', 'desc')
            ->get();

        return response()->json($pedidos);
    }

    /**
     * Ver pedido específico
     */
    public function show(Request $request, $pedidoId)
    {
        $cliente = Cliente::where('usuario_id', $request->user()->id)->first();

        $pedido = Pedido::where('id', $pedidoId)
            ->where('cliente_id', $cliente->id)
            ->with('items.producto')
            ->first();

        if (!$pedido) {
            return response()->json(['message' => 'Pedido no encontrado'], 404);
        }

        return response()->json($pedido);
    }
}
