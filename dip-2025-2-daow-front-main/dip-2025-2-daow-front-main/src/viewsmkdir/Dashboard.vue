<template>
  <div class="p-8 space-y-12">

    <h1 class="text-4xl font-extrabold bg-gradient-to-r from-indigo-600 to-purple-600 
               bg-clip-text text-transparent mb-10">
      Panel Principal
    </h1>

    <!-- KPIS -->
    <div class="grid grid-cols-1 md:grid-cols-4 gap-6">

      <div class="kpi-card">
        <p class="kpi-title">Ventas del Mes</p>
        <h2 class="kpi-number text-indigo-300">{{ formatear(resumen.ventasMes) }}</h2>
      </div>

      <div class="kpi-card">
        <p class="kpi-title">Producto Más Vendido</p>
        <h2 class="kpi-number text-orange-300 text-xl">{{ resumen.productoTop }}</h2>
      </div>

      <div class="kpi-card">
        <p class="kpi-title">Pedidos Registrados</p>
        <h2 class="kpi-number text-blue-300">{{ resumen.totalPedidos }}</h2>
      </div>

      <div class="kpi-card">
        <p class="kpi-title">Clientes Registrados</p>
        <h2 class="kpi-number text-green-300">{{ resumen.totalClientes }}</h2>
      </div>

    </div>

    <!-- GRAFICO SIMPLE -->
    <div class="graph-card">
      <h3 class="graph-title">Ventas por Mes</h3>

      <ul>
        <li 
          v-for="v in graficoVentas" 
          :key="v.mes" 
          class="border-b py-2"
        >
          <strong>{{ v.mes }}:</strong> {{ v.total }}
        </li>
      </ul>
    </div>

  </div>
</template>

<script>
import api from "../apimkdir/api";

export default {
  data() {
    return {
      resumen: {
        ventasMes: 0,
        productoTop: "Sin datos",
        totalPedidos: 0,
        totalClientes: 0,
      },

      graficoVentas: [],
    };
  },

  async mounted() {
    await this.cargarDashboard();
  },

  methods: {
    formatear(valor) {
      return new Intl.NumberFormat("es-CO", {
        style: "currency",
        currency: "COP"
      }).format(valor ?? 0);
    },

    async cargarDashboard() {
      try {

        /* =============================
         * VENTAS (TU BACKEND REAL)
         * ============================= */
        const ventasMesRes = await api.get("/reportes/ventas-mes");

        // como tu backend devuelve ARRAY:
        // [{"anio":2025,"mes":11,"total_ventas":"233.00"}]
        const ventas = ventasMesRes.data;

        this.resumen.ventasMes = ventas.length ? Number(ventas[0].total_ventas) : 0;

        // gráfico tipo lista
        this.graficoVentas = ventas.map(v => ({
          mes: `${v.anio}-${v.mes}`,
          total: v.total_ventas
        }));

        /* =============================
         * PRODUCTO TOP
         * ============================= */
        const topRes = await api.get("/reportes/productos-top");
        this.resumen.productoTop = topRes.data[0]?.nombre ?? "Sin datos";

        /* =============================
         * PEDIDOS
         * backend devuelve ARRAY directo
         * ============================= */
        const pedidosRes = await api.get("/pedidos");
        this.resumen.totalPedidos = pedidosRes.data.length;

        /* =============================
         * CLIENTES
         * backend devuelve {data: [...]}
         * ============================= */
        const clientesRes = await api.get("/clientes");

        this.resumen.totalClientes = 
          Array.isArray(clientesRes.data.data)
            ? clientesRes.data.data.length
            : 0;

      } catch (error) {
        console.log("ERROR DASHBOARD:", error);
      }
    }
  }
};
</script>

<style scoped>
.kpi-card {
  @apply bg-white/5 border border-white/10 rounded-2xl p-6 shadow-lg backdrop-blur-lg;
}
.kpi-title { @apply text-gray-400 text-sm; }
.kpi-number { @apply text-3xl font-bold; }
.graph-card {
  @apply bg-white/5 border border-white/10 rounded-2xl p-8 shadow-xl backdrop-blur-lg;
}
.graph-title {
  @apply text-2xl font-bold text-gray-200 mb-4;
}
</style>


