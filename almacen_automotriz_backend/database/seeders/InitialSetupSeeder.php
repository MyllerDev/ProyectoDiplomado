<?php

namespace Database\Seeders;

use App\Models\Permission;
use App\Models\Role;
use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class InitialSetupSeeder extends Seeder
{
    public function run(): void
    {
        // === ROLES ===
        $rolesData = [
            Role::SUPER_ADMIN => 'Control total del sistema',
            Role::ADMIN       => 'Administra módulos críticos',
            Role::VENDEDOR    => 'Gestiona ventas e interacción con clientes',
            Role::TECNICO     => 'Gestiona servicios técnicos',
        ];

        $roles = [];
        foreach ($rolesData as $nombre => $descripcion) {
            $roles[$nombre] = Role::firstOrCreate(
                ['nombre' => $nombre],
                ['descripcion' => $descripcion]
            );
        }

        // === PERMISOS ===
        $permisosLista = [
            'gestionar_productos',
            'gestionar_inventario',
            'gestionar_compras',
            'gestionar_ventas',
            'gestionar_servicios',
            'gestionar_clientes',
            'gestionar_proveedores',
            'generar_reportes',
        ];

        foreach ($permisosLista as $permisoNombre) {
            Permission::firstOrCreate(
                ['nombre' => $permisoNombre],
                ['descripcion' => 'Permiso para ' . $permisoNombre]
            );
        }

        $todosPermisosIds = Permission::pluck('id')->all();

        // Super admin tiene todos los permisos
        $roles[Role::SUPER_ADMIN]->permisos()->sync($todosPermisosIds);

        // Admin tiene casi todos (puedes ajustar)
        $roles[Role::ADMIN]->permisos()->sync($todosPermisosIds);

        // === SUPER ADMIN USER ===
        $emailSuper = env('SUPERADMIN_EMAIL', 'superadmin@example.com');
        $passSuper  = env('SUPERADMIN_PASSWORD', 'superadmin123');

        $user = User::firstOrCreate(
            ['email' => $emailSuper],
            [
                'nombre'   => 'Super Administrador',
                'password' => Hash::make($passSuper),
                'estado'   => 'activo',
            ]
        );

        // Asegurar asignación de rol
        if (!$user->roles()->where('nombre', Role::SUPER_ADMIN)->exists()) {
            $user->roles()->attach($roles[Role::SUPER_ADMIN]->id);
        }
    }
}
