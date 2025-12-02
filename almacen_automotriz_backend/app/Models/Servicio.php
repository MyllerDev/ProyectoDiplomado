<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Servicio extends Model
{
    protected $table = 'servicios';

    public $timestamps = false;

    protected $fillable = [
        'cliente_id',
        'tecnico_id',
        'vehiculo',
        'descripcion',
        'estado',
        'fecha_ingreso',
        'fecha_salida',
    ];

    protected $casts = [
        'fecha_ingreso' => 'datetime',
        'fecha_salida'  => 'datetime',
    ];

    // ESTADOS DEL SERVICIO
    const ESTADO_PENDIENTE   = 'pendiente';
    const ESTADO_PROCESO     = 'en_proceso';
    const ESTADO_FINALIZADO  = 'finalizado';
    const ESTADO_ENTREGADO   = 'entregado';

    // RELACIONES
    public function cliente()
    {
        return $this->belongsTo(Cliente::class);
    }

    public function tecnico()
    {
        return $this->belongsTo(User::class, 'tecnico_id');
    }

    public function imagenes()
    {
        return $this->hasMany(ServicioImagen::class, 'servicio_id');
    }
}
