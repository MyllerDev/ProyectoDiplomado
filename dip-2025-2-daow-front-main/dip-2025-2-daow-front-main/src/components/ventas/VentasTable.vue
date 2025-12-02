<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'
import api from "../../apimkdir/api";
import VentaForm from './VentaForm.vue'

interface Venta {
  id: number
  cliente_id: number
  usuario_id: number
  fecha: string
  total: number
  metodo_pago: string
  cliente?: {
    id: number
    nombre: string
  }
  usuario?: {
    id: number
    nombre: string
  }
  detalles?: Array<{
    id: number
    producto_id: number
    cantidad: number
    precio: number
    subtotal: number
    producto: {
      id: number
      nombre: string
    }
  }>
}

const props = defineProps<{
  actualizarTabla?: number
}>()

// Referencias
const ventas = ref<Venta[]>([])
const cargando = ref(false)
const modalDetalle = ref(false)
const modalEliminar = ref(false)
const ventaSeleccionada = ref<Venta | null>(null)
const modalEditar = ref(false)

// Filtros
const filtros = ref({
  buscar: '',
  metodo_pago: '',
  fecha_desde: '',
  fecha_hasta: ''
})

// Paginación
const paginaActual = ref(1)
const totalPaginas = ref(1)

// Computed
const ventasFiltradas = computed(() => {
  let resultado = ventas.value

  if (filtros.value.buscar) {
    resultado = resultado.filter(v =>
      v.id.toString().includes(filtros.value.buscar) ||
      v.cliente?.nombre.toLowerCase().includes(filtros.value.buscar.toLowerCase())
    )
  }

  if (filtros.value.metodo_pago) {
    resultado = resultado.filter(v => v.metodo_pago === filtros.value.metodo_pago)
  }

  if (filtros.value.fecha_desde) {
    resultado = resultado.filter(v => v.fecha >= filtros.value.fecha_desde)
  }

  if (filtros.value.fecha_hasta) {
    resultado = resultado.filter(v => v.fecha <= filtros.value.fecha_hasta)
  }

  return resultado
})

// Métodos
const cargarVentas = async (pagina = 1) => {
  try {
    cargando.value = true
    const response = await api.get(`/ventas?page=${pagina}`)
    
    if (response.data.ventas?.data) {
      // Paginación Laravel
      ventas.value = response.data.ventas.data
      paginaActual.value = response.data.ventas.current_page
      totalPaginas.value = response.data.ventas.last_page
    } else {
      ventas.value = response.data.ventas || response.data
    }
  } catch (error) {
    console.error('Error al cargar ventas:', error)
    alert('Error al cargar las ventas')
  } finally {
    cargando.value = false
  }
}

const verDetalle = async (venta: Venta) => {
  try {
    // Cargar detalles si no están cargados
    if (!venta.detalles || venta.detalles.length === 0) {
      const response = await api.get(`/ventas/${venta.id}`)
      ventaSeleccionada.value = response.data.venta
    } else {
      ventaSeleccionada.value = venta
    }
    modalDetalle.value = true
  } catch (error) {
    console.error('Error al cargar detalle:', error)
    alert('Error al cargar el detalle de la venta')
  }
}

const editarVenta = async (venta: Venta) => {
  try {
    // Cargar detalles si no están cargados
    if (!venta.detalles || venta.detalles.length === 0) {
      const response = await api.get(`/ventas/${venta.id}`)
      ventaSeleccionada.value = response.data.venta
    } else {
      ventaSeleccionada.value = venta
    }
    modalEditar.value = true
  } catch (error) {
    console.error('Error al cargar detalle para editar:', error)
    alert('Error al cargar la venta para editar')
  }
}

const onVentaActualizada = (venta: any) => {
  modalEditar.value = false
  ventaSeleccionada.value = null
  cargarVentas(paginaActual.value)
}

const confirmarEliminar = (venta: Venta) => {
  ventaSeleccionada.value = venta
  modalEliminar.value = true
}

const eliminarVenta = async () => {
  if (!ventaSeleccionada.value) return

  try {
    await api.delete(`/ventas/${ventaSeleccionada.value.id}`)
    alert('Venta eliminada correctamente')
    modalEliminar.value = false
    ventaSeleccionada.value = null
    cargarVentas(paginaActual.value)
  } catch (error: any) {
    console.error('Error al eliminar:', error)
    const mensaje = error.response?.data?.message || 'Error al eliminar la venta'
    alert(`${mensaje}`)
  }
}

