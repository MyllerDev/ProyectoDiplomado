<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class ProveedorResource extends JsonResource
{
    /**
     * Transform the resource into an array.
     */
    public function toArray(Request $request): array
    {
        return [
            'id'          => $this->id,
            'nombre'      => $this->nombre,
            'email'       => $this->email,
            'telefono'    => $this->telefono,
            'direccion'   => $this->direccion,
            'nit'         => $this->nit,
            'contacto'    => $this->contacto,
            'estado'      => $this->estado,

            'creado_en'      => $this->creado_en,
            'actualizado_en' => $this->actualizado_en,

            // Relación opcional: compras asociadas
            'total_compras' => $this->whenLoaded('compras', function () {
                return $this->compras->count();
            }),
        ];
    }
}
