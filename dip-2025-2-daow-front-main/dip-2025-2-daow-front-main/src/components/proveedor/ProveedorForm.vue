<template>
  <transition name="fade-slide" appear>
    <div
      v-if="visible"
      class="card animate-fadein mx-auto mt-6 p-8 rounded-2xl shadow-lg"
      style="max-width: 1050px;"
    >
      <!-- ENCABEZADO -->
      <div class="flex justify-between items-center mb-8">
        <h2 class="text-2xl font-bold">
          {{ proveedor ? "Editar Proveedor" : "Nuevo Proveedor" }}
        </h2>

        <button class="text-gray-300 hover:text-white" @click="cancelar">
          Cerrar ✕
        </button>
      </div>

      <!-- FORMULARIO -->
      <form
        @submit.prevent="guardar"
        class="grid grid-cols-1 md:grid-cols-2 gap-x-10 gap-y-6"
      >
        <!-- Columna Izquierda -->
        <div>
          <label class="text-sm">Nombre</label>
          <input v-model="form.nombre" />
          <p v-if="errors.nombre" class="text-red-400 text-xs">{{ errors.nombre }}</p>
        </div>

        <div>
          <label class="text-sm">Email</label>
          <input v-model="form.email" />
          <p v-if="errors.email" class="text-red-400 text-xs">{{ errors.email }}</p>
        </div>

        <div>
          <label class="text-sm">Teléfono</label>
          <input v-model="form.telefono" />
          <p v-if="errors.telefono" class="text-red-400 text-xs">{{ errors.telefono }}</p>
        </div>

        <div>
          <label class="text-sm">Dirección</label>
          <input v-model="form.direccion" />
        </div>

        <div>
          <label class="text-sm">Estado</label>
          <select v-model="form.estado">
            <option value="activo">Activo</option>
            <option value="inactivo">Inactivo</option>
          </select>
        </div>

        <div>
          <label class="text-sm">NIT</label>
          <input v-model="form.nit" />
        </div>

        <div>
          <label class="text-sm">Contacto</label>
          <input v-model="form.contacto" />
        </div>

        <div>
          <label class="text-sm">Documento</label>
          <input v-model="form.documento" />
        </div>

        <!-- BOTONES ABAJO -->
        <div class="md:col-span-2 flex justify-end gap-4 mt-4">
          <button
            type="button"
            @click="cancelar"
            class="px-5 py-2 rounded-lg bg-white/10 hover:bg-white/20 text-gray-200 transition"
          >
            Cancelar
          </button>

          <button type="submit" class="btn-primary">
            {{ proveedor ? "Actualizar" : "Crear" }}
          </button>
        </div>
      </form>

    </div>
  </transition>
</template>

<script setup>
import { reactive, watch, ref } from "vue";
import { crearProveedor, actualizarProveedor } from "../../services/proveedoresService.js";

const props = defineProps({ proveedor: Object });
const emit = defineEmits(["saved", "cancelar"]);

const visible = ref(true);

const form = reactive({
  nombre: "",
  email: "",
  telefono: "",
  direccion: "",
  estado: "activo",
  nit: "",
  contacto: "",
  documento: "",
});

const errors = reactive({
  nombre: "",
  email: "",
  telefono: "",
});

watch(
  () => props.proveedor,
  (data) => {
    visible.value = false;

    setTimeout(() => {
      visible.value = true;

      form.nombre = data?.nombre ?? "";
      form.email = data?.email ?? "";
      form.telefono = data?.telefono ?? "";
      form.direccion = data?.direccion ?? "";
      form.estado = data?.estado ?? "activo";
      form.nit = data?.nit ?? "";
      form.contacto = data?.contacto ?? "";
      form.documento = data?.documento ?? "";

      errors.nombre = "";
      errors.email = "";
      errors.telefono = "";
    }, 50);
  },
  { immediate: true }
);

function validar() {
  errors.nombre = form.nombre ? "" : "El nombre es obligatorio";
  errors.email = /\S+@\S+\.\S+/.test(form.email) ? "" : "Email inválido";
  errors.telefono = form.telefono ? "" : "El teléfono es obligatorio";
  return !errors.nombre && !errors.email && !errors.telefono;
}

async function guardar() {
  if (!validar()) return;

  if (props.proveedor) {
    await actualizarProveedor(props.proveedor.id, form);
  } else {
    await crearProveedor(form);
  }

  emit("saved");
}

function cancelar() {
  emit("cancelar");
}
</script>

<style scoped>
.fade-slide-enter-active,
.fade-slide-leave-active {
  transition: all 0.28s ease;
}
.fade-slide-enter-from {
  opacity: 0;
  transform: translateY(-12px);
}
.fade-slide-enter-to {
  opacity: 1;
  transform: translateY(0);
}
.fade-slide-leave-from {
  opacity: 1;
  transform: translateY(0);
}
.fade-slide-leave-to {
  opacity: 0;
  transform: translateY(-12px);
}
</style>
