<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class PedidoResource extends JsonResource
{
    public function toArray(Request $request): array
    {
        return [
            'id'             => $this->id,
            'cliente_id'     => $this->cliente_id,
            'direccion_id'   => $this->direccion_id,
            'cupon_id'       => $this->cupon_id,
            'metodo_pago_id' => $this->metodo_pago_id,
            'estado'         => $this->estado,
            'notas'          => $this->notas,

            'subtotal'       => (float) $this->subtotal,
            'descuento'      => (float) $this->descuento,
            'total'          => (float) $this->total,

            'creado_en'      => $this->creado_en,
            'actualizado_en' => $this->actualizado_en,

            // Cliente opcional
            'cliente' => new ClienteResource(
                $this->whenLoaded('cliente')
            ),

            // Ítems del pedido
            'items' => PedidoItemResource::collection(
                $this->whenLoaded('items')
            ),

            // Tracking
            'tracking' => PedidoTrackingResource::collection(
                $this->whenLoaded('tracking')
            ),
        ];
    }
}
