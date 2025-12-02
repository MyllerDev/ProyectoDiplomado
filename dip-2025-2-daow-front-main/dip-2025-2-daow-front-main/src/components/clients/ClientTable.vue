<script>
export default {
  props: {
    clientes: Array,
  },
  emits: ["editar", "eliminar"],

  data() {
    return {
      busqueda: "",
    };
  },

  computed: {
    listaFiltrada() {
      return this.clientes.filter((c) =>
        (c.nombre + c.email + c.telefono)
          .toLowerCase()
          .includes(this.busqueda.toLowerCase())
      );
    },
  },
};
</script>

<template>
  <div>
    <!-- Buscador -->
    <input
      v-model="busqueda"
      placeholder="Buscar cliente..."
      class="w-full mb-4 p-3 rounded-lg bg-white/5 border border-white/10 text-white"
    />

    <table class="w-full text-left">
      <thead>
        <tr class="text-gray-400 border-b border-white/10">
          <th class="py-3">Nombre</th>
          <th>Email</th>
          <th>Teléfono</th>
          <th>Dirección</th>
          <th class="text-center">Acciones</th>
        </tr>
      </thead>

      <tbody>
        <tr
          v-for="cliente in listaFiltrada"
          :key="cliente.id"
          class="border-b border-white/5 hover:bg-white/5"
        >
          <td class="py-3">{{ cliente.nombre }}</td>
          <td>{{ cliente.email }}</td>
          <td>{{ cliente.telefono || "—" }}</td>
          <td>{{ cliente.direccion || "—" }}</td>

          <td class="flex gap-3 justify-center py-3">
            <button
              @click="$emit('editar', cliente)"
              class="text-yellow-300 bg-yellow-900/40 w-9 h-9 rounded-lg"
              title="Editar"
            >
              <i class="fa-solid fa-pen"></i>
            </button>

            <button
              @click="$emit('eliminar', cliente.id)"
              class="text-red-300 bg-red-900/40 w-9 h-9 rounded-lg"
              title="Eliminar"
            >
              <i class="fa-solid fa-trash"></i>
            </button>
          </td>
        </tr>
      </tbody>
    </table>

  </div>
</template>
