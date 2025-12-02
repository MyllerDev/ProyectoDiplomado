<template>
  <div class="p-4 bg-gray-900 rounded-xl shadow-lg border border-gray-700">

    <h2 class="text-xl font-bold text-white mb-6">Lista de Proveedores</h2>

    <table class="w-full border-collapse overflow-hidden rounded-lg shadow">
      <thead class="bg-gray-800 text-gray-300 text-sm uppercase tracking-wide">
        <tr>
          <th class="px-4 py-3">ID</th>
          <th class="px-4 py-3">Nombre</th>
          <th class="px-4 py-3">Email</th>
          <th class="px-4 py-3">Teléfono</th>
          <th class="px-4 py-3">Estado</th>
          <th class="px-4 py-3">Dirección</th>
          <th class="px-4 py-3">Creado</th>
          <th class="px-4 py-3">Acciones</th>
        </tr>
      </thead>

      <tbody class="bg-gray-900 text-gray-200 divide-y divide-gray-800">

        <tr
          v-for="p in proveedores"
          :key="p?.id"
          class="hover:bg-gray-800 transition duration-200"
        >
          <td class="px-4 py-3">{{ p?.id }}</td>

          <!-- Nombre + Avatar redondo -->
          <td class="px-4 py-3 flex items-center gap-3">
            <div class="w-9 h-9 rounded-full bg-blue-600 flex items-center justify-center text-white font-bold shadow">
              {{ p?.nombre?.charAt(0)?.toUpperCase() }}
            </div>
            <span>{{ p?.nombre }}</span>
          </td>

          <td class="px-4 py-3">{{ p?.email ?? "-" }}</td>
          <td class="px-4 py-3">{{ p?.telefono ?? "-" }}</td>

          <!-- Estado profesional -->
          <td class="px-4 py-3">
            <span
              :class="p?.estado === 'activo'
                ? 'bg-green-700/20 text-green-300 border border-green-600 px-3 py-1 rounded-full text-xs font-semibold'
                : 'bg-red-700/20 text-red-300 border border-red-600 px-3 py-1 rounded-full text-xs font-semibold'"
            >
              {{ p?.estado }}
            </span>
          </td>

          <td class="px-4 py-3">{{ p?.direccion ?? '-' }}</td>

          <td class="px-4 py-3">
            {{ p?.creado_en ? new Date(p.creado_en).toLocaleDateString() : "-" }}
          </td>

          <td class="px-4 py-3 space-x-2">
            <button
              class="bg-yellow-500 hover:bg-yellow-600 text-white px-3 py-1 rounded-md text-sm font-semibold shadow"
              @click="$emit('edit', p)"
            >
              Editar
            </button>

            <button
              class="bg-red-600 hover:bg-red-700 text-white px-3 py-1 rounded-md text-sm font-semibold shadow"
              @click="borrar(p?.id)"
            >
              Eliminar
            </button>
          </td>

        </tr>

        <!-- Sin proveedores -->
        <tr v-if="!proveedores.length">
          <td colspan="8" class="px-4 py-6 text-center text-gray-400">
            No hay proveedores registrados
          </td>
        </tr>

      </tbody>
    </table>
  </div>
</template>

<script setup>
import { ref, onMounted } from "vue";
import { getProveedores, eliminarProveedor } from "../../services/proveedoresService.js";

const proveedores = ref([]);

async function cargar() {
  try {
    const data = await getProveedores();
    proveedores.value = data ?? [];
  } catch (err) {
    console.error("Error cargando proveedores:", err);
    proveedores.value = [];
  }
}

async function borrar(id) {
  if (!id) return;
  if (!confirm("¿Seguro que quieres eliminar este proveedor?")) return;

  try {
    await eliminarProveedor(id);
    await cargar();
  } catch (err) {
    console.error("Error eliminando proveedor:", err);
    alert("Ocurrió un error al eliminar el proveedor");
  }
}

onMounted(() => cargar());
defineExpose({ cargar });
</script>

