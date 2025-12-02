<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Venta extends Model
{
    protected $table = 'ventas';

    // Usa el campo fecha, no created_at/updated_at
    public $timestamps = false;

    protected $fillable = [
        'cliente_id',
        'usuario_id',
        'fecha',
        'total',
        'metodo_pago',
    ];

    public function detalles()
    {
        return $this->hasMany(VentaDetalle::class, 'venta_id');
    }

    public function cliente()
    {
        return $this->belongsTo(Cliente::class, 'cliente_id');
    }

    public function usuario()
    {
        // Asumiendo que tu modelo de usuarios es App\Models\User
        return $this->belongsTo(User::class, 'usuario_id');
    }
}
