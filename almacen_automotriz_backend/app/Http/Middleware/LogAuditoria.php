<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use App\Models\Auditoria;

class LogAuditoria
{
    public function handle(Request $request, Closure $next)
    {
        $response = $next($request);

        $user = $request->user();

        // Si no está autenticado NO auditar
        if (!$user) {
            return $response;
        }

        // Identificar método y módulo
        $metodo  = $request->method();
        $url     = $request->path();
        $accion  = $this->accionPorMetodo($metodo);
        $modulo  = $this->moduloPorURL($url);

        // Registrar datos antes/después para POST/PUT/PATCH/DELETE
        $payload = $request->all();
        $oldData = null;

        if (in_array($metodo, ['PUT', 'PATCH', 'DELETE'])) {
            $oldData = $request->route()?->parameter($modulo);
        }

        Auditoria::create([
            'usuario_id'     => $user->id,
            'accion'         => $accion,
            'modulo'         => $modulo,
            'descripcion'    => "{$user->nombre} ejecutó {$accion} en {$modulo}",
            'datos_anteriores'=> $oldData ? json_encode($oldData) : null,
            'datos_nuevos'   => !empty($payload) ? json_encode($payload) : null,
            'ip'             => $request->ip(),
        ]);

        return $response;
    }

    /**
     * Según método HTTP detecta acción.
     */
    private function accionPorMetodo(string $metodo): string
    {
        return match ($metodo) {
            'POST'   => 'crear',
            'PUT',
            'PATCH'  => 'actualizar',
            'DELETE' => 'eliminar',
            default  => 'consultar',
        };
    }

    /**
     * Detecta módulo desde la URL, maneja rutas complejas:
     * - /v1/pedidos
     * - /v1/reportes/ventas
     * - /v1/reportes-avanzados/kpis
     */
    private function moduloPorURL(string $url): string
    {
        $segmentos = explode('/', $url);

        // Ejemplo:
        // v1/productos        -> productos
        // v1/reportes/ventas  -> reportes ventas
        // v1/carrito/agregar  -> carrito
        // v1/reportes-avanzados/kpis -> reportes avanzados

        if (isset($segmentos[1]) && $segmentos[1] !== 'v1') {
            $mod1 = $segmentos[1];
        } else {
            $mod1 = $segmentos[2] ?? 'desconocido';
        }

        return ucfirst(str_replace('-', ' ', $mod1));
    }
}
