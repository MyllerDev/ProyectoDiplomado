<?php

namespace App\Http\Resources;

use Illuminate\Http\Resources\Json\JsonResource;

class InventarioMovimientoResource extends JsonResource
{
    public function toArray($request): array
    {
        return [
            'id'         => $this->id,
            'tipo'       => $this->tipo,
            'cantidad'   => $this->cantidad,
            'motivo'     => $this->motivo,
            'producto'   => [
                'id'     => $this->producto->id,
                'nombre' => $this->producto->nombre,
                'codigo' => $this->producto->codigo,
            ],
            'usuario'    => $this->usuario ? [
                'id'     => $this->usuario->id,
                'nombre' => $this->usuario->nombre,
            ] : null,
            'created_at' => optional($this->created_at)->toDateTimeString(),
        ];
    }
}