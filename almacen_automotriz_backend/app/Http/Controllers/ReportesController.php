<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class ReportesController extends Controller
{
    /**
     * ================================
     * REPORTE CLÁSICO: Ventas generales
     * ================================
     */
    public function ventas()
    {
        $data = DB::table('ventas')
            ->select(
                'id',
                'cliente_id',
                'total',
                'fecha',
                'estado'
            )
            ->orderByDesc('fecha')
            ->get();

        return response()->json($data);
    }

    /**
     * ================================
     * REPORTE CLÁSICO: Inventario general
     * ================================
     */
    public function inventario()
    {
        $data = DB::table('productos')
            ->select(
                'id',
                'nombre',
                'categoria',
                'precio',
                'stock',
                'stock_minimo',
                'estado'
            )
            ->orderBy('nombre')
            ->get();

        return response()->json($data);
    }

    /**
     * ================================
     * REPORTE: Ventas por mes
     * ================================
     */
    public function ventasPorMes()
    {
        $data = DB::table('ventas')
            ->select(
                DB::raw('YEAR(fecha) as anio'),
                DB::raw('MONTH(fecha) as mes'),
                DB::raw('SUM(total) as total_ventas')
            )
            ->groupBy('anio', 'mes')
            ->orderBy('anio')
            ->orderBy('mes')
            ->get();

        return response()->json($data);
    }

    /**
     * ================================
     * REPORTE: Productos TOP
     * ================================
     */
    public function productosTop()
    {
        $data = DB::table('venta_detalles')
            ->join('productos', 'venta_detalles.producto_id', '=', 'productos.id')
            ->select(
                'productos.nombre',
                DB::raw('SUM(venta_detalles.cantidad) as total_vendido'),
                DB::raw('SUM(venta_detalles.subtotal) as total_ingresado')
            )
            ->groupBy('productos.nombre')
            ->orderByDesc('total_vendido')
            ->limit(10)
            ->get();

        return response()->json($data);
    }

    /**
     * ================================
     * REPORTE: Utilidad por producto
     * ================================
     */
    public function utilidadPorProducto()
    {
        $data = DB::table('venta_detalles')
            ->join('productos', 'venta_detalles.producto_id', '=', 'productos.id')
            ->join('compra_detalles', 'productos.id', '=', 'compra_detalles.producto_id')
            ->select(
                'productos.nombre',
                DB::raw('AVG(compra_detalles.precio) as precio_compra_prom'),
                DB::raw('AVG(venta_detalles.precio) as precio_venta_prom'),
                DB::raw('(AVG(venta_detalles.precio) - AVG(compra_detalles.precio)) as utilidad_unidad'),
                DB::raw('SUM(venta_detalles.cantidad) as unidades_vendidas'),
                DB::raw('(SUM(venta_detalles.cantidad) * (AVG(venta_detalles.precio) - AVG(compra_detalles.precio))) as utilidad_total')
            )
            ->groupBy('productos.nombre')
            ->orderByDesc('utilidad_total')
            ->get();

        return response()->json($data);
    }

    /**
     * ================================
     * REPORTE: Top clientes
     * ================================
     */
    public function topClientes()
    {
        $data = DB::table('ventas')
            ->join('clientes', 'ventas.cliente_id', '=', 'clientes.id')
            ->select(
                'clientes.nombre',
                DB::raw('COUNT(ventas.id) as numero_compras'),
                DB::raw('SUM(ventas.total) as total_gastado')
            )
            ->groupBy('clientes.nombre')
            ->orderByDesc('total_gastado')
            ->limit(10)
            ->get();

        return response()->json($data);
    }
}
