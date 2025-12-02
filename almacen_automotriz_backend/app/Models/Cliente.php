<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

/**
 * @property int $id
 * @property int|null $usuario_id
 * @property string $nombre
 * @property string $email
 * @property string|null $telefono
 * @property string|null $direccion
 */
class Cliente extends Model
{
    protected $table = 'clientes';

    protected $fillable = [
        'usuario_id',
        'nombre',
        'email',
        'telefono',
        'direccion',
    ];

    public $timestamps = true;

    public function usuario()
    {
        return $this->belongsTo(User::class, 'usuario_id');
    }

    public function carritos()
    {
        return $this->hasMany(Carrito::class, 'cliente_id');
    }
}
