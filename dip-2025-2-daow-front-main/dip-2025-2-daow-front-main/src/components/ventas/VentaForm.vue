<script setup lang="ts">
import { ref, computed, onMounted, watch } from 'vue'
import api from "../../apimkdir/api";

interface Cliente {
  id: number
  nombre: string
}

interface Producto {
  id: number
  nombre: string
  precio: number
  stock: number
}

interface DetalleVenta {
  id_producto: number
  cantidad: number
  precio_unitario: number
}

const props = defineProps<{ venta?: any }>()
const emit = defineEmits(['venta-creada', 'venta-actualizada'])

// Referencias
const clientes = ref<Cliente[]>([])
const productos = ref<Producto[]>([])
const cargandoClientes = ref(false)
const cargandoProductos = ref(false)
const enviandoVenta = ref(false)

// Búsqueda de productos
const busquedaProducto = ref('')
const mostrarListaProductos = ref(false)

// Formulario
const editingId = ref<number | null>(null)
const formVenta = ref({
  id_cliente: null as number | null,
  id_usuario: 1, // TODO: Obtener del usuario autenticado
  fecha: new Date().toISOString().split('T')[0],
  metodo_pago: 'efectivo',
  detalles: [] as DetalleVenta[]
})

// Producto temporal para agregar
const productoTemp = ref({
  id_producto: null as number | null,
  cantidad: 1,
  precio_unitario: 0
})

// Computed
const productosFiltrados = computed(() => {
  if (!busquedaProducto.value) {
    return productos.value
  }
  
  const termino = busquedaProducto.value.toLowerCase()
  return productos.value.filter(p => 
    p.nombre.toLowerCase().includes(termino) ||
    p.id.toString().includes(termino)
  )
})

const productoSeleccionado = computed(() => {
  return productos.value.find(p => p.id === productoTemp.value.id_producto)
})

const totalVenta = computed(() => {
  return formVenta.value.detalles.reduce((sum, det) => {
    return sum + (det.cantidad * det.precio_unitario)
  }, 0)
})

// Métodos
const cargarClientes = async () => {
  try {
    cargandoClientes.value = true
    const response = await api.get('/clientes')
    console.log('Respuesta clientes:', response.data)
    
    // Manejar diferentes estructuras de respuesta
    if (response.data.clientes) {
      clientes.value = response.data.clientes.data || response.data.clientes
    } else if (Array.isArray(response.data)) {
      clientes.value = response.data
    } else {
      clientes.value = response.data.data || []
    }
    
    console.log('Clientes cargados:', clientes.value)
  } catch (error) {
    console.error('Error al cargar clientes:', error)
    alert('Error al cargar clientes')
  } finally {
    cargandoClientes.value = false
  }
}

const cargarProductos = async () => {
  try {
    cargandoProductos.value = true
    const response = await api.get('/productos')
    console.log('Respuesta productos:', response.data)
    
    // Manejar diferentes estructuras de respuesta
    if (response.data.productos) {
      productos.value = response.data.productos.data || response.data.productos
    } else if (Array.isArray(response.data)) {
      productos.value = response.data
    } else {
      productos.value = response.data.data || []
    }
    
    console.log('Productos cargados:', productos.value)
  } catch (error) {
    console.error('Error al cargar productos:', error)
    alert('Error al cargar productos.')
  } finally {
    cargandoProductos.value = false
  }
}

const seleccionarProducto = (producto: Producto) => {
  productoTemp.value.id_producto = producto.id
  productoTemp.value.precio_unitario = producto.precio
  busquedaProducto.value = producto.nombre
  mostrarListaProductos.value = false
}

const limpiarSeleccion = () => {
  busquedaProducto.value = ''
  productoTemp.value.id_producto = null
  productoTemp.value.precio_unitario = 0
}

