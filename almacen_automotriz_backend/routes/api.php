<?php

use Illuminate\Support\Facades\Route;

// ================================
// CONTROLADORES
// ================================
use App\Http\Controllers\AuthController;
use App\Http\Controllers\ProductoController;
use App\Http\Controllers\InventarioController;
use App\Http\Controllers\ClienteController;
use App\Http\Controllers\ProveedorController;
use App\Http\Controllers\CompraController;
use App\Http\Controllers\VentaController;
use App\Http\Controllers\CarritoController;
use App\Http\Controllers\PedidoController;
use App\Http\Controllers\PedidoTrackingController;
use App\Http\Controllers\ServicioTecnicoController;
use App\Http\Controllers\PagoController;
use App\Http\Controllers\ReportesController;
use App\Http\Controllers\ReporteAvanzadoController;
use App\Http\Controllers\AuditoriaController;


// ================================================================
// 🔥 LAS RUTAS YA ESTÁN BAJO /v1 POR RouteServiceProvider
// ❌ NO USAR prefix('v1') AQUÍ
// ================================================================


// ================================
// AUTH PUBLICO
// ================================
Route::prefix('auth')->group(function () {
    Route::post('login', [AuthController::class, 'login']);
    Route::post('register-cliente', [AuthController::class, 'registerCliente']);
});


// ================================
// RUTAS PROTEGIDAS (TOKEN + AUDITORIA)
// ================================
Route::middleware(['auth:sanctum', 'audit'])->group(function () {

    // PERFIL
    Route::get('auth/me', [AuthController::class, 'me']);
    Route::post('auth/logout', [AuthController::class, 'logout']);


    // ================================
    // PRODUCTOS
    // ================================
    Route::apiResource('productos', ProductoController::class)
        ->middleware('check.permission:gestionar_productos');


    // ================================
    // INVENTARIO
    // ================================
    Route::get('inventario/movimientos', [InventarioController::class, 'index'])
        ->middleware('check.permission:gestionar_inventario');

    Route::post('inventario/movimientos', [InventarioController::class, 'store'])
        ->middleware('check.permission:gestionar_inventario');


    // ================================
    // VENTAS
    // ================================
    // Route::apiResource('ventas', VentaController::class)
    //     ->only(['index', 'store', 'show', 'update', 'destroy'])
    //     ->middleware('check.permission:gestionar_ventas');

    Route::get('ventas', [VentaController::class, 'index'])
    ->middleware('check.permission:gestionar_ventas');

    Route::get('ventas/{venta}', [VentaController::class, 'show'])
        ->middleware('check.permission:gestionar_ventas');

    Route::post('ventas', [VentaController::class, 'store'])
        ->middleware('check.permission:realizar_venta'); // vendedores y admin

    Route::put('ventas/{venta}', [VentaController::class, 'update'])
        ->middleware('check.permission:gestionar_ventas');

    Route::delete('ventas/{venta}', [VentaController::class, 'destroy'])
        ->middleware('check.permission:gestionar_ventas');



    // ================================
    // COMPRAS
    // ================================
    Route::apiResource('compras', CompraController::class)
        ->only(['index', 'store', 'show'])
        ->middleware('check.permission:gestionar_compras');


    // ================================
    // CLIENTES
    // ================================
    Route::apiResource('clientes', ClienteController::class)
        ->middleware('check.permission:gestionar_clientes');


    // ================================
    // PROVEEDORES
    // ================================
    Route::apiResource('proveedores', ProveedorController::class)
        ->middleware('check.permission:gestionar_proveedores');


    // ================================
    // CARRITO
    // ================================
    Route::prefix('carrito')->group(function () {
        Route::get('/', [CarritoController::class, 'index']);
        Route::post('agregar', [CarritoController::class, 'agregar']);
        Route::post('actualizar', [CarritoController::class, 'actualizar']);
        Route::post('eliminar', [CarritoController::class, 'eliminar']);
        Route::post('vaciar', [CarritoController::class, 'vaciar']);
    });


    // ================================
    // PEDIDOS
    // ================================
    Route::prefix('pedidos')->group(function () {

        Route::post('/', [PedidoController::class, 'crearPedido']);
        Route::get('/', [PedidoController::class, 'index']);
        Route::get('/{pedido}', [PedidoController::class, 'show']);

        // TRACKING
        Route::get('/{pedido}/tracking', [PedidoTrackingController::class, 'index']);
        Route::post('/{pedido}/tracking', [PedidoTrackingController::class, 'store']);
    });


    // ================================
    // PAGOS
    // ================================
    Route::prefix('pagos')->group(function () {
        Route::get('metodos', [PagoController::class, 'metodos']);
        Route::post('pagar/{pedido}', [PagoController::class, 'pagarPedido']);
    });


    // ================================
    // SERVICIO TÉCNICO
    // ================================
    Route::apiResource('servicios', ServicioTecnicoController::class)
        ->only(['index', 'store', 'show', 'update'])
        ->middleware('check.permission:gestionar_servicios');


    // ================================
    // REPORTES (CLÁSICOS)
    // ================================
    Route::prefix('reportes')->group(function () {

        Route::get('ventas-mes', [ReportesController::class, 'ventasPorMes'])
            ->middleware('check.permission:generar_reportes');

        Route::get('productos-top', [ReportesController::class, 'productosTop'])
            ->middleware('check.permission:generar_reportes');

        Route::get('utilidad-producto', [ReportesController::class, 'utilidadPorProducto'])
            ->middleware('check.permission:generar_reportes');

        Route::get('top-clientes', [ReportesController::class, 'topClientes'])
            ->middleware('check.permission:generar_reportes');
    });


    // ================================
    // AUDITORÍA
    // ================================
    Route::get('auditoria', [AuditoriaController::class, 'index'])
        ->middleware('check.permission:ver_auditoria');


    // ================================
    // REPORTES AVANZADOS (BI)
    // ================================
    Route::prefix('reportes-avanzados')
        ->middleware('check.permission:ver_estadisticas')
        ->group(function () {

            Route::get('kpis', [ReporteAvanzadoController::class, 'kpis']);
            Route::get('abc', [ReporteAvanzadoController::class, 'inventarioABC']);
            Route::get('productos-muertos', [ReporteAvanzadoController::class, 'productosMuertos']);
            Route::get('categoria', [ReporteAvanzadoController::class, 'ventasPorCategoria']);
            Route::get('proyeccion', [ReporteAvanzadoController::class, 'proyeccionVentas']);
        });
});
