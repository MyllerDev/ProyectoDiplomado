<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class ClienteResource extends JsonResource
{
    /**
     * Transform the resource into an array.
     */
    public function toArray(Request $request): array
    {
        return [
            'id'         => $this->id,
            'usuario_id' => $this->usuario_id,
            'nombre'     => $this->nombre,
            'email'      => $this->email,
            'telefono'   => $this->telefono,
            'direccion'  => $this->direccion,

            // tu tabla tiene created_at, y si luego agregas updated_at también lo expones
            'created_at' => $this->created_at,
            'updated_at' => $this->updated_at ?? null,

            // Relación con usuario (si la cargas con ->with('usuario'))
            'usuario' => new UserResource(
                $this->whenLoaded('usuario')
            ),
        ];
    }
}
