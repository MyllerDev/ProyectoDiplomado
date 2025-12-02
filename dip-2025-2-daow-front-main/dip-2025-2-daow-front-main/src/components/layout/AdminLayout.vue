<template>
  <div class="flex h-screen w-full bg-[#0d1117] text-gray-100 overflow-hidden">

    <!-- SIDEBAR -->
    <aside
      :class="[
        'relative flex flex-col h-full transition-all duration-500 ease-in-out',
        'bg-[#0b0f1a]/90 backdrop-blur-2xl border-r border-white/10 shadow-2xl',
        collapsed ? 'w-20' : 'w-80'
      ]"
    >
      <!-- BORDE NEÓN -->
      <div class="absolute inset-y-0 right-0 w-[3px] bg-gradient-to-b from-purple-600 to-indigo-500 blur-lg"></div>

      <!-- LOGO -->
      <div class="flex items-center justify-between p-6 border-b border-white/10">
        <h1
          v-if="!collapsed"
          class="text-3xl font-extrabold bg-gradient-to-r
                 from-indigo-300 via-purple-400 to-blue-400 bg-clip-text text-transparent drop-shadow-2xl"
        >
          Panel<br>Administrativo
        </h1>

        <button
          @click="collapsed = !collapsed"
          class="p-2 rounded-lg bg-white/5 hover:bg-white/10"
        >
          <iconify-icon icon="mdi:menu" width="28" />
        </button>
      </div>

      <!-- MENÚ -->
      <nav class="flex-1 overflow-y-auto p-4 space-y-5">
        <template v-for="group in menuGroups" :key="group.section">

          <p
            v-if="!collapsed"
            class="text-xs uppercase text-gray-400 font-bold tracking-wide ml-2"
          >
            {{ group.section }}
          </p>

          <div v-for="item in group.items" :key="item.label">

            <!-- ITEM SIN SUBMENU -->
            <router-link
              v-if="!item.children"
              :to="item.path"
              class="flex items-center gap-4 px-4 py-2 rounded-xl transition-all"
              :class="isActive(item.path)
                ? 'bg-gradient-to-r from-indigo-600 to-purple-600 text-white shadow-lg'
                : 'bg-white/5 hover:bg-white/10 text-gray-300'"
            >
              <iconify-icon :icon="item.icon" width="24" />
              <span v-if="!collapsed">{{ item.label }}</span>
            </router-link>

            <!-- ITEM CON SUBMENU -->
            <div v-else>
              <button
                @click="item.open = !item.open"
                class="w-full flex items-center justify-between px-4 py-2 bg-white/5 hover:bg-white/10 rounded-xl transition"
              >
                <div class="flex items-center gap-4">
                  <iconify-icon :icon="item.icon" width="24" />
                  <span v-if="!collapsed">{{ item.label }}</span>
                </div>

                <iconify-icon
                  v-if="!collapsed"
                  :icon="item.open ? 'mdi:chevron-up' : 'mdi:chevron-down'"
                  width="20"
                />
              </button>

              <transition name="fade">
                <div
                  v-if="item.open && !collapsed"
                  class="ml-10 mt-2 space-y-2"
                >
                  <router-link
                    v-for="sub in item.children"
                    :key="sub.label"
                    :to="sub.path"
                    class="flex items-center gap-3 px-3 py-2 rounded-lg text-gray-300 hover:bg-white/10"
                    :class="isActive(sub.path) ? 'text-indigo-400 font-bold' : ''"
                  >
                    <iconify-icon :icon="sub.icon" width="18" />
                    {{ sub.label }}
                  </router-link>
                </div>
              </transition>
            </div>

          </div>
        </template>
      </nav>

      <!-- PERFIL -->
      <div class="p-5 border-t border-white/10 flex items-center gap-3">
        <div class="w-10 h-10 rounded-full bg-gradient-to-br from-indigo-600 to-purple-600 flex items-center justify-center font-bold shadow-xl">
          S
        </div>

        <div v-if="!collapsed">
          <p class="font-bold text-sm">Super Admin</p>
          <button @click="logout" class="text-red-400 text-xs hover:text-red-600">Cerrar sesión</button>
        </div>
      </div>

    </aside>

    <!-- CONTENIDO -->
    <div class="flex-1 min-w-0 flex flex-col">

      <!-- HEADER FIJO -->
      <header
        class="sticky top-0 z-20 backdrop-blur-xl bg-white/5 border-b border-white/10 
               px-10 py-6 flex justify-between items-center shadow-xl"
      >
        <h2 class="text-3xl font-extrabold tracking-tight bg-gradient-to-r from-indigo-300 to-purple-400 bg-clip-text text-transparent">
          {{ title }}
        </h2>
      </header>

      <!-- MAIN SCROLLEABLE -->
      <main class="flex-1 overflow-y-auto p-10">
        <router-view />
      </main>

    </div>

  </div>
