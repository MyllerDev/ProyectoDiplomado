<?php

namespace App\Http\Controllers;

use App\Models\Carrito;
use App\Models\CarritoItem;
use App\Models\Cliente;
use App\Models\Producto;
use App\Models\Venta;
use App\Models\VentaDetalle;
use App\Models\InventarioMovimiento;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Validator;

class VentaController extends Controller
{
    public function store(Request $request)
    {


        $validator = Validator::make($request->all(), [
            'id_cliente' => 'required|integer|exists:clientes,id',
            'id_usuario' => 'required|integer|exists:usuarios,id',
            'fecha'      => 'required|date',
            'metodo_pago' => 'required',
            'detalles'   => 'required|array|min:1',
            'detalles.*.id_producto'     => 'required|integer|exists:productos,id',
            'detalles.*.cantidad'        => 'required|integer|min:1',
            'detalles.*.precio_unitario' => 'required|numeric|min:0',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'message' => 'Datos inválidos',
                'errors'  => $validator->errors(),
            ], 422);
        }

        // return response()->json(["venta"=>$request],400);

        DB::beginTransaction();

        try {
            $total = collect($request->detalles)->sum(function ($item) {
                return $item['cantidad'] * $item['precio_unitario'];
            });

            // Crear venta
            $venta = Venta::create([
                'cliente_id'  => $request->id_cliente,
                'usuario_id'  => $request->id_usuario,
                'fecha'       => $request->fecha,
                'total'       => $total,
                'metodo_pago' => $request->metodo_pago
            ]);

            // Procesar detalles
            foreach ($request->detalles as $det) {

                $producto = Producto::find($det['id_producto']);

                // Validar stock
                if ($producto->stock < $det['cantidad']) {
                    DB::rollBack();
                    return response()->json([
                        "message" => "Stock insuficiente para {$producto->nombre}"
                    ], 400);
                }

                // Crear detalle
                VentaDetalle::create([
                    'venta_id'    => $venta->id,
                    'producto_id' => $det['id_producto'],
                    'cantidad'    => $det['cantidad'],
                    'precio'      => $det['precio_unitario'],
                    'subtotal'    => $det['precio_unitario'] * $det['cantidad'],
                ]);

                // Descontar stock
                $producto->stock -= $det['cantidad'];
                $producto->save();

                // Movimiento inventario
                InventarioMovimiento::create([
                    'producto_id' => $producto->id,
                    'tipo'        => 'salida',
                    'cantidad'    => $det['cantidad'],
                    'motivo'      => "Venta #{$venta->id}",
                    'usuario_id'  => $request->id_usuario,
                ]);
            }

            DB::commit();

            return response()->json([
                'message' => 'Venta registrada correctamente',
                'venta'   => $venta->load('detalles.producto')
            ], 201);

        } catch (\Exception $e) {

            DB::rollBack();

            return response()->json([
                'message' => 'Error inesperado al registrar la venta',
                'error'   => $e->getMessage()
            ], 500);
        }
    }

    public function index()
    {
        // Cargar ventas con sus relaciones
        $ventas = Venta::with([
            'cliente:id,nombre',
            'usuario:id,nombre',
            'detalles.producto:id,nombre'
        ])
        ->orderBy('fecha', 'DESC')
        ->paginate(10); // Cambia a tu gusto

        return response()->json([
            'message' => 'Lista de ventas obtenida correctamente',
            'ventas' => $ventas
        ], 200);
    }

    public function update(Request $request, $id)
    {
        $venta = Venta::with('detalles')->find($id);

        if (!$venta) {
            return response()->json([
                'message' => 'Venta no encontrada'
            ], 404);
        }

        // Validación
        $validator = Validator::make($request->all(), [
            'id_cliente' => 'required|integer|exists:clientes,id',
            'id_usuario' => 'required|integer|exists:usuarios,id',
            'fecha'      => 'required|date',
            'metodo_pago' => 'required',
            'detalles'   => 'required|array|min:1',
            'detalles.*.id_producto'     => 'required|integer|exists:productos,id',
            'detalles.*.cantidad'        => 'required|integer|min:1',
            'detalles.*.precio_unitario' => 'required|numeric|min:0',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'message' => 'Datos inválidos',
                'errors'  => $validator->errors(),
            ], 422);
        }

        DB::beginTransaction();

        try {

            // Devolver stock de la venta anterior
            foreach ($venta->detalles as $detalleAnterior) {
                $producto = Producto::find($detalleAnterior->producto_id);
                $producto->stock += $detalleAnterior->cantidad;
                $producto->save();
            }

            // Eliminar detalles anteriores
            VentaDetalle::where('venta_id', $venta->id)->delete();
            InventarioMovimiento::where('motivo', "Venta #{$venta->id}")->delete();

            // Calcular el nuevo total
            $total = collect($request->detalles)->sum(fn ($item) =>
                $item['cantidad'] * $item['precio_unitario']
            );

            // Actualizar la venta
            $venta->update([
                'cliente_id'  => $request->id_cliente,
                'usuario_id'  => $request->id_usuario,
                'fecha'       => $request->fecha,
                'total'       => $total,
                'metodo_pago' => $request->metodo_pago
            ]);

            // Crear nuevos detalles y actualizar stock
            foreach ($request->detalles as $det) {
                $producto = Producto::find($det['id_producto']);

                if ($producto->stock < $det['cantidad']) {
                    DB::rollBack();
                    return response()->json([
                        "message" => "Stock insuficiente para {$producto->nombre}"
                    ], 400);
                }

                VentaDetalle::create([
                    'venta_id'    => $venta->id,
                    'producto_id' => $det['id_producto'],
                    'cantidad'    => $det['cantidad'],
                    'precio'      => $det['precio_unitario'],
                    'subtotal'    => $det['cantidad'] * $det['precio_unitario'],
                ]);

                // Descontar stock
                $producto->stock -= $det['cantidad'];
                $producto->save();

                // Movimiento inventario
                InventarioMovimiento::create([
                    'producto_id' => $producto->id,
                    'tipo'        => 'salida',
                    'cantidad'    => $det['cantidad'],
                    'motivo'      => "Venta #{$venta->id}",
                    'usuario_id'  => $request->id_usuario,
                ]);
            }

            DB::commit();

            return response()->json([
                'message' => 'Venta actualizada correctamente',
                'venta'   => $venta->load('detalles.producto')
            ], 200);

        } catch (\Exception $e) {

            DB::rollBack();

            return response()->json([
                'message' => 'Error inesperado al actualizar la venta',
                'error'   => $e->getMessage()
            ], 500);
        }
    }

    public function show($id)
    {
        $venta = Venta::with([
            'cliente:id,nombre',
            'usuario:id,nombre',
            'detalles.producto:id,nombre'
        ])->find($id);

        if (!$venta) {
            return response()->json([
                'message' => 'Venta no encontrada'
            ], 404);
        }

        return response()->json([
            'message' => 'Venta obtenida correctamente',
            'venta'   => $venta
        ], 200);
    }

    public function destroy($id)
    {
        $venta = Venta::with('detalles')->find($id);

        if (!$venta) {
            return response()->json([
                'message' => 'Venta no encontrada'
            ], 404);
        }

        DB::beginTransaction();

        try {

            // 1. Devolver stock
            foreach ($venta->detalles as $detalle) {
                $producto = Producto::find($detalle->producto_id);
                $producto->stock += $detalle->cantidad;
                $producto->save();
            }

            // 2. Eliminar detalles
            VentaDetalle::where('venta_id', $venta->id)->delete();

            // 3. Eliminar movimientos
            InventarioMovimiento::where('motivo', "Venta #{$venta->id}")->delete();

            // 4. Eliminar venta
            $venta->delete();

            DB::commit();

            return response()->json([
                'message' => 'Venta eliminada correctamente'
            ], 200);

        } catch (\Exception $e) {

            DB::rollBack();

            return response()->json([
                'message' => 'Error al eliminar la venta',
                'error'   => $e->getMessage()
            ], 500);
        }
    }




}
