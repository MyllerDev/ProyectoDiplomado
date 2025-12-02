<?php

namespace App\Http\Resources;

use Illuminate\Http\Resources\Json\JsonResource;

class ProductoImagenResource extends JsonResource
{
    public function toArray($request): array
    {
        return [
            'id'        => $this->id,
            'ruta'      => $this->ruta,
            'descripcion' => $this->descripcion,
            'principal' => (bool) $this->principal,
            'orden'     => $this->orden,
            'url'       => $this->ruta ? asset('storage/' . $this->ruta) : null,
        ];
    }
}