const limpiarFiltros = () => {
  filtros.value = {
    buscar: '',
    metodo_pago: '',
    fecha_desde: '',
    fecha_hasta: ''
  }
}

const cerrarModalDetalle = () => {
  modalDetalle.value = false
  ventaSeleccionada.value = null
}

const cerrarModalEliminar = () => {
  modalEliminar.value = false
  ventaSeleccionada.value = null
}

// Lifecycle
onMounted(() => {
  cargarVentas()
})

// Watch para actualizar cuando se crea una venta
import { watch } from 'vue'
watch(() => props.actualizarTabla, () => {
  if (props.actualizarTabla) {
    cargarVentas(paginaActual.value)
  }
})
</script>

<template>
  <div>
    <!-- Filtros -->
    <div class="bg-gray-800 rounded-xl shadow-lg p-6 flex flex-wrap gap-4 items-end justify-between mb-6 border border-slate-200">
      <div class="flex items-center gap-3">
        <div>
          <label for="buscar" class="text-white font-semibold flex items-center gap-2 mb-2">
            <i class="fa-solid fa-search text-indigo-400"></i>
            Buscar:
          </label>
          <input
            id="buscar"
            v-model="filtros.buscar"
            type="text"
            placeholder="Cliente o #Venta..."
            class="border-2 border-slate-200 rounded-xl px-4 py-2 w-64 focus:outline-none focus:border-indigo-500 focus:ring-4 focus:ring-indigo-100 transition-all"
          />
        </div>

        <div>
          <label class="text-white font-semibold mb-3 block">Método Pago:</label>
          <select
            v-model="filtros.metodo_pago"
            class="border-2 border-slate-200 rounded-xl px-4 py-2 focus:outline-none focus:border-indigo-500 focus:ring-4 focus:ring-indigo-100 transition-all"
          >
            <option value=""style="color:black;">Todos</option>
            <option value="efectivo"style="color:black;" >Efectivo</option>
            <option value="tarjeta" style="color:black;" >Tarjeta</option>
            <option value="transferencia" style="color:black;">Transferencia</option>
            <option value="nequi" style="color:black;">Nequi</option>
            <option value="daviplata" style="color:black;">Daviplata</option>

          </select>
        </div>

        <div>
          <label class="text-white font-semibold mb-2 block">Desde:</label>
          <input
            v-model="filtros.fecha_desde"
            type="date"
            class="border-2 border-slate-200 rounded-xl px-4 py-2 focus:outline-none focus:border-indigo-500 focus:ring-4 focus:ring-indigo-100 transition-all"
          />
        </div>

        <div>
          <label class="text-white font-semibold mb-2 block">Hasta:</label>
          <input
            v-model="filtros.fecha_hasta"
            type="date"
            class="border-2 border-slate-200 rounded-xl px-4 py-2 focus:outline-none focus:border-indigo-500 focus:ring-4 focus:ring-indigo-100 transition-all"
          />
        </div>
      </div>

      <button
        @click="limpiarFiltros"
        class="bg-slate-200 hover:bg-slate-300 text-slate-700 px-4 py-2 rounded-xl flex items-center gap-2 transition-all"
      >
        <i class="fa-solid fa-rotate-right"></i> Limpiar
      </button>
    </div>

    <!-- Tabla -->
    <div class="bg-gray-800 rounded-xl shadow-xl overflow-hidden border border-slate-200">
      <div v-if="cargando" class="p-8 text-center">
        <i class="fa-solid fa-spinner fa-spin text-4xl text-indigo-600"></i>
        <p class="text-white mt-4">Cargando ventas...</p>
      </div>

      <div v-else class="overflow-x-auto">
        <table class="w-full text-left border-collapse">
          <thead class="bg-gradient-to-r from-indigo-600 to-purple-600 text-white">
            <tr>
              <th class="py-4 px-6 font-semibold">#</th>
              <th class="py-4 px-6 font-semibold">Cliente</th>
              <th class="py-4 px-6 font-semibold">Fecha</th>
              <th class="py-4 px-6 font-semibold">Método Pago</th>
              <th class="py-4 px-6 font-semibold">Total</th>
              <th class="py-4 px-6 text-center font-semibold">Acciones</th>
            </tr>
          </thead>
          <tbody>
            <tr
              v-for="venta in ventasFiltradas"
              :key="venta.id"
              class="border-b border-slate-700 hover:bg-slate-700 transition-all"
            >
              <td class="py-4 px-6 font-medium text-white">{{ venta.id }}</td>
              <td class="py-4 px-6 text-white">{{ venta.cliente?.nombre || 'N/A' }}</td>
              <td class="py-4 px-6 text-white">{{ venta.fecha }}</td>
              <td class="py-4 px-6">
                <span class="px-3 py-1 text-xs rounded-full font-semibold bg-blue-100 text-blue-700 capitalize">
                  {{ venta.metodo_pago }}
                </span>
              </td>
              <td class="py-4 px-6 font-bold text-green-400">
                ${{ venta.total.toLocaleString() }}
              </td>
              
              <td class="py-4 px-6 text-center flex justify-center gap-2">
                <button
                  @click="verDetalle(venta)"
                  class="text-blue-300 bg-blue-900/40 w-9 h-9 rounded-lg"
                  title="Ver detalle"
                >
                  <i class="fa-solid fa-eye"></i>
                </button>

                <button
                  @click="editarVenta(venta)"
                  class="text-yellow-300 bg-yellow-900/30 w-9 h-9 rounded-lg"
                  title="Editar"
                >
                  <i class="fa-solid fa-pen"></i>
                </button>

                <button
                  @click="confirmarEliminar(venta)"
                  class="text-red-300 bg-red-900/40 w-9 h-9 rounded-lg"
                  title="Eliminar"
                >
                  <i class="fa-solid fa-trash"></i>
                </button>
              </td>

            </tr>

            <tr v-if="ventasFiltradas.length === 0">
              <td colspan="6" class="py-8 text-center text-gray-400">
                <i class="fa-solid fa-inbox text-4xl mb-2"></i>
                <p>No hay ventas registradas</p>
              </td>
            </tr>
          </tbody>
        </table>
      </div>

      <!-- Paginación -->
      <div v-if="totalPaginas > 1" class="bg-slate-700 px-6 py-4 flex justify-center gap-2">
        <button
          v-for="pagina in totalPaginas"
          :key="pagina"
          @click="cargarVentas(pagina)"
          :class="[
            'px-4 py-2 rounded-lg transition-all',
            pagina === paginaActual
              ? 'bg-indigo-600 text-white'
              : 'bg-slate-600 text-white hover:bg-slate-500'
          ]"
        >
          {{ pagina }}
        </button>
      </div>
    </div>

    <!-- Modal Detalle -->
    <div
      v-if="modalDetalle"
      class="fixed inset-0 bg-black/75 flex items-center justify-center z-50 p-4"
      @click.self="cerrarModalDetalle"
    >
      <div class="bg-gray-700 rounded-2xl shadow-2xl max-w-3xl w-full p-8 transform transition-all max-h-[90vh] overflow-y-auto">
        <div class="flex items-center justify-between mb-6">
          <h2 class="text-2xl font-bold text-white flex items-center gap-3">
            <div class="w-10 h-10 bg-gradient-to-r from-blue-500 to-indigo-600 rounded-lg flex items-center justify-center">
              <i class="fa-solid fa-receipt text-white">!</i>
            </div>
            Detalle Venta #{{ ventaSeleccionada?.id }}
          </h2>
          <button
            @click="cerrarModalDetalle"
            class="text-gray-400 hover:text-gray-600 w-8 h-8 rounded-lg hover:bg-gray-100 transition-all"
          >
            <i class="fa-solid fa-times text-xl"></i>
          </button>
        </div>

        <!-- Información General -->
        <div class="grid grid-cols-2 gap-4 mb-6 bg-gray-500 p-4 rounded-xl">
          <div>
            <p class="text-s text-black">Cliente:</p>
            <p class="font-semibold">{{ ventaSeleccionada?.cliente?.nombre }}</p>
          </div>
          <div>
            <p class="text-s text-black">Fecha:</p>
            <p class="font-semibold">{{ ventaSeleccionada?.fecha }}</p>
          </div>
          <div>
            <p class="text-s text-black">Método de Pago:</p>
            <p class="font-semibold capitalize">{{ ventaSeleccionada?.metodo_pago }}</p>
          </div>
          <div>
            <p class="text-s text-black">Usuario:</p>
            <p class="font-semibold">{{ ventaSeleccionada?.usuario?.nombre || 'N/A' }}</p>
          </div>
        </div>

        <!-- Productos -->
        <h3 class="font-bold text-gray-800 mb-3">Productos:</h3>
        <table class="w-full mb-6">
          <thead class="bg-gradient-to-r from-indigo-600 to-purple-600 text-white">
            <tr>
              <th class="py-2 px-4 text-left rounded-tl-lg">Producto</th>
              <th class="py-2 px-4 text-center">Cantidad</th>
              <th class="py-2 px-4 text-right">Precio</th>
              <th class="py-2 px-4 text-right rounded-tr-lg">Subtotal</th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="det in ventaSeleccionada?.detalles" :key="det.id" class="border-b border-slate-100">
              <td class="py-2 px-4">{{ det.producto.nombre }}</td>
              <td class="py-2 px-4 text-center">{{ det.cantidad }}</td>
              <td class="py-2 px-4 text-right">${{ det.precio.toLocaleString() }}</td>
              <td class="py-2 px-4 text-right font-semibold">${{ det.subtotal.toLocaleString() }}</td>
            </tr>
          </tbody>
          <tfoot>
            <tr>
              <td colspan="3" class="py-3 px-4 text-right font-bold">Total:</td>
              <td class="py-3 px-4 text-right font-bold text-green-600 text-lg">
                ${{ ventaSeleccionada?.total.toLocaleString() }}
              </td>
            </tr>
          </tfoot>
        </table>

        <div class="flex justify-end">
          <button
            @click="cerrarModalDetalle"
            class="px-6 py-3 bg-gray-200 hover:bg-gray-300 text-gray-700 rounded-xl transition-all font-semibold"
          >
            Cerrar
          </button>
        </div>
      </div>
    </div>

      <!-- Modal Editar (Formulario) -->
      <div
        v-if="modalEditar"
        class="fixed inset-0 bg-black/75 flex items-center justify-center z-50 p-4"
        @click.self="modalEditar = false"
      >
        <div class="bg-gray-700 rounded-2xl shadow-2xl max-w-4xl w-full p-8 transform transition-all max-h-[90vh] overflow-y-auto">
          <div class="flex items-center justify-between mb-6">
            <h2 class="text-2xl font-bold text-white">Editar Venta #{{ ventaSeleccionada?.id }}</h2>
            <button @click="modalEditar = false" class="text-gray-400 hover:text-gray-600 w-8 h-8 rounded-lg hover:bg-gray-100 transition-all">
              <i class="fa-solid fa-times text-xl"></i>
            </button>
          </div>

          <VentaForm :venta="ventaSeleccionada" @venta-actualizada="onVentaActualizada" @venta-creada="onVentaActualizada" />
        </div>
      </div>

      <!-- Modal Eliminar -->
    <div
      v-if="modalEliminar"
      class="fixed inset-0 bg-black/75 flex items-center justify-center z-50 p-4"
      @click.self="cerrarModalEliminar"
    >
      <div class="bg-white rounded-2xl shadow-2xl max-w-md w-full p-8 transform transition-all">
        <div class="flex flex-col items-center text-center">
          <div class="w-16 h-16 bg-red-100 rounded-full flex items-center justify-center mb-4">
            <i class="fa-solid fa-trash text-red-600 text-2xl"></i>
          </div>
          <h2 class="text-2xl font-bold text-gray-800 mb-2">¿Eliminar venta?</h2>
          <p class="text-gray-600 mb-6">
            ¿Estás seguro de eliminar la venta #{{ ventaSeleccionada?.id }}?
            Esta acción no se puede deshacer.
          </p>

          <div class="flex gap-3 w-full">
            <button
              @click="cerrarModalEliminar"
              class="flex-1 px-6 py-3 bg-gray-200 hover:bg-gray-300 text-gray-700 rounded-xl transition-all font-semibold"
            >
              Cancelar
            </button>
            <button
              @click="eliminarVenta"
              class="flex-1 px-6 py-3 bg-gradient-to-r from-red-500 to-red-600 hover:from-red-600 hover:to-red-700 text-white rounded-xl transition-all font-semibold shadow-lg"
            >
              <i class="fa-solid fa-trash mr-2"></i>
              Eliminar
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>