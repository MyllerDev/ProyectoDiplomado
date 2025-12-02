<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class CheckPermission
{
    /**
     * Middleware para validar roles y permisos.
     *
     * @param  Request  $request
     * @param  Closure  $next
     * @param  string   $permisos  Lista de permisos separados por "|"
     * @return Response
     */
    public function handle(Request $request, Closure $next, string $permisos): Response
    {
        $user = $request->user();

        // ---------------------------------------
        // 1) USUARIO NO AUTENTICADO
        // ---------------------------------------
        if (!$user) {
            return response()->json([
                'message' => 'No autenticado'
            ], 401);
        }

        // ---------------------------------------
        // 2) SUPER ADMIN → ACCESO TOTAL
        // ---------------------------------------
        if ($user->tieneRol('super_admin')) {
            return $next($request);
        }

        // ---------------------------------------
        // 3) PERMISOS REQUERIDOS (pueden ser múltiples)
        // Ejemplo: gestionar_productos|gestionar_inventario
        // ---------------------------------------
        $permisosRequeridos = explode('|', $permisos);

        $tieneAcceso = false;

        foreach ($permisosRequeridos as $permiso) {
            if ($user->tienePermiso(trim($permiso))) {
                $tieneAcceso = true;
                break;
            }
        }

        // ---------------------------------------
        // 4) Si no tiene ningún permiso requerido → 403
        // ---------------------------------------
        if (!$tieneAcceso) {
            return response()->json([
                'message'   => 'No autorizado',
                'requires'  => $permisos,
                'user_role' => $user->roles->pluck('nombre'),
            ], 403);
        }

        // ---------------------------------------
        // 5) TODO OK → CONTINUAR
        // ---------------------------------------
        return $next($request);
    }
}
