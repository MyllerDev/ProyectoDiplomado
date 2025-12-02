<?php

namespace App\Http\Resources;

use Illuminate\Http\Resources\Json\JsonResource;

class UserResource extends JsonResource
{
    /**
     * Transformar el modelo en JSON de API.
     */
    public function toArray($request): array
    {
        return [
            'id'       => $this->id,
            'nombre'   => $this->nombre,
            'email'    => $this->email,
            'telefono' => $this->telefono,
            'direccion'=> $this->direccion,
            'estado'   => $this->estado,
            'roles'    => $this->roles->pluck('nombre'),
            'permisos' => $this->permisos()->pluck('nombre'),
            'created_at' => optional($this->created_at)->toDateTimeString(),
        ];
    }
}
