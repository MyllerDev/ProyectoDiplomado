<script setup lang="ts">
import { ref } from 'vue'
import VentaForm from '../components/ventas/VentaForm.vue'
import VentasTable from '../components/ventas/VentasTable.vue'

const mostrarFormulario = ref(false)
const contadorActualizacion = ref(0)

const toggleFormulario = () => {
  mostrarFormulario.value = !mostrarFormulario.value
}

const manejarVentaCreada = (venta: any) => {
  console.log('Venta creada:', venta)
  
  // Incrementar contador para que la tabla se actualice
  contadorActualizacion.value++
  
  // Opcional: Ocultar formulario después de crear
  mostrarFormulario.value = false
  
  // Scroll hacia la tabla
  setTimeout(() => {
    const tabla = document.getElementById('tabla-ventas')
    if (tabla) {
      tabla.scrollIntoView({ behavior: 'smooth', block: 'start' })
    }
  }, 100)
}
</script>

<template>
  <section class="p-6 bg-gray-800 from-slate-50 via-blue-50 to-indigo-50 min-h-screen">
    <!-- Header -->
    <header class="flex items-center justify-between mb-6">
      <h1 class="text-3xl font-bold text-white flex items-center gap-3">
        Módulo de Ventas
      </h1>

      <button
        @click="toggleFormulario"
        :class="[
          'px-6 py-3 rounded-xl font-semibold shadow-lg transition-all flex items-center gap-2',
          mostrarFormulario
            ? 'bg-gradient-to-r from-red-500 to-red-600 hover:from-red-600 hover:to-red-700 text-white'
            : 'bg-gradient-to-r from-green-500 to-emerald-500 hover:from-green-600 hover:to-emerald-600 text-white'
        ]"
      >
        <i :class="mostrarFormulario ? 'fa-solid fa-times' : 'fa-solid fa-plus'"></i>
        {{ mostrarFormulario ? 'Cerrar Formulario' : 'Nueva Venta' }}
      </button>
    </header>


    <!-- Formulario de Nueva Venta -->
    <transition
      enter-active-class="transition duration-300 ease-out"
      enter-from-class="transform -translate-y-4 opacity-0"
      enter-to-class="transform translate-y-0 opacity-100"
      leave-active-class="transition duration-200 ease-in"
      leave-from-class="transform translate-y-0 opacity-100"
      leave-to-class="transform -translate-y-4 opacity-0"
    >
      <div v-if="mostrarFormulario" class="mb-6">
        <VentaForm @venta-creada="manejarVentaCreada" />
      </div>
    </transition>

    <!-- Tabla de Ventas -->
    <div id="tabla-ventas">
      <h2 class="text-2xl font-bold text-gray-800 mb-4 flex items-center gap-2">
        <i class="fa-solid fa-list text-indigo-600"></i>
        Listado de Ventas
      </h2>
      <VentasTable :actualizar-tabla="contadorActualizacion" />
    </div>
  </section>
</template>

<style scoped>
/* Animaciones personalizadas si las necesitas */
</style>