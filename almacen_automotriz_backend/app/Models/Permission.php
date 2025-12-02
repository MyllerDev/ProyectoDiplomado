<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

/**
 * Modelo Permission
 *
 * Representa un permiso del sistema (gestionar productos, generar reportes, etc.)
 *
 * @property int $id
 * @property string $nombre
 * @property string|null $descripcion
 */
class Permission extends Model
{
    protected $table = 'permisos';

    protected $fillable = ['nombre', 'descripcion'];

    // ---------------------------------------
    // CATEGORÍAS DE PERMISOS (ESTRUCTURA EMPRESARIAL)
    // ---------------------------------------
    public const CATEGORIA_PRODUCTOS     = 'productos';
    public const CATEGORIA_COMPRAS       = 'compras';
    public const CATEGORIA_VENTAS        = 'ventas';
    public const CATEGORIA_INVENTARIO    = 'inventario';
    public const CATEGORIA_REPORTES      = 'reportes';
    public const CATEGORIA_CLIENTES      = 'clientes';
    public const CATEGORIA_PROVEEDORES   = 'proveedores';
    public const CATEGORIA_SERVICIOS     = 'servicios';
    public const CATEGORIA_ADMINISTRATIVO = 'administrativo';

    // ---------------------------------------
    // RELACIONES
    // ---------------------------------------
    public function roles()
    {
        return $this->belongsToMany(Role::class, 'rol_permiso', 'permiso_id', 'rol_id');
    }

    // ---------------------------------------
    // HELPERS
    // ---------------------------------------

    /**
     * Extrae la categoría del permiso según su nombre.
     * Ej: "gestionar_productos" → "productos"
     */
    public function categoria(): string
    {
        return explode('_', $this->nombre)[1] ?? 'general';
    }

    /**
     * Verifica si un permiso pertenece a reportes (útil para el gerente).
     */
    public function esDeReportes(): bool
    {
        return str_contains($this->nombre, 'reporte') ||
               str_contains($this->nombre, 'estadistica') ||
               $this->categoria() === self::CATEGORIA_REPORTES;
    }

    /**
     * Permisos críticos para el negocio.
     */
    public static function permisosCriticos(): array
    {
        return [
            'gestionar_productos',
            'gestionar_inventario',
            'gestionar_ventas',
            'generar_reportes',
            'gestionar_servicios',
            'gestionar_compras',
        ];
    }

    /**
     * Permisos que un gerente suele necesitar.
     */
    public static function permisosGerenciales(): array
    {
        return [
            'generar_reportes',
            'ver_estadisticas',
            'ver_ganancias',
            'ver_dashboard_gerente',
            'control_operativo', // opcional
        ];
    }

    /**
     * Permite agrupar permisos por módulo para mostrar en UI.
     */
    public static function agrupadosPorCategoria()
    {
        return self::all()
            ->groupBy(fn ($permiso) => $permiso->categoria());
    }
}
