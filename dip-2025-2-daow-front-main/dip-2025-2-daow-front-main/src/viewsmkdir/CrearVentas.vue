<script lang="ts" setup>
import { ref, computed, onMounted } from 'vue'
import axios from 'axios'
import api from '../apimkdir/api' //instancia de API configurada

const baseUrl = '/api/ventas'

/* --------------------------------------------------------
   TIPOS
-------------------------------------------------------- */
interface Cliente {
  id: number
  nombre: string
}

interface Producto {
  id: number
  nombre: string
  precio: number
  descripcion?: string
  stock: number
  categoria?: string
}

interface ProductoEnVenta {
  id: number
  nombre: string
  precio: number
  cantidad: number
  stockDisponible: number
}

/* --------------------------------------------------------
   DATA
-------------------------------------------------------- */
const clientes = ref<Cliente[]>([
  { id: 1, nombre: 'Carlos Pérez' },
  { id: 2, nombre: 'Ana Torres' },
  { id: 3, nombre: 'Luis Gómez' },
  { id: 4, nombre: 'María Rodríguez' },
  { id: 5, nombre: 'Jorge Ramírez' },
])

const productos = ref<Producto[]>([])
const cargandoProductos = ref(false)

/* --------------------------------------------------------
   ESTADO DEL FORMULARIO
-------------------------------------------------------- */
const clienteSeleccionado = ref<Cliente | null>(null)
const clienteBuscado = ref('')
const productoBuscado = ref('')
const productosVenta = ref<ProductoEnVenta[]>([])

/* --------------------------------------------------------
   CARGAR PRODUCTOS DESDE LA API
-------------------------------------------------------- */ 
const cargarProductos = async () => {
  try {
    cargandoProductos.value = true
    const res = await api.get('/productos')
    productos.value = res.data.data || res.data
    console.log('Productos cargados:', productos.value)
  } catch (error) {
    console.error('Error cargando productos:', error)
    alert('Error al cargar los productos desde la base de datos')
  } finally {
    cargandoProductos.value = false
  }
}

/* --------------------------------------------------------
   CARGAR AL MONTAR EL COMPONENTE
-------------------------------------------------------- */
onMounted(() => {
  cargarProductos()
})

/* --------------------------------------------------------
   FILTRO DE CLIENTES
-------------------------------------------------------- */
const clientesFiltrados = computed(() => {
  if (!clienteBuscado.value) return []

  return clientes.value.filter((c) => {
    const texto = clienteBuscado.value.toLowerCase()

    return (
      c.nombre.toLowerCase().includes(texto) ||
      String(c.id).toLowerCase().includes(texto)
    )
  })
})

/* --------------------------------------------------------
   FILTRO DE PRODUCTOS
-------------------------------------------------------- */
const productosFiltrados = computed(() => {
  if (!productoBuscado.value) return []

  return productos.value.filter((p) => {
    const texto = productoBuscado.value.toLowerCase()

    return (
      p.nombre.toLowerCase().includes(texto) ||
      String(p.id).toLowerCase().includes(texto) ||
      (p.categoria && p.categoria.toLowerCase().includes(texto))
    )
  })
})

/* --------------------------------------------------------
   SELECCIONAR CLIENTE
-------------------------------------------------------- */
const seleccionarCliente = (cliente: Cliente) => {
  clienteSeleccionado.value = cliente
  clienteBuscado.value = ''
}

/* --------------------------------------------------------
   LIMPIAR CLIENTE
-------------------------------------------------------- */
const limpiarCliente = () => {
  clienteSeleccionado.value = null
}

/* --------------------------------------------------------
   AGREGAR PRODUCTO A LA VENTA
-------------------------------------------------------- */
const agregarProducto = (producto: Producto) => {
  // Validar que haya stock disponible
  if (producto.stock <= 0) {
    alert(`El producto "${producto.nombre}" no tiene stock disponible`)
    return
  }

  const existe = productosVenta.value.find((p) => p.id === producto.id)
  
  if (existe) {
    // Validar que no exceda el stock
    if (existe.cantidad >= producto.stock) {
      alert(`No hay más stock disponible de "${producto.nombre}". Stock actual: ${producto.stock}`)
      return
    }
    existe.cantidad++
  } else {
    productosVenta.value.push({
      id: producto.id,
      nombre: producto.nombre,
      precio: producto.precio,
      cantidad: 1,
      stockDisponible: producto.stock
    })
  }
  
  // Limpiar búsqueda después de agregar
  productoBuscado.value = ''
}

