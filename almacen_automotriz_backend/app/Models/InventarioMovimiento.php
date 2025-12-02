<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

/**
 * @property int $id
 * @property int $producto_id
 * @property string $tipo
 * @property int $cantidad
 * @property string|null $motivo
 * @property int $usuario_id
 */
class InventarioMovimiento extends Model
{
    protected $table = 'inventario_movimientos';

    protected $fillable = [
        'producto_id',
        'tipo',
        'cantidad',
        'motivo',
        'usuario_id',
    ];

    // La tabla sólo tiene created_at, sin updated_at
    public $timestamps = false;

    protected $casts = [
        'cantidad' => 'integer',
    ];

    public function producto()
    {
        return $this->belongsTo(Producto::class, 'producto_id');
    }

    public function usuario()
    {
        // Asumiendo modelo User
        return $this->belongsTo(User::class, 'usuario_id');
    }
}
