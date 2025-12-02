<script>
import api from "../apimkdir/api";
import ClientForm from "../components/clients/ClientForm.vue";
import ClientTable from "../components/clients/ClientTable.vue";

export default {
  components: { ClientForm, ClientTable },

  data() {
    return {
      clientes: [],
      mostrarForm: false,
      clienteEditar: null,
    };
  },

  created() {
    this.cargarClientes();
  },

  methods: {
    volver() {
      this.$router.push('/dashboard');
    },

    async cargarClientes() {
      try {
        const res = await api.get("/clientes");
        this.clientes = res.data.data;
      } catch (err) {
        console.error("Error cargando clientes:", err);
      }
    },

    abrirCrear() {
      this.clienteEditar = null;
      this.mostrarForm = true;
    },

    abrirEditar(cliente) {
      this.clienteEditar = JSON.parse(JSON.stringify(cliente));
      this.mostrarForm = true;
    },

    cerrarFormulario() {
      this.mostrarForm = false;
    },

    async guardarCliente(data) {
      try {
        let res;

        if (data.id) {
          res = await api.put(`/clientes/${data.id}`, data);
        } else {
          res = await api.post(`/clientes`, data);
        }

        this.cerrarFormulario();
        this.cargarClientes();

      } catch (err) {
        console.error("Error guardando cliente:", err);
      }
    },

    async eliminarCliente(id) {
      if (!confirm("¿Seguro que deseas eliminar este cliente?")) return;

      try {
        await api.delete(`/clientes/${id}`);
        this.cargarClientes();
      } catch (err) {
        console.error("Error eliminando cliente:", err);
      }
    }
  }
};
</script>

<template>
  <div class="w-full h-full text-gray-100">

    <!-- HEADER -->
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
        Gestión de Clientes
      </h1>

      <button
        @click="abrirCrear"
        class="ml-auto px-6 py-3 rounded-xl bg-gradient-to-r from-indigo-600 to-purple-600 
               text-white font-bold shadow-lg hover:shadow-purple-600/40 
               transform hover:scale-105 transition-all duration-200"
      >
        + Nuevo Cliente
      </button>
    </div>

    <!-- TABLA -->
    <div
      class="bg-[#111827]/40 backdrop-blur-xl border border-white/10 
             rounded-2xl p-8 shadow-xl animate-fadeIn"
    >
      <ClientTable
        :clientes="clientes"
        @editar="abrirEditar"
        @eliminar="eliminarCliente"
      />
    </div>

    <!-- FORMULARIO MODAL -->
    <transition name="fade">
      <ClientForm
        v-if="mostrarForm"
        :clienteEditar="clienteEditar"
        @cerrar="cerrarFormulario"
        @guardar="guardarCliente"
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

@keyframes fadeIn {
  from { opacity: 0; transform: translateY(8px); }
  to   { opacity: 1; transform: translateY(0); }
}

.animate-fadeIn {
  animation: fadeIn .35s ease-out;
}
</style>
