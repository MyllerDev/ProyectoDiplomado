<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

/**
 * Modelo Role
 *
 * @property int $id
 * @property string $nombre
 * @property string|null $descripcion
 *
 * Roles recomendados:
 *  - super_admin  -> Control total del sistema
 *  - admin        -> Control operativo (productos, ventas, clientes)
 *  - gerente      -> Estadísticas, reportes, control de operaciones
 *  - vendedor     -> Ventas internas, facturación
 *  - tecnico      -> Reparaciones, servicios técnicos
 */
class Role extends Model
{
    protected $table = 'roles';

    protected $fillable = ['nombre', 'descripcion'];

    // ---------------------------------------
    // ROLES COMO CONSTANTES
    // ---------------------------------------
    public const SUPER_ADMIN = 'super_admin';
    public const ADMIN       = 'admin';
    public const GERENTE     = 'gerente';
    public const VENDEDOR    = 'vendedor';
    public const TECNICO     = 'tecnico';

    // ---------------------------------------
    // RELACIONES
    // ---------------------------------------
    public function permisos()
    {
        return $this->belongsToMany(Permission::class, 'rol_permiso', 'rol_id', 'permiso_id');
    }

    public function usuarios()
    {
        return $this->belongsToMany(User::class, 'usuario_rol', 'rol_id', 'usuario_id');
    }

    // ---------------------------------------
    // SCOPES
    // ---------------------------------------
    public function scopeGerentes($query)
    {
        return $query->where('nombre', self::GERENTE);
    }

    public function scopeTecnicos($query)
    {
        return $query->where('nombre', self::TECNICO);
    }

    public function scopeAdministradores($query)
    {
        return $query->whereIn('nombre', [self::ADMIN, self::SUPER_ADMIN]);
    }

    // ---------------------------------------
    // HELPERS: VALIDACIÓN
    // ---------------------------------------
    public function esSuperAdmin(): bool
    {
        return $this->nombre === self::SUPER_ADMIN;
    }

    public function esGerente(): bool
    {
        return $this->nombre === self::GERENTE;
    }

    public function esTecnico(): bool
    {
        return $this->nombre === self::TECNICO;
    }

    public function esAdministrador(): bool
    {
        return in_array($this->nombre, [self::SUPER_ADMIN, self::ADMIN]);
    }

    public function esVendedor(): bool
    {
        return $this->nombre === self::VENDEDOR;
    }

    // ---------------------------------------
    // LÓGICA DE NEGOCIO ESPECIAL
    // ---------------------------------------

    /**
     * Permisos que un gerente verá en su panel.
     */
    public function permisosGerentePanel(): array
    {
        return [
            'generar_reportes',
            'ver_dashboard_gerente',
            'ver_ganancias',
            'ver_estadisticas',
            'ver_control_inventario',
        ];
    }

    /**
     * Definición de roles con acceso al dashboard avanzado.
     */
    public static function rolesConDashboardGerente(): array
    {
        return [
            self::GERENTE,
            self::SUPER_ADMIN,
        ];
    }

    /**
     * Si este rol puede acceder a estadísticas y reportes.
     */
    public function puedeVerDashboardGerencial(): bool
    {
        return in_array($this->nombre, [
            self::GERENTE,
            self::ADMIN,
            self::SUPER_ADMIN
        ]);
    }
}
