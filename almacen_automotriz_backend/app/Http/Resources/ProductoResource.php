<?php

namespace App\Http\Resources;

use Illuminate\Http\Resources\Json\JsonResource;

class ProductoResource extends JsonResource
{
    public function toArray($request): array
    {
        return [
            'id'           => $this->id,
            'nombre'       => $this->nombre,
            'descripcion'  => $this->descripcion,
            'categoria'    => $this->categoria,
            'marca'        => $this->marca,
            'modelo'       => $this->modelo,
            'codigo'       => $this->codigo,
            'precio'       => $this->precio,
            'stock'        => $this->stock,
            'stock_minimo' => $this->stock_minimo,
            'estado'       => $this->estado,
            'seo_slug'     => $this->seo_slug,

            // FECHAS
            'created_at'   => optional($this->created_at)->toDateTimeString(),
            'updated_at'   => optional($this->updated_at)->toDateTimeString(),

            // RELACIÓN: IMÁGENES
            'imagenes'     => ProductoImagenResource::collection(
                $this->whenLoaded('imagenes')
            ),
        ];
    }
}
