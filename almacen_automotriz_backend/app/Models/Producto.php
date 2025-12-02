<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Str;

class Producto extends Model
{
    protected $table = 'productos';

    protected $fillable = [
        'nombre',
        'descripcion',
        'categoria',
        'marca',
        'modelo',
        'codigo',
        'precio',
        'stock',
        'stock_minimo',
        'seo_slug',
        'estado',
    ];

    protected $casts = [
        'precio'       => 'float',
        'stock'        => 'integer',
        'stock_minimo' => 'integer',
    ];

    // SCOPES
    public function scopeActivos($query)
    {
        return $query->where('estado', 'activo');
    }

    public function scopeBuscar($query, ?string $q)
    {
        if (!$q) {
            return $query;
        }

        return $query->where(function ($sub) use ($q) {
            $sub->where('nombre', 'like', "%$q%")
                ->orWhere('codigo', 'like', "%$q%")
                ->orWhere('categoria', 'like', "%$q%");
        });
    }

    // RELACIONES
    public function imagenes()
    {
        return $this->hasMany(ProductoImagen::class, 'producto_id');
    }

    public function movimientosInventario()
    {
        return $this->hasMany(InventarioMovimiento::class, 'producto_id');
    }

    public function ventaDetalles()
    {
        return $this->hasMany(VentaDetalle::class, 'producto_id');
    }

    public function compraDetalles()
    {
        return $this->hasMany(CompraDetalle::class, 'producto_id');
    }

    // MÉTODOS DE DOMINIO
    public function generarSeoSlug(): void
    {
        $this->seo_slug = Str::slug($this->nombre . '-' . $this->codigo);
    }

    public function tieneMovimientosRelacionados(): bool
    {
        return $this->ventaDetalles()->exists()
            || $this->compraDetalles()->exists()
            || $this->movimientosInventario()->exists();
    }
}