const agregarProducto = () => {
  if (!productoTemp.value.id_producto) {
    alert('Selecciona un producto')
    return
  }

  if (productoTemp.value.cantidad <= 0) {
    alert('La cantidad debe ser mayor a 0')
    return
  }

  const producto = productoSeleccionado.value
  if (!producto) return

  if (productoTemp.value.cantidad > producto.stock) {
    alert(`Stock insuficiente. Disponible: ${producto.stock}`)
    return
  }

  // Verificar si ya existe el producto
  const existe = formVenta.value.detalles.find(
    d => d.id_producto === productoTemp.value.id_producto
  )

  if (existe) {
    alert('Este producto ya está agregado. Puedes modificar la cantidad directamente en la tabla.')
    return
  }

  formVenta.value.detalles.push({
    id_producto: productoTemp.value.id_producto!,
    cantidad: productoTemp.value.cantidad,
    precio_unitario: productoTemp.value.precio_unitario
  })

  // Limpiar
  limpiarSeleccion()
  productoTemp.value.cantidad = 1
}

const eliminarProducto = (index: number) => {
  formVenta.value.detalles.splice(index, 1)
}

const aumentarCantidad = (index: number) => {
  const detalle = formVenta.value.detalles[index]
  const producto = productos.value.find(p => p.id === detalle.id_producto)
  
  if (producto && detalle.cantidad < producto.stock) {
    detalle.cantidad++
  } else {
    alert(`Stock máximo alcanzado: ${producto?.stock}`)
  }
}

const disminuirCantidad = (index: number) => {
  const detalle = formVenta.value.detalles[index]
  if (detalle.cantidad > 1) {
    detalle.cantidad--
  }
}

const getNombreProducto = (id: number) => {
  return productos.value.find(p => p.id === id)?.nombre || 'Producto no encontrado'
}

const crearVenta = async () => {
  // Validaciones
  if (!formVenta.value.id_cliente) {
    alert('Selecciona un cliente')
    return
  }

  if (formVenta.value.detalles.length === 0) {
    alert('Agrega al menos un producto')
    return
  }

  try {
    enviandoVenta.value = true

    const payload = {
      id_cliente: formVenta.value.id_cliente,
      id_usuario: formVenta.value.id_usuario,
      fecha: formVenta.value.fecha,
      metodo_pago: formVenta.value.metodo_pago,
      detalles: formVenta.value.detalles
    }

    console.log('Enviando venta:', payload)

    let response
    if (editingId.value) {
      // Actualizar venta existente
      response = await api.put(`/ventas/${editingId.value}`, payload)
      alert('Venta actualizada exitosamente!')
      emit('venta-actualizada', response.data.venta)
    } else {
      response = await api.post('/ventas', payload)
      alert('Venta creada exitosamente!')
      emit('venta-creada', response.data.venta)
    }

    // Limpiar formulario y estado de edición
    limpiarFormulario()
    editingId.value = null

    // Recargar productos para actualizar stock
    await cargarProductos()

  } catch (error: any) {
    console.error('Error al crear venta:', error)
    const mensaje = error.response?.data?.message || 'Error al crear la venta'
    alert(` ${mensaje}`)
  } finally {
    enviandoVenta.value = false
  }
}

const limpiarFormulario = () => {
  formVenta.value = {
    id_cliente: null,
    id_usuario: 1,
    fecha: new Date().toISOString().split('T')[0],
    metodo_pago: 'efectivo',
    detalles: []
  }
  limpiarSeleccion()
  productoTemp.value.cantidad = 1
}

// Lifecycle
onMounted(() => {
  cargarClientes()
  cargarProductos()
})

// Si viene una venta para editar, precargar el formulario
watch(() => props.venta, (venta) => {
  if (!venta) return
  try {
    editingId.value = venta.id || null
    formVenta.value.id_cliente = venta.cliente_id || venta.cliente?.id || null
    formVenta.value.id_usuario = venta.usuario_id || venta.usuario?.id || 1
    formVenta.value.fecha = venta.fecha || formVenta.value.fecha
    formVenta.value.metodo_pago = venta.metodo_pago || formVenta.value.metodo_pago

    // Mapear detalles
    if (venta.detalles && Array.isArray(venta.detalles)) {
      formVenta.value.detalles = venta.detalles.map((d: any) => ({
        id_producto: d.producto_id || d.producto?.id || d.id_producto || null,
        cantidad: d.cantidad || 1,
        precio_unitario: d.precio || d.precio_unitario || 0
      }))
    }
  } catch (e) {
    console.error('Error al precargar venta para edición:', e)
  }
}, { immediate: true })
</script>

