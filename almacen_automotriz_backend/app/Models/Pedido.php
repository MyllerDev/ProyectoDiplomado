<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use App\Models\PedidoTracking;

class Pedido extends Model
{
    protected $table = 'pedidos';

    /**
     * Activamos timestamps personalizados
     */
    const CREATED_AT = 'creado_en';
    const UPDATED_AT = 'actualizado_en';

    protected $fillable = [
        'cliente_id',
        'direccion_id',
        'cupon_id',
        'metodo_pago_id',
        'estado',
        'notas',
        'subtotal',
        'descuento',
        'total',
        'creado_en',
        'actualizado_en',
    ];

    // =====================================================
    // RELACIONES DEL PEDIDO
    // =====================================================

    public function cliente()
    {
        return $this->belongsTo(Cliente::class);
    }

    public function direccion()
    {
        return $this->belongsTo(Direccion::class, 'direccion_id');
    }

    public function cupon()
    {
        return $this->belongsTo(Cupon::class, 'cupon_id');
    }

    public function metodoPago()
    {
        return $this->belongsTo(MetodoPago::class, 'metodo_pago_id');
    }

    public function items()
    {
        return $this->hasMany(PedidoItem::class, 'pedido_id');
    }

    /**
     * Tracking del pedido (historial)
     */
    public function tracking()
    {
        return $this->hasMany(PedidoTracking::class, 'pedido_id')
            ->orderBy('id', 'desc');
    }
}
