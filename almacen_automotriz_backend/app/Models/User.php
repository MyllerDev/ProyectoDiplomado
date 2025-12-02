<?php

namespace App\Models;

use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Laravel\Sanctum\HasApiTokens;

/**
 * Class User
 *
 * @property int $id
 * @property string $nombre
 * @property string $email
 * @property string $password
 * @property string|null $telefono
 * @property string|null $direccion
 * @property string|null $tipo_documento
 * @property string|null $documento
 * @property string|null $foto_perfil
 * @property string $estado
 * @property bool $mfa_enabled
 */
class User extends Authenticatable
{
    use HasApiTokens, Notifiable;

    protected $table = 'usuarios';

    protected $fillable = [
        'nombre',
        'email',
        'password',
        'telefono',
        'direccion',
        'tipo_documento',
        'documento',
        'foto_perfil',
        'estado',
        'mfa_enabled',
    ];

    protected $hidden = [
        'password',
        'remember_token',
    ];

    protected $casts = [
        'mfa_enabled' => 'boolean',
        'created_at'  => 'datetime',
        'updated_at'  => 'datetime',
    ];

    // ---------------------
    // SCOPES
    // ---------------------

    public function scopeActivos($query)
    {
        return $query->where('estado', 'activo');
    }

    // ---------------------
    // RELACIONES
    // ---------------------

    public function roles()
    {
        return $this->belongsToMany(Role::class, 'usuario_rol', 'usuario_id', 'rol_id');
    }

    public function permisos()
    {
        return $this->roles()
            ->with('permisos')
            ->get()
            ->pluck('permisos')
            ->flatten()
            ->unique('id');
    }

    // ---------------------
    // LÓGICA DE PERMISOS
    // ---------------------

    public function tienePermiso(string $permiso): bool
    {
        return $this->permisos()
            ->pluck('nombre')
            ->contains($permiso);
    }

    public function tieneRol(string $rol): bool
    {
        return $this->roles()
            ->where('nombre', $rol)
            ->exists();
    }
}
