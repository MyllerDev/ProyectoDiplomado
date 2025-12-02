<script>
import api from "../apimkdir/api";
import ProductForm from "../components/products/ProductForm.vue";
import ProductTable from "../components/products/ProductTable.vue";

export default {
  components: { ProductForm, ProductTable },

  data() {
    return {
      productos: [],
      mostrarForm: false,
      productoEditar: null,
    };
  },

  created() {
    this.cargarProductos();
  },

  methods: {
    volver() {
      // REGRESA A DASHBOARD O A DONDE QUIERAS
      this.$router.push('/dashboard');
      // O si quieres volver simplemente al anterior:
      // this.$router.back();
    },

    async cargarProductos() {
      try {
        const res = await api.get("/productos");
        this.productos = res.data.data;
      } catch (err) {
        console.error("Error cargando productos:", err);
      }
    },

    abrirCrear() {
      this.productoEditar = null;
      this.mostrarForm = true;
    },

    abrirEditar(producto) {
      this.productoEditar = JSON.parse(JSON.stringify(producto));
      this.mostrarForm = true;
    },

    cerrarFormulario() {
      this.mostrarForm = false;
    },

    async guardarProducto(data, imagenes) {
      try {
        const payload = {
          nombre: data.nombre,
          categoria: data.categoria,
          precio: data.precio,
          stock: data.stock,
          descripcion: data.descripcion,
        };

        let res;

        if (data.id) {
          res = await api.put(`/productos/${data.id}`, payload);
        } else {
          res = await api.post(`/productos`, payload);
        }

        const productoId = res.data.id;

        if (imagenes && imagenes.length > 0) {
          for (const img of imagenes) {
            let formData = new FormData();
            formData.append("producto_id", productoId);
            formData.append("imagen", img);

            await api.post("/productos/imagen", formData, {
              headers: { "Content-Type": "multipart/form-data" },
            });
          }
        }

        this.cerrarFormulario();
        this.cargarProductos();

      } catch (err) {
        console.error("Error guardando producto:", err);
      }
    },

    async eliminarProducto(id) {
      if (!confirm("¿Seguro que deseas eliminar el producto?")) return;

      try {
        await api.delete(`/productos/${id}`);
        this.cargarProductos();
      } catch (err) {
        console.error("Error eliminando producto:", err);
      }
    }
  }
};
</script>

<template>
  <div class="w-full h-full text-gray-100">

    <!-- BOTÓN VOLVER (STICKY, 100% PERFECTO CON TU LAYOUT) -->
    <div
      class="sticky top-0 z-20 bg-[#0d1117]/80 backdrop-blur-xl p-3 mb-5 
             border border-white/10 rounded-xl flex items-center gap-3 shadow-lg"
    >
      <button
        @click="volver"
        class="px-4 py-2 rounded-xl bg-white/10 hover:bg-white/20 
               text-gray-200 flex items-center gap-2 transition border border-white/10"
      >
        ← Volver
      </button>

      <h1
        class="text-3xl font-extrabold tracking-tight bg-gradient-to-r
               from-indigo-300 to-purple-400 bg-clip-text text-transparent ml-2"
      >
        Gestión de Productos
      </h1>

      <button
        @click="abrirCrear"
        class="ml-auto px-6 py-3 rounded-xl bg-gradient-to-r from-indigo-600 to-purple-600 
               text-white font-bold shadow-lg hover:shadow-purple-600/40 
               transform hover:scale-105 transition-all duration-200"
      >
        + Nuevo Producto
      </button>
    </div>

    <!-- TABLA -->
    <div
      class="bg-[#111827]/40 backdrop-blur-xl border border-white/10 
             rounded-2xl p-8 shadow-xl animate-fadeIn"
    >
      <ProductTable
        :productos="productos"
        @editar="abrirEditar"
        @eliminar="eliminarProducto"
      />
    </div>

    <!-- FORMULARIO MODAL -->
    <transition name="fade">
      <ProductForm
        v-if="mostrarForm"
        :productoEditar="productoEditar"
        @cerrar="cerrarFormulario"
        @guardar="guardarProducto"
      />
    </transition>

  </div>
</template>



<style>
.fade-enter-active,
.fade-leave-active {
  transition: opacity 0.25s ease;
}
.fade-enter-from,
.fade-leave-to {
  opacity: 0;
}

/* ANIMACIÓN */
@keyframes fadeIn {
  from { opacity: 0; transform: translateY(8px); }
  to   { opacity: 1; transform: translateY(0); }
}

.animate-fadeIn {
  animation: fadeIn .35s ease-out;
}
</style>
