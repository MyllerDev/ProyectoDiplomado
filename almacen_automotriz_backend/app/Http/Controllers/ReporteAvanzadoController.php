<?php

namespace App\Http\Controllers;

use Illuminate\Support\Facades\DB;

class ReporteAvanzadoController extends Controller
{
    /**
     * KPIs Generales para Gerente / CEO
     */
    public function kpis()
    {
        $kpis = [
            'gmv' => DB::table('ventas')->sum('total'),

            'ticket_promedio' => round(
                DB::table('ventas')->avg('total'),
                2
            ),

            'pedidos' => DB::table('pedidos')->count(),

            'ventas' => DB::table('ventas')->count(),

            'tasa_conversion' => $this->conversionRate(),

            'clientes_totales' => DB::table('clientes')->count(),
        ];

        return response()->json($kpis);
    }

    /**
     * Tasa de conversión pedido → venta
     */
    private function conversionRate()
    {
        $ventas = DB::table('ventas')->count();
        $pedidos = DB::table('pedidos')->count();

        if ($pedidos == 0) return 0;

        return round(($ventas / $pedidos) * 100, 2);
    }

    /**
     * Clasificación ABC del inventario
     */
    public function inventarioABC()
    {
        $productos = DB::table('venta_detalles')
            ->join('productos', 'productos.id', '=', 'venta_detalles.producto_id')
            ->select(
                'productos.id',
                'productos.nombre',
                DB::raw('SUM(venta_detalles.subtotal) as ingresos')
            )
            ->groupBy('productos.id', 'productos.nombre')
            ->orderByDesc('ingresos')
            ->get();

        $total = $productos->sum('ingresos');
        $acumulado = 0;

        $clasificado = $productos->map(function ($p) use (&$acumulado, $total) {
            $acumulado += $p->ingresos;
            $porcentaje = ($acumulado / $total) * 100;

            if ($porcentaje <= 80)      $categoria = 'A'; // Lo que más genera
            elseif ($porcentaje <= 95)  $categoria = 'B';
            else                        $categoria = 'C'; // Bajo impacto

            return [
                'producto'   => $p->nombre,
                'ingresos'   => $p->ingresos,
                'categoria'  => $categoria,
            ];
        });

        return response()->json($clasificado);
    }

    /**
     * Productos muertos (sin ventas 90+ días)
     */
    public function productosMuertos()
    {
        $data = DB::table('productos')
            ->leftJoin('venta_detalles', 'productos.id', '=', 'venta_detalles.producto_id')
            ->select(
                'productos.nombre',
                'productos.stock',
                DB::raw('MAX(venta_detalles.id) as ultima_venta')
            )
            ->whereNull('venta_detalles.id')
            ->orWhere('productos.created_at', '<', now()->subDays(90))
            ->get();

        return response()->json($data);
    }

    /**
     * Ventas por categoría
     */
    public function ventasPorCategoria()
    {
        $data = DB::table('venta_detalles')
            ->join('productos','venta_detalles.producto_id','=','productos.id')
            ->select(
                'productos.categoria',
                DB::raw('SUM(venta_detalles.subtotal) as total_categoria')
            )
            ->groupBy('productos.categoria')
            ->orderByDesc('total_categoria')
            ->get();

        return response()->json($data);
    }

    /**
     * Proyección de ventas simple (tendencia lineal)
     */
    public function proyeccionVentas()
    {
        $monthly = DB::table('ventas')
            ->select(
                DB::raw("DATE_FORMAT(fecha,'%Y-%m') as mes"),
                DB::raw("SUM(total) as ventas")
            )
            ->groupBy('mes')
            ->orderBy('mes')
            ->get();

        // Proyección simple: promedio móvil
        $promedio = $monthly->avg('ventas');

        return response()->json([
            'historico' => $monthly,
            'proyeccion_siguiente_mes' => round($promedio, 2),
        ]);
    }
}
