<?php

namespace App\Http\Controllers;

use App\Models\Pedido;
use App\Models\MetodoPago;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class PagoController extends Controller
{
    /**
     * Registrar un pago sobre un pedido.
     */
    public function pagarPedido(Request $request, $pedidoId)
    {
        $request->validate([
            'metodo_pago_id' => 'required|exists:metodos_pago,id',
            'monto'          => 'required|numeric|min:1',
            'referencia'     => 'nullable|string|max:255',
        ]);

        $pedido = Pedido::find($pedidoId);

        if (!$pedido) {
            return response()->json(['message' => 'Pedido no encontrado'], 404);
        }

        if ($pedido->estado === 'pagado') {
            return response()->json(['message' => 'Este pedido ya está pagado'], 400);
        }

        if ($request->monto < $pedido->total) {
            return response()->json(['message' => 'Monto insuficiente'], 400);
        }

        DB::beginTransaction();

        try {
            // Actualizar estado del pedido
            $pedido->estado = 'pagado';
            $pedido->metodo_pago_id = $request->metodo_pago_id;
            $pedido->actualizado_en = now();
            $pedido->save();

            DB::commit();

            return response()->json([
                'message' => 'Pago registrado correctamente',
                'pedido_id' => $pedido->id,
                'estado' => 'pagado'
            ]);

        } catch (\Exception $e) {
            DB::rollBack();
            return response()->json([
                'message' => 'Error al registrar pago',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /**
     * Listar métodos de pago disponibles.
     */
    public function metodos()
    {
        return MetodoPago::where('activo', 1)->get();
    }
}
