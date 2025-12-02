<?php

namespace App\Http\Resources;

use Illuminate\Http\Resources\Json\JsonResource;

class ServicioResource extends JsonResource
{
    public function toArray($request)
    {
        return [
            'id'           => $this->id,
            'cliente'      => [
                'id'      => $this->cliente->id,
                'nombre'  => $this->cliente->nombre,
                'telefono'=> $this->cliente->telefono,
            ],
            'tecnico'      => $this->tecnico ? [
                'id'     => $this->tecnico->id,
                'nombre' => $this->tecnico->nombre,
            ] : null,
            'vehiculo'     => $this->vehiculo,
            'descripcion'  => $this->descripcion,
            'estado'       => $this->estado,
            'fecha_ingreso'=> $this->fecha_ingreso?->format('Y-m-d H:i:s'),
            'fecha_salida' => $this->fecha_salida?->format('Y-m-d H:i:s'),
            'imagenes'     => $this->imagenes->map(function ($img) {
                return [
                    'id'        => $img->id,
                    'ruta'      => $img->ruta,
                    'descripcion'=> $img->descripcion,
                ];
            }),
        ];
    }
}
