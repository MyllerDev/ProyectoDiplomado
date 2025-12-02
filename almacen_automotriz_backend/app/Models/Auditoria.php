<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;

/**
 * Modelo de Auditoría
 *
 * Registra cada acción importante ejecutada en el sistema.
 *
 * Campos:
 * - usuario_id     → Usuario que ejecutó la acción
 * - accion         → Acción realizada (crear, actualizar, eliminar, login, pago, etc.)
 * - modulo         → Módulo afectado (productos, clientes, ventas, servicios, etc.)
 * - descripcion    → Texto descriptivo
 * - datos_anteriores (JSON)
 * - datos_nuevos      (JSON)
 * - ip             → Dirección IP
 * - creado_en      → Fecha/hora del registro
 */
class Auditoria extends Model
{
    use HasFactory;

    protected $table = 'auditoria';

    public $timestamps = false; // La tabla tiene `creado_en`, no created_at/updated_at

    protected $fillable = [
        'usuario_id',
        'accion',
        'modulo',
        'descripcion',
        'datos_anteriores',
        'datos_nuevos',
        'ip',
        'creado_en',
    ];

    /**
     * Cast de los campos JSON para poder trabajar arrays sin problemas.
     */
    protected $casts = [
        'datos_anteriores' => 'array',
        'datos_nuevos'     => 'array',
        'creado_en'        => 'datetime',
    ];

    /**
     * Relación: usuario que ejecutó la acción.
     */
    public function usuario()
    {
        return $this->belongsTo(User::class, 'usuario_id');
    }

    /**
     * Scope de filtrado por módulo.
     */
    public function scopeModulo($query, $modulo)
    {
        return $query->where('modulo', $modulo);
    }

    /**
     * Scope por rango de fechas.
     */
    public function scopeRangoFechas($query, $desde, $hasta)
    {
        return $query->whereBetween('creado_en', [$desde, $hasta]);
    }

    /**
     * Scope por usuario.
     */
    public function scopeUsuario($query, $usuarioId)
    {
        return $query->where('usuario_id', $usuarioId);
    }
}