<template>
  <div class="bg-gray-750 rounded-xl shadow-lg p-6 border border-slate-200">
    <h2 class="text-2xl font-bold text-white flex items-center gap-3 mb-6">
      <div class="w-10 h-10 bg-gradient-to-r from-green-500 to-emerald-500 rounded-lg flex items-center justify-center">
        <i class="fa-solid" :class="editingId ? 'fa-pen' : 'fa-plus'" style="color: white"></i>
      </div>
      {{ editingId ? 'Editar Venta' : 'Nueva Venta' }}
    </h2>

    <form @submit.prevent="crearVenta" class="space-y-6">
      <!-- Información General -->
      <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
        <div>
          <label class="block text-sm font-semibold text-white mb-2">
            Cliente *
          </label>
          <select
            v-model="formVenta.id_cliente"
            required
            class="w-full border-2 border-slate-200 rounded-xl px-4 py-3 focus:border-green-500 focus:ring-4 focus:ring-green-100 outline-none transition-all"
            :disabled="cargandoClientes"
          >
            <option :value="null">{{ cargandoClientes ? 'Cargando...' : 'Seleccionar cliente' }}</option>
            <option v-for="cliente in clientes" :key="cliente.id" :value="cliente.id">
              {{ cliente.nombre }}
            </option>
          </select>
        </div>

        <div>
          <label class="block text-sm font-semibold text-white mb-2">
            Fecha *
          </label>
          <input
            v-model="formVenta.fecha"
            type="datetime-local"
            required
            class="w-full border-2 border-slate-200 rounded-xl px-4 py-3 focus:border-green-500 focus:ring-4 focus:ring-green-100 outline-none transition-all"
            >
        </div>

        <div>
          <label class="block text-sm font-semibold text-white mb-2">
            Método de Pago *
          </label>
          <select
            v-model="formVenta.metodo_pago"
            required
            class="w-full border-2 border-slate-200 rounded-xl px-4 py-3 focus:border-green-500 focus:ring-4 focus:ring-green-100 outline-none transition-all"
          >
            <option value="efectivo" style="color: black;" >Efectivo</option>
            <option value="tarjeta" style="color: black;" >Tarjeta</option>
            <option value="transferencia" style="color: black;" >Transferencia</option>
            <option value="nequi" style="color: black;" > Nequi</option>
            <option value="daviplata" style="color: black;" >Daviplata</option>
          </select>
        </div>
      </div>

      <!-- Agregar Productos con búsqueda -->
      <div class="bg-gray-800 rounded-xl p-4 border-2 border-slate-200">
        <h3 class="font-semibold white mb-3 flex items-center gap-2">
          <i class="fa-solid fa-box text-indigo-600"></i>
          Agregar Productos
        </h3>

        <div class="grid grid-cols-1 md:grid-cols-12 gap-3">
          <!-- Búsqueda de producto con autocompletado -->
          <div class="md:col-span-6 relative">
            <label class="block text-sm font-semibold text-white mb-2">Buscar Producto</label>
            <input
              v-model="busquedaProducto"
              @focus="mostrarListaProductos = true"
              @input="mostrarListaProductos = true"
              type="text"
              placeholder="Escribe para buscar..."
              class="w-full border-2 border-slate-200 rounded-xl px-4 py-2 focus:border-indigo-500 focus:ring-4 focus:ring-indigo-100 outline-none transition-all"
              :disabled="cargandoProductos"
            />
            
            <!-- Lista desplegable de productos -->
            <div
              v-if="mostrarListaProductos && productosFiltrados.length > 0"
              class="absolute z-10 w-full mt-1 bg-white border-2 border-indigo-200 rounded-xl shadow-xl max-h-60 overflow-y-auto"
            >
              <div
                v-for="producto in productosFiltrados"
                :key="producto.id"
                @click="seleccionarProducto(producto)"
                class="px-4 py-3 hover:bg-indigo-50 cursor-pointer border-b border-slate-100 last:border-0 transition-all"
              >
                <div class="flex justify-between items-center">
                  <div>
                    <p class="font-semibold text-gray-800">{{ producto.nombre }}</p>
                    <p class="text-sm text-gray-600">Stock: {{ producto.stock }} | Precio: ${{ producto.precio.toLocaleString() }}</p>
                  </div>
                  <i class="fa-solid fa-circle-plus text-indigo-600 text-xl"></i>
                </div>
              </div>
            </div>

            <!-- Mensaje si no hay productos -->
            <div
              v-if="mostrarListaProductos && productosFiltrados.length === 0 && busquedaProducto"
              class="absolute z-10 w-full mt-1 bg-white border-2 border-slate-200 rounded-xl shadow-xl p-4 text-center text-gray-500"
            >
              <i class="fa-solid fa-search text-2xl mb-2"></i>
              <p>No se encontraron productos</p>
            </div>

            <!-- Botón para limpiar búsqueda -->
            <button
              v-if="busquedaProducto"
              @click.prevent="limpiarSeleccion"
              type="button"
              class="absolute right-3 top-11 text-gray-400 hover:text-gray-600"
            >
              <i class="fa-solid fa-times"></i>
            </button>
          </div>

          <div class="md:col-span-2">
            <label class="block text-sm font-semibold text-white mb-2">Cantidad</label>
            <input
              v-model.number="productoTemp.cantidad"
              type="number"
              min="1"
              placeholder="Cantidad"
              class="w-full border-2 border-slate-200 rounded-xl px-4 py-2 focus:border-indigo-500 focus:ring-4 focus:ring-indigo-100 outline-none transition-all"
            />
          </div>

          <div class="md:col-span-2">
            <label class="block text-sm font-semibold text-white mb-2">Precio unitario</label>
            <input
              v-model.number="productoTemp.precio_unitario"
              type="number"
              min="0"
              step="0.01"
              placeholder="Precio"
              class="w-full border-2 border-slate-200 rounded-xl px-4 py-2 focus:border-indigo-500 focus:ring-4 focus:ring-indigo-100 outline-none transition-all"
            />
          </div>

          <div class="md:col-span-2 flex items-end">
            <button
              @click.prevent="agregarProducto"
              type="button"
              :disabled="!productoTemp.id_producto"
              class="w-full bg-gradient-to-r from-indigo-500 to-purple-500 hover:from-indigo-600 hover:to-purple-600 text-white px-4 py-2 rounded-xl transition-all font-semibold disabled:opacity-50 disabled:cursor-not-allowed"
            >
              <i class="fa-solid fa-plus mr-2"></i>
              Agregar
            </button>
          </div>
        </div>

        <!-- Mostrar producto seleccionado -->
        <div v-if="productoSeleccionado" class="mt-3 p-3 bg-indigo-50 border-2 border-indigo-200 rounded-xl">
          <p class="text-sm text-gray-700">
            <strong>Producto seleccionado:</strong> {{ productoSeleccionado.nombre }} 
            | Stock disponible: <strong>{{ productoSeleccionado.stock }}</strong>
          </p>
        </div>
      </div>

      <!-- Lista de Productos Agregados -->
      <div v-if="formVenta.detalles.length > 0" class="bg-gray-700 rounded-xl border-2 border-slate-200 overflow-hidden">
        <table class="w-full">
          <thead class="bg-gradient-to-r from-indigo-600 to-purple-600 text-white">
            <tr>
              <th class="py-3 px-4 text-left">Producto</th>
              <th class="py-3 px-4 text-center">Cantidad</th>
              <th class="py-3 px-4 text-right">Precio Unit.</th>
              <th class="py-3 px-4 text-right">Subtotal</th>
              <th class="py-3 px-4 text-center">Acción</th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="(det, index) in formVenta.detalles" :key="index" class="border-b border-slate-100  transition-all">
              <td class="py-3 px-4">{{ getNombreProducto(det.id_producto) }}</td>
              <td class="py-3 px-4 text-center">
                <div class="flex items-center justify-center gap-2">
                  <button
                    @click.prevent="disminuirCantidad(index)"
                    type="button"
                    class="w-7 h-7 bg-white text-black rounded-lg "
                  >
                    <i class="fa-solid fa-minus text-sm"></i>
                  </button>
                  <span class="font-semibold w-12 text-center text-black">{{ det.cantidad }}</span>
                  <button
                    @click.prevent="aumentarCantidad(index)"
                    type="button"
                    class="w-7 h-7 bg-white text-black rounded-lg"
                  >
                    <i class="fa-solid fa-plus text-sm"></i>
                  </button>
                </div>
              </td>
              <td class="py-3 px-4 text-right">${{ det.precio_unitario.toLocaleString() }}</td>
              <td class="py-3 px-4 text-right font-semibold">
                ${{ (det.cantidad * det.precio_unitario).toLocaleString() }}
              </td>
              <td class="py-3 px-4 text-center">
                <button
                  @click.prevent="eliminarProducto(index)"
                  type="button"
                  class="bg-red-800 w-8 h-8 rounded-lg "
                >
                  <i class="fa-solid fa-trash"></i>
                </button>
              </td>
            </tr>
          </tbody>
          <tfoot class="bg-gray-800">
            <tr>
              <td colspan="3" class="py-3 px-4 text-right font-bold text-gray-800">Total:</td>
              <td class="py-3 px-4 text-right font-bold text-green-600 text-lg">
                ${{ totalVenta.toLocaleString() }}
              </td>
              <td></td>
            </tr>
          </tfoot>
        </table>
      </div>

      <!-- Mensaje si no hay productos agregados -->
      <div v-else class="bg-slate-50 border-2 border-dashed border-slate-300 rounded-xl p-8 text-center">
        <i class="fa-solid fa-shopping-cart text-4xl text-slate-400 mb-3"></i>
        <p class="text-slate-600">No hay productos agregados. Busca y agrega productos para crear la venta.</p>
      </div>

      <!-- Botones -->
      <div class="flex gap-3 justify-end">
        <button
          @click.prevent="limpiarFormulario"
          type="button"
          class="px-6 py-3 bg-gray-200 hover:bg-gray-300 text-gray-700 rounded-xl transition-all font-semibold"
        >
          <i class="fa-solid fa-times mr-2"></i>
          Limpiar
        </button>
        <button
          type="submit"
          :disabled="enviandoVenta || formVenta.detalles.length === 0"
          class="px-6 py-3 bg-gradient-to-r from-green-500 to-emerald-500 hover:from-green-600 hover:to-emerald-600 text-white rounded-xl transition-all font-semibold shadow-lg disabled:opacity-50 disabled:cursor-not-allowed"
        >
          <i class="fa-solid fa-save mr-2"></i>
          {{ enviandoVenta ? 'Guardando...' : (editingId ? 'Actualizar Venta' : 'Crear Venta') }}
        </button>
      </div>
    </form>
  </div>
</template>

<style scoped>
/* Ocultar flechas de scroll en la lista de productos */
.overflow-y-auto::-webkit-scrollbar {
  width: 8px;
}

.overflow-y-auto::-webkit-scrollbar-track {
  background: #f1f1f1;
  border-radius: 10px;
}

.overflow-y-auto::-webkit-scrollbar-thumb {
  background: #888;
  border-radius: 10px;
}

.overflow-y-auto::-webkit-scrollbar-thumb:hover {
  background: #555;
}
</style>