<?php

namespace App\Http\Controllers;

use App\Models\Servicio;
use App\Models\ServicioImagen;
use App\Http\Resources\ServicioResource;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class ServicioTecnicoController extends Controller
{
    /**
     * Listado de servicios
     */
    public function index(Request $request)
    {
        $user = $request->user();

        if ($user->tieneRol('tecnico')) {
            $servicios = Servicio::where('tecnico_id', $user->id)->get();
        } else {
            $servicios = Servicio::all();
        }

        return ServicioResource::collection($servicios);
    }

    /**
     * Crear un servicio técnico
     */
    public function store(Request $request)
    {
        $data = $request->validate([
            'cliente_id'  => 'required|exists:clientes,id',
            'vehiculo'    => 'required|string|max:255',
            'descripcion' => 'required|string',
        ]);

        $servicio = Servicio::create([
            'cliente_id'  => $data['cliente_id'],
            'tecnico_id'  => $request->user()->id,
            'vehiculo'    => $data['vehiculo'],
            'descripcion' => $data['descripcion'],
            'estado'      => Servicio::ESTADO_PENDIENTE,
        ]);

        return response()->json([
            'message' => 'Servicio creado correctamente',
            'data'    => new ServicioResource($servicio)
        ], 201);
    }

    /**
     * Mostrar un servicio
     */
    public function show($id)
    {
        $servicio = Servicio::with('imagenes')->find($id);

        if (!$servicio) {
            return response()->json(['message' => 'Servicio no encontrado'], 404);
        }

        return new ServicioResource($servicio);
    }

    /**
     * Actualizar el servicio
     */
    public function update(Request $request, $id)
    {
        $servicio = Servicio::find($id);

        if (!$servicio) {
            return response()->json(['message' => 'Servicio no encontrado'], 404);
        }

        $data = $request->validate([
            'estado'      => 'nullable|in:pendiente,en_proceso,finalizado,entregado',
            'descripcion' => 'nullable|string',
        ]);

        $servicio->update($data);

        return response()->json([
            'message' => 'Servicio actualizado',
            'data'    => new ServicioResource($servicio)
        ]);
    }

    /**
     * Agregar imagen a un servicio
     */
    public function agregarImagen(Request $request, $id)
    {
        $data = $request->validate([
            'ruta'        => 'required|string',
            'descripcion' => 'nullable|string',
        ]);

        $servicio = Servicio::find($id);
        if (!$servicio) {
            return response()->json(['message' => 'Servicio no encontrado'], 404);
        }

        $img = ServicioImagen::create([
            'servicio_id' => $servicio->id,
            'ruta'        => $data['ruta'],
            'descripcion' => $data['descripcion'] ?? null,
        ]);

        return response()->json([
            'message' => 'Imagen agregada correctamente',
            'data'    => $img
        ], 201);
    }
}
