<?php

namespace App\Providers;

use Illuminate\Support\ServiceProvider;
use Illuminate\Support\Facades\Route;
use App\Http\Middleware\CheckPermission;

class MiddlewareServiceProvider extends ServiceProvider
{
    public function register(): void {}

    public function boot(): void
    {
      
        Route::aliasMiddleware('check.permission', CheckPermission::class);
    }
}

