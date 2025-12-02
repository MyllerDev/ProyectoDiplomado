<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

/**
 * @property int $id
 * @property int $producto_id
 * @property string $ruta
 * @property bool $principal
 */
class ProductoImagen extends Model
{
    protected $table = 'producto_imagenes';

    protected $fillable = [
        'producto_id',
        'ruta',
        'descripcion',
        'principal',
        'orden',
    ];

    public $timestamps = false; // si no creaste created_at/updated_at en esta tabla

    protected $casts = [
        'principal' => 'boolean',
        'orden'     => 'integer',
    ];

    public function producto()
    {
        return $this->belongsTo(Producto::class, 'producto_id');
    }
}