/* --------------------------------------------------------
   VALIDAR CANTIDAD AL CAMBIAR INPUT
-------------------------------------------------------- */
const validarCantidad = (producto: ProductoEnVenta) => {
  if (producto.cantidad > producto.stockDisponible) {
    alert(`Stock insuficiente. Disponible: ${producto.stockDisponible}`)
    producto.cantidad = producto.stockDisponible
  }
  if (producto.cantidad < 1) {
    producto.cantidad = 1
  }
}

/* --------------------------------------------------------
   ELIMINAR PRODUCTO
-------------------------------------------------------- */
const eliminarProducto = (id: number) => {
  productosVenta.value = productosVenta.value.filter((p) => p.id !== id)
}

/* --------------------------------------------------------
   TOTAL
-------------------------------------------------------- */
const totalVenta = computed(() => {
  return productosVenta.value.reduce((acc, p) => acc + p.precio * p.cantidad, 0)
})

/* --------------------------------------------------------
   JSON FINAL PARA EL POST
-------------------------------------------------------- */
const jsonFinal = computed(() => ({
  cliente_id: clienteSeleccionado.value?.id,
  productos: productosVenta.value.map((p) => ({
    id: p.id,
    cantidad: p.cantidad,
  })),
  total: totalVenta.value,
}))

/* --------------------------------------------------------
   ENVIAR VENTA
-------------------------------------------------------- */
const guardandoVenta = ref(false)

const guardarVenta = async () => {
  if (!clienteSeleccionado.value) {
    alert('Por favor selecciona un cliente.')
    return
  }

  if (productosVenta.value.length === 0) {
    alert('Debe agregar al menos 1 producto.')
    return
  }

  try {
    guardandoVenta.value = true
    const response = await api.post(baseUrl, jsonFinal.value)
    console.log('Venta registrada:', response.data)
    alert('Venta guardada con éxito!')
    
    // Limpiar formulario
    clienteSeleccionado.value = null
    productosVenta.value = []
    
    // Recargar productos para actualizar stock
    await cargarProductos()
  } catch (error) {
    console.error('Error al guardar la venta:', error)
    alert('Error al guardar la venta.')
  } finally {
    guardandoVenta.value = false
  }
}
</script>

