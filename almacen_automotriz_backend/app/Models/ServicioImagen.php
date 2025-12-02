<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class ServicioImagen extends Model
{
    protected $table = 'servicio_imagenes';

    public $timestamps = false;

    protected $fillable = [
        'servicio_id',
        'ruta',
        'descripcion',
    ];

    public function servicio()
    {
        return $this->belongsTo(Servicio::class);
    }
}
