<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Proveedor extends Model
{
    protected $table = 'proveedores';

    protected $fillable = [
        'nombre',
        'email',
        'telefono',
        'direccion',
        'estado',
        'nit',
        'contacto',
    ];

    public $timestamps = false;

    protected $casts = [
        'creado_en'      => 'datetime',
        'actualizado_en' => 'datetime',
    ];

    // ============================
    // SCOPES
    // ============================

    public function scopeActivos($query)
    {
        return $query->where('estado', 'activo');
    }

    public function scopeBuscar($query, $valor)
    {
        return $query->where(function ($q) use ($valor) {
            $q->where('nombre', 'LIKE', "%$valor%")
              ->orWhere('email', 'LIKE', "%$valor%")
              ->orWhere('telefono', 'LIKE', "%$valor%")
              ->orWhere('nit', 'LIKE', "%$valor%");
        });
    }

    // ============================
    // RELACIONES
    // ============================

    public function compras()
    {
        return $this->hasMany(Compra::class, 'proveedor_id');
    }
}
