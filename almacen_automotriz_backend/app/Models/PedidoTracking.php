<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use App\Models\User;
use App\Models\Pedido;

class PedidoTracking extends Model
{
    protected $table = 'pedido_trackings'; // nombre correcto con 's'
    public $timestamps = false; // no hay created_at/updated_at

    protected $fillable = [
        'pedido_id',
        'estado',
        'descripcion',
        'creado_en',
        'usuario_id',
    ];

    // Relación con el pedido
    public function pedido()
    {
        return $this->belongsTo(Pedido::class);
    }

    // Relación con el usuario que hizo el cambio
    public function usuario()
    {
        return $this->belongsTo(User::class, 'usuario_id');
    }
}

