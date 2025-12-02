<template>
  <div class="space-y-6">

    <!-- ===================== -->
    <!-- BOTONES SUPERIORES -->
    <!-- ===================== -->

    <div class="flex items-center gap-4">

      <!-- BOTÓN VOLVER PREMIUM -->
      <button
        class="px-5 py-3 rounded-xl bg-white/10 hover:bg-white/20 
               border border-white/10 shadow-lg text-gray-200
               transition-all duration-200 hover:scale-105 flex items-center gap-2"
        @click="volverDashboard"
      >
        ← Volver al Dashboard
      </button>

      <!-- BOTÓN CREAR PROVEEDOR PREMIUM -->
      <button
        class="ml-auto px-6 py-3 rounded-xl font-bold text-white
               bg-gradient-to-r from-indigo-600 to-purple-600
               shadow-lg hover:shadow-purple-600/40 hover:scale-105 active:scale-95
               transition-all duration-200 flex items-center gap-2"
        @click="abrirCrear"
      >
        + Crear Proveedor
      </button>

    </div>

    <!-- ===================== -->
    <!-- FORMULARIO -->
    <!-- ===================== -->

    <ProveedorForm
      v-if="mostrarForm"
      :proveedor="editando"
      @saved="refrescar"
      @cancelar="cerrar"
    />

    <!-- ===================== -->
    <!-- TABLA -->
    <!-- ===================== -->

    <ProveedoresList
      ref="tabla"
      @edit="editar"
    />

  </div>
</template>

<script setup>
import { ref } from "vue";
import ProveedorForm from "../components/proveedor/ProveedorForm.vue";
import ProveedoresList from "../components/proveedor/ProveedoresList.vue";

/* ========= ESTADOS ========= */
const mostrarForm = ref(false);
const editando = ref(null);
const tabla = ref(null);

/* ========= ACCIONES ========= */

// Botón premium "Crear Proveedor"
function abrirCrear() {
  editando.value = null;
  mostrarForm.value = true;
}

// Editar proveedor desde tabla
function editar(item) {
  editando.value = item;
  mostrarForm.value = true;
}

// Cerrar formulario (desde botón cancelar o cerrar)
function cerrar() {
  mostrarForm.value = false;
}

// Guardado exitoso → cerrar + recargar tabla
function refrescar() {
  mostrarForm.value = false;
  tabla.value.cargar();
}

// Botón premium "Volver al Dashboard"
function volverDashboard() {
  // Cambia la ruta según tu dashboard real
  // Ejemplo:
  // this.$router.push("/dashboard");
  window.location.href = "/dashboard";
}
</script>
