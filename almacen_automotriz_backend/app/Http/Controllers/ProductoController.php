<?php

namespace App\Http\Controllers;

use App\Http\Requests\Producto\StoreProductoRequest;
use App\Http\Requests\Producto\UpdateProductoRequest;
use App\Http\Resources\ProductoResource;
use App\Models\Producto;
use App\Models\ProductoImagen;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Storage;

class ProductoController extends Controller
{
    /**
     * Listado con filtros y paginación.
     */
    public function index(Request $request): JsonResponse
    {
        $query = Producto::with(['imagenes' => function ($q) {
            $q->orderByDesc('principal')->orderBy('orden');
        }]);

        // Búsqueda
        $query->buscar($request->get('q'));

        // Filtros
        if ($categoria = $request->get('categoria')) {
            $query->where('categoria', $categoria);
        }

        if ($estado = $request->get('estado')) {
            $query->where('estado', $estado);
        }

        if ($min = $request->get('precio_min')) {
            $query->where('precio', '>=', $min);
        }

        if ($max = $request->get('precio_max')) {
            $query->where('precio', '<=', $max);
        }

        // Ordenamiento
        $sortBy  = $request->get('sort_by', 'created_at');
        $sortDir = $request->get('sort_dir', 'desc');

        if (!in_array($sortBy, ['created_at', 'precio', 'nombre'])) {
            $sortBy = 'created_at';
        }
        if (!in_array(strtolower($sortDir), ['asc', 'desc'])) {
            $sortDir = 'desc';
        }

        $query->orderBy($sortBy, $sortDir);

        $perPage = (int) $request->get('per_page', 15);

        $productos = $query->paginate($perPage);

        return response()->json(ProductoResource::collection($productos)->response()->getData(true));
    }

    /**
     * Crear producto + imágenes opcionales.
     */
    public function store(StoreProductoRequest $request): JsonResponse
    {
        $data = $request->validated();

        return DB::transaction(function () use ($data, $request) {

            $producto = new Producto($data);
            $producto->estado = $producto->estado ?? 'activo';
            $producto->stock  = $producto->stock ?? 0;
            $producto->stock_minimo = $producto->stock_minimo ?? 0;
            $producto->save();

            $producto->generarSeoSlug();
            $producto->save();

            // Manejo de imágenes
            if ($request->hasFile('imagenes')) {
                $orden = 1;
                foreach ($request->file('imagenes') as $file) {
                    $path = $file->store('productos', 'public');

                    ProductoImagen::create([
                        'producto_id' => $producto->id,
                        'ruta'        => $path,
                        'descripcion' => null,
                        'principal'   => $orden === 1,
                        'orden'       => $orden++,
                    ]);
                }
            }

            return response()->json(new ProductoResource($producto->load('imagenes')), 201);
        });
    }

    /**
     * Ver detalle de producto.
     */
    public function show(Producto $producto): JsonResponse
    {
        $producto->load(['imagenes' => function ($q) {
            $q->orderByDesc('principal')->orderBy('orden');
        }]);

        return response()->json(new ProductoResource($producto));
    }

    /**
     * Actualizar producto + reemplazo de imágenes (opcional).
     */
    public function update(UpdateProductoRequest $request, Producto $producto): JsonResponse
    {
        $data = $request->validated();

        return DB::transaction(function () use ($data, $producto, $request) {

            $producto->fill($data);
            $producto->save();

            if (isset($data['nombre']) || isset($data['codigo'])) {
                $producto->generarSeoSlug();
                $producto->save();
            }

            // Si vienen imágenes nuevas, opcionalmente se podrían borrar las anteriores
            if ($request->hasFile('imagenes')) {
                // Borrado físico y en BD (decisión fuerte, ajustar a tu negocio)
                foreach ($producto->imagenes as $img) {
                    if ($img->ruta && Storage::disk('public')->exists($img->ruta)) {
                        Storage::disk('public')->delete($img->ruta);
                    }
                    $img->delete();
                }

                $orden = 1;
                foreach ($request->file('imagenes') as $file) {
                    $path = $file->store('productos', 'public');

                    ProductoImagen::create([
                        'producto_id' => $producto->id,
                        'ruta'        => $path,
                        'descripcion' => null,
                        'principal'   => $orden === 1,
                        'orden'       => $orden++,
                    ]);
                }
            }

            return response()->json(new ProductoResource($producto->load('imagenes')));
        });
    }

    /**
     * "Eliminar" producto.
     * - Si tiene movimientos, se desactiva.
     * - Si no, se elimina físicamente.
     */
    public function destroy(Producto $producto): JsonResponse
    {
        if ($producto->tieneMovimientosRelacionados()) {
            $producto->estado = 'inactivo';
            $producto->save();

            return response()->json([
                'message' => 'El producto tiene movimientos relacionados. Se marcó como inactivo en lugar de eliminarse.'
            ]);
        }

        // Borramos imágenes físicas
        foreach ($producto->imagenes as $img) {
            if ($img->ruta && Storage::disk('public')->exists($img->ruta)) {
                Storage::disk('public')->delete($img->ruta);
            }
            $img->delete();
        }

        $producto->delete();

        return response()->json(['message' => 'Producto eliminado correctamente']);
    }
}
