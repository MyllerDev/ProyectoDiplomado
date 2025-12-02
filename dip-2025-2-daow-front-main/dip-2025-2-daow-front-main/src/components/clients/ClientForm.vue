<script>
import { ref, watch } from "vue";

export default {
  props: {
    clienteEditar: Object,
  },
  emits: ["cerrar", "guardar"],

  setup(props, { emit }) {
    const form = ref({
      id: null,
      nombre: "",
      email: "",
      telefono: "",
      direccion: "",
    });

    // Cargar data cuando se edita
    watch(
      () => props.clienteEditar,
      (nuevo) => {
        if (nuevo) {
          form.value = { ...nuevo };
        } else {
          form.value = {
            id: null,
            nombre: "",
            email: "",
            telefono: "",
            direccion: "",
          };
        }
      },
      { immediate: true }
    );

    const guardar = () => {
      emit("guardar", form.value);
    };

    return { form, guardar };
  },
};
</script>

<template>
  <div class="fixed inset-0 bg-black/50 backdrop-blur flex items-center justify-center p-4 z-50">
    <div class="bg-[#0d1117] p-8 rounded-2xl w-full max-w-lg border border-white/10 shadow-xl">

      <h2 class="text-2xl font-bold mb-6 text-indigo-300">
        {{ form.id ? "Editar Cliente" : "Nuevo Cliente" }}
      </h2>

      <div class="space-y-4">

        <input v-model="form.nombre" placeholder="Nombre"
          class="w-full p-3 rounded-lg bg-white/5 border border-white/10 text-white" />

        <input v-model="form.email" placeholder="Correo"
          class="w-full p-3 rounded-lg bg-white/5 border border-white/10 text-white" />

        <input v-model="form.telefono" placeholder="Teléfono"
          class="w-full p-3 rounded-lg bg-white/5 border border-white/10 text-white" />

        <input v-model="form.direccion" placeholder="Dirección"
          class="w-full p-3 rounded-lg bg-white/5 border border-white/10 text-white" />

      </div>

      <div class="flex justify-end gap-3 mt-8">
        <button
          @click="$emit('cerrar')"
          class="px-4 py-2 bg-white/10 text-white rounded-lg hover:bg-white/20"
        >
          Cancelar
        </button>

        <button
          @click="guardar"
          class="px-6 py-2 bg-indigo-600 rounded-lg text-white font-bold 
                 hover:bg-indigo-700 transition"
        >
          Guardar
        </button>
      </div>

    </div>
  </div>
</template>
