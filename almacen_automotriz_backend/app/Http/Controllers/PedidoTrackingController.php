<?php

namespace App\Http\Controllers;

use App\Models\Pedido;
use App\Models\PedidoTracking;
use Illuminate\Http\Request;

class PedidoTrackingController extends Controller
{
    /**
     * Listar historial de tracking de un pedido
     */
    public function index(Pedido $pedido)
    {
        $tracking = $pedido->tracking() // requiere que el modelo Pedido tenga 'tracking()' definido
            ->with('usuario')
            ->orderBy('id', 'desc')
            ->get();

        return response()->json([
            'pedido_id' => $pedido->id,
            'tracking'  => $tracking,
        ]);
    }

    /**
     * Registrar un nuevo cambio de estado del pedido
     */
    public function store(Request $request, Pedido $pedido)
    {
        $request->validate([
            'estado' => 'required|string',
            'nota'   => 'nullable|string',
        ]);

        $user = $request->user();

        $tracking = PedidoTracking::create([
            'pedido_id'       => $pedido->id,
            'usuario_id'      => $user?->id,
            'estado'          => $request->estado,
            'descripcion'     => $request->nota ?? null,
            'creado_en'       => now(),
        ]);

        // Actualizar estado del pedido
        $pedido->estado = $request->estado;
        $pedido->save();

        return response()->json([
            'message'  => 'Tracking registrado correctamente',
            'tracking' => $tracking,
        ], 201);
    }
}