<template>
  <div class="min-h-screen bg-gradient-to-r from-indigo-300 to-purple-400 bg-clip-text text-transparent ml-2">
    <div class="max-w-7xl mx-auto">
      <!-- HEADER CON GRADIENTE -->
      <div class="bg-gradient-to-r from-indigo-300 to-purple-400 rounded-2xl shadow-xl p-8 mb-8">
        <h1 class="text-3xl md:text-4xl font-bold text-black flex items-center gap-3">
          <svg class="w-10 h-10" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2.293 2.293c-.63.63-.184 1.707.707 1.707H17m0 0a2 2 0 100 4 2 2 0 000-4zm-8 2a2 2 0 11-4 0 2 2 0 014 0z" />
          </svg>
          Nueva Venta
        </h1>
        <p class="text-black mt-2">Sistema de gestión de ventas - Repuestos automotriz</p>
      </div>

      <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
        <!-- COLUMNA IZQUIERDA: Cliente y Productos -->
        <div class="lg:col-span-2 space-y-6">
          <!-- CLIENTE CARD -->
          <div class="bg-gray-800 rounded-xl shadow-lg p-6 border border-slate-200 hover:shadow-xl transition-shadow">
            <label class="block text-sm font-semibold text-white mb-3 flex items-center gap-2">
              <svg class="w-5 h-5 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z" />
              </svg>
              Cliente
            </label>

            <!-- Cliente seleccionado -->
            <div v-if="clienteSeleccionado" class="flex items-center justify-between p-4 bg-gradient-to-r from-green-50 to-emerald-50 border-2 border-green-200 rounded-xl mb-3">
              <div class="flex items-center gap-3">
                <div class="w-10 h-10 bg-green-500 rounded-full flex items-center justify-center text-white font-bold">
                  {{ clienteSeleccionado.nombre.charAt(0) }}
                </div>
                <div>
                  <p class="font-semibold text-slate-800">{{ clienteSeleccionado.nombre }}</p>
                  <p class="text-xs text-slate-500">ID: {{ clienteSeleccionado.id }}</p>
                </div>
              </div>
              <button
                @click="limpiarCliente"
                class="w-8 h-8 rounded-lg bg-red-100 text-red-600 hover:bg-red-600 hover:text-white transition-all font-bold"
              >
                ✕
              </button>
            </div>

            <!-- Buscador de cliente -->
            <div v-else>
              <input
                v-model="clienteBuscado"
                type="text"
                placeholder="Buscar por nombre o ID..."
                class="text-zinc-900 w-full px-4 py-3 border-2 border-slate-200 rounded-xl focus:border-blue-500 focus:ring-4 focus:ring-blue-100 outline-none transition-all bg-gray-300 "
              />

              <div class="mt-3 border-2 border-slate-200 rounded-xl overflow-hidden max-h-60 overflow-y-auto bg-slate-50">
                <div
                  v-for="c in clientesFiltrados"
                  :key="c.id"
                  @click="seleccionarCliente(c)"
                  class="p-4 hover:bg-gradient-to-r hover:from-blue-50 hover:to-indigo-50 cursor-pointer border-b border-slate-100 last:border-b-0 transition-all group"
                >
                  <div class="flex items-center gap-3">
                    <div class="w-10 h-10 bg-blue-500 rounded-full flex items-center justify-center text-white font-bold group-hover:bg-blue-600 transition-colors">
                      {{ c.nombre.charAt(0) }}
                    </div>
                    <div class="flex-1">
                      <span class="font-medium text-slate-800 group-hover:text-blue-600 transition-colors">{{ c.nombre }}</span>
                      <p class="text-xs text-slate-500">ID: {{ c.id }}</p>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- BUSCAR PRODUCTOS CARD -->
          <div class="bg-gray-800 rounded-xl shadow-lg p-6 border border-slate-200 hover:shadow-xl transition-shadow">
            <label class="block text-sm font-semibold text-white mb-3 flex items-center gap-2">
              <svg class="w-5 h-5 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
              </svg>
              Buscar producto
            </label>

            <!-- Loading de productos -->
            <div v-if="cargandoProductos" class="text-center py-8">
              <div class="inline-block animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
              <p class="text-slate-500 mt-2">Cargando productos...</p>
            </div>

            <div v-else>
              <input
                v-model="productoBuscado"
                type="text"
                placeholder="Buscar por nombre, ID o categoría..."
                class="text-black w-full px-4 py-3 border-2 border-slate-200 rounded-xl focus:border-blue-500 focus:ring-4 focus:ring-blue-100 outline-none transition-all bg-gray-300 hover:bg-white"
              />

              <div class="mt-4 border-2 border-slate-200 rounded-xl overflow-hidden max-h-72 overflow-y-auto bg-slate-50">
                <div
                  v-for="p in productosFiltrados"
                  :key="p.id"
                  @click="agregarProducto(p)"
                  class="p-4 hover:bg-gradient-to-r hover:from-blue-50 hover:to-indigo-50 cursor-pointer border-b border-slate-100 last:border-b-0 transition-all group"
                  :class="{ 'opacity-50 cursor-not-allowed': p.stock <= 0 }"
                >
                  <div class="flex justify-between items-start">
                    <div class="flex-1">
                      <div class="flex items-center gap-2">
                        <span class="font-medium text-slate-800 group-hover:text-blue-600 transition-colors">
                          {{ p.nombre }}
                        </span>
                        <span v-if="p.categoria" class="text-xs px-2 py-1 bg-blue-100 text-blue-700 rounded-full">
                          {{ p.categoria }}
                        </span>
                      </div>
                      <p class="text-xs text-slate-500 mt-1">{{ p.descripcion }}</p>
                      <div class="flex items-center gap-2 mt-2">
                        <span 
                          class="text-xs font-semibold px-2 py-1 rounded"
                          :class="p.stock > 10 ? 'bg-green-100 text-green-700' : 
                                  p.stock > 0 ? 'bg-yellow-100 text-yellow-700' : 
                                  'bg-red-100 text-red-700'"
                        >
                          Stock: {{ p.stock }}
                        </span>
                      </div>
                    </div>
                    <span class="text-lg font-bold text-blue-600 ml-4">${{ p.precio.toLocaleString() }}</span>
                  </div>
                </div>

                <div v-if="productosFiltrados.length === 0 && productoBuscado" class="p-8 text-center text-slate-500">
                  <svg class="w-16 h-16 mx-auto mb-2 text-slate-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9.172 16.172a4 4 0 015.656 0M9 10h.01M15 10h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
                  </svg>
                  No se encontraron productos
                </div>
              </div>
            </div>
          </div>

          <!-- LISTA DE PRODUCTOS AGREGADOS -->
          <div class="bg-gray-800  rounded-xl shadow-lg p-6 border border-slate-200">
            <h2 class="text-xl font-bold text-white mb-4 flex items-center gap-2">
              <svg class="w-6 h-6 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2" />
              </svg>
              Productos agregados
            </h2>

            <div v-if="productosVenta.length === 0" class="text-center py-12 text-slate-400">
              <svg class="w-20 h-20 mx-auto mb-3 text-slate-200" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 11V7a4 4 0 00-8 0v4M5 9h14l1 12H4L5 9z" />
              </svg>
              <p class="text-lg">No hay productos agregados</p>
              <p class="text-sm mt-1">Busca y selecciona productos para agregar a la venta</p>
            </div>

            <div v-else class="overflow-x-auto">
              <table class="w-full">
                <thead>
                  <tr class="bg-gray-800  from-slate-100 to-slate-50">
                    <th class="p-3 text-left text-sm font-semibold text-white">Producto</th>
                    <th class="p-3 text-right text-sm font-semibold text-white">Precio</th>
                    <th class="p-3 text-center text-sm font-semibold text-white">Cantidad</th>
                    <th class="p-3 text-right text-sm font-semibold text-white">Subtotal</th>
                    <th class="p-3"></th>
                  </tr>
                </thead>

                <tbody>
                  <tr v-for="p in productosVenta" :key="p.id" class="border-b border-slate-100 transition-colors">
                    <td class="p-3">
                      <div>
                        <p class="text-white font-medium">{{ p.nombre }}</p>
                        <p class="text-xs text-white">Stock disponible: {{ p.stockDisponible }}</p>
                      </div>
                    </td>
                    <td class="p-3 text-right text-white">${{ p.precio.toLocaleString() }}</td>
                    <td class="p-3 text-center">
                      <input
                        type="number"
                        min="1"
                        :max="p.stockDisponible"
                        v-model.number="p.cantidad"
                        @change="validarCantidad(p)"
                        class="text-white w-20 px-3 py-2 border-2 border-slate-200 rounded-lg text-center focus:border-blue-500 focus:ring-2 focus:ring-blue-100 outline-none"
                      />
                    </td>
                    <td class="p-3 text-right font-semibold text-white">${{ (p.precio * p.cantidad).toLocaleString() }}</td>
                    <td class="p-3 text-center">
                      <button
                        @click="eliminarProducto(p.id)"
                        class="w-8 h-8 rounded-lg bg-red-50 text-red-600 hover:bg-red-600 hover:text-white transition-all font-bold"
                      >
                        ✕
                      </button>
                    </td>
                  </tr>
                </tbody>
              </table>
            </div>
          </div>

          <!-- JSON DEBUG -->
          <details class="bg-slate-900 rounded-xl shadow-lg overflow-hidden">
            <summary class="px-4 py-3 cursor-pointer text-green-400 font-mono text-sm hover:bg-slate-800 transition-colors">
              Ver JSON (debug)
            </summary>
            <pre class="text-green-400 p-4 text-xs overflow-x-auto">{{ JSON.stringify(jsonFinal, null, 2) }}</pre>
          </details>
        </div>

        <!-- COLUMNA DERECHA: Resumen y Total -->
        <div class="space-y-6">
          <!-- RESUMEN CARD -->
          <div class="bg-gradient-to-r from-indigo-300 to-purple-400 rounded-2xl shadow-xl p-6 text-black sticky top-4">
            <h3 class="text-lg font-semibold mb-4 flex items-center gap-2">
              <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 7h6m0 10v-3m-3 3h.01M9 17h.01M9 14h.01M12 14h.01M15 11h.01M12 11h.01M9 11h.01M7 21h10a2 2 0 002-2V5a2 2 0 00-2-2H7a2 2 0 00-2 2v14a2 2 0 002 2z" />
              </svg>
              Resumen de venta
            </h3>

            <div class="space-y-3 mb-6">
              <div class="flex justify-between items-center py-2 border-b border-blue-400/30">
                <span class="text-black-100">Productos:</span>
                <span class="font-bold">{{ productosVenta.length }}</span>
              </div>
              <div class="flex justify-between items-center py-2 border-b border-blue-400/30">
                <span class="text-black-100">Items totales:</span>
                <span class="font-bold">{{ productosVenta.reduce((acc, p) => acc + p.cantidad, 0) }}</span>
              </div>
            </div>

            <div class="bg-white/10 backdrop-blur rounded-xl p-4 mb-6">
              <div class="text-black-100 text-sm mb-1">Total a pagar</div>
              <div class="text-4xl font-bold">${{ totalVenta.toLocaleString() }}</div>
            </div>

            <button
              @click="guardarVenta"
              :disabled="guardandoVenta"
              class="w-full bg-black text-green-600 px-6 py-4 rounded-xl font-bold hover:bg-blue-50 transition-all shadow-lg hover:shadow-xl transform hover:-translate-y-0.5 flex items-center justify-center gap-2 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              <svg v-if="!guardandoVenta" class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
              </svg>
              <div v-else class="w-5 h-5 border-2 border-blue-600 border-t-transparent rounded-full animate-spin"></div>
              {{ guardandoVenta ? 'Guardando...' : 'Guardar Venta' }}
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>