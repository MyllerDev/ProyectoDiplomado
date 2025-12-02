<?php

namespace App\Providers;

use Illuminate\Support\Facades\Route;
use Illuminate\Foundation\Support\Providers\RouteServiceProvider as ServiceProvider;
use App\Http\Middleware\LogAuditoria;

class RouteServiceProvider extends ServiceProvider
{
    /**
     * Ruta por defecto
     */
    public const HOME = '/home';

    /**
     * Registro de rutas del sistema
     */
    public function boot(): void
    {
        /**
         * 🔥 Registrar alias del middleware audit
         * Esto asegura que Laravel lo reconozca en Route::middleware(['audit'])
         */
        Route::aliasMiddleware('audit', LogAuditoria::class);

        /**
         * 🔥 Registrar rutas API y Web
         */
        $this->routes(function () {

            // =============================
            // 🔥 API V1
            // Se aplica el prefijo aquí
            // =============================
            Route::prefix('v1')
                ->middleware('api')
                ->group(base_path('routes/api.php'));

            // =============================
            // 🔥 WEB
            // =============================
            Route::middleware('web')
                ->group(base_path('routes/web.php'));
        });
    }
}