</template>

<script>
import api from "../../apimkdir/api";

export default {
  props: { title: String },

  data() {
    return {
      collapsed: false,
      menuGroups: this.generateMenu()
    };
  },

  methods: {
    // FIX REACTIVO: AHORA LOS SUBMENÚS ABREN
    generateMenu() {
      return [
        {
          section: "Principal",
          items: [
            { label: "Dashboard", path: "/dashboard", icon: "mdi:view-dashboard-outline" }
          ]
        },
        {
          section: "Inventario",
          items: [
            {
              label: "Inventario General",
              icon: "mdi:warehouse",
              open: false,
              children: [
                { label: "Productos", path: "/productos", icon: "mdi:shopping-outline" },
                { label: "Categorías", path: "/categorias", icon: "mdi:label-multiple-outline" },
                { label: "Proveedores", path: "/proveedores", icon: "mdi:truck-delivery-outline" },
                { label: "Pedidos", path: "/pedidos", icon: "mdi:clipboard-list-outline" },
              ]
            }
          ]
        },
        {
          section: "Comercial",
          items: [
            {
              label: "Ventas y Clientes",
              icon: "mdi:cart-outline",
              open: false,
              children: [
                { label: "Clientes", path: "/clientes", icon: "mdi:account-multiple-outline" },
                { label: "Registrar Venta", path: "/crear-ventas", icon: "mdi:cash-register" },
                { label: "Historial de ventas", path: "/ventas", icon: "mdi:cash-register" },
                { label: "Facturación", path: "/facturacion", icon: "mdi:receipt-text-outline" },
                { label: "POS", path: "/pos", icon: "mdi:cart-check" },
              ]
            }
          ]
        },
        {
          section: "Administración",
          items: [
            {
              label: "Control de Accesos",
              icon: "mdi:shield-account",
              open: false,
              children: [
                { label: "Usuarios", path: "/usuarios", icon: "mdi:account-cog-outline" },
                { label: "Roles", path: "/roles", icon: "mdi:shield-key-outline" },
                { label: "Permisos", path: "/permisos", icon: "mdi:lock-check-outline" },
              ]
            }
          ]
        },
        {
          section: "Reportes",
          items: [
            {
              label: "Reportes Avanzados",
              icon: "mdi:chart-bar",
              open: false,
              children: [
                { label: "Finanzas", path: "/reportes/finanzas", icon: "mdi:chart-line" },
                { label: "Inventario", path: "/reportes/inventario", icon: "mdi:chart-box-outline" },
                { label: "Actividad", path: "/reportes/actividad", icon: "mdi:timeline-clock-outline" },
              ]
            }
          ]
        }
      ];
    },

    isActive(path) {
      return this.$route.path === path;
    },

    async logout() {
      try { await api.post("/auth/logout"); } catch {}
      localStorage.removeItem("token");
      this.$router.push("/login");
    }
  }
};
</script>

<style scoped>
.fade-enter-active,
.fade-leave-active {
  transition: opacity .2s ease;
}
.fade-enter-from,
.fade-leave-to {
  opacity: 0;
}
</style>
