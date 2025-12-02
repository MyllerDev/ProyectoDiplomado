import { createRouter, createWebHistory } from "vue-router";

// VISTAS
import Login from "../viewsmkdir/Login.vue";
import Dashboard from "../viewsmkdir/Dashboard.vue";
import Productos from "../viewsmkdir/Productos.vue";
import Clientes from "../viewsmkdir/Clientes.vue";
import Proveedores from "../viewsmkdir/Proveedores.vue";
import Pedidos from "../viewsmkdir/Pedidos.vue";
import Ventas from "../viewsmkdir/Ventas.vue";
import CrearVentas from "../viewsmkdir/CrearVentas.vue";  


// LAYOUT
import AdminLayout from "../components/layout/AdminLayout.vue";

// Middleware simple para proteger rutas
function authGuard(to, from, next) {
  const token = localStorage.getItem("token");
  if (!token && to.meta.requiresAuth) {
    next("/login");
  } else {
    next();
  }
}

const routes = [
  { path: "/", redirect: "/login" },

  // LOGIN
  { path: "/login", name: "Login", component: Login },

  // RUTAS QUE USAN EL LAYOUT
  {
    path: "/",
    component: AdminLayout,
    meta: { requiresAuth: true },
    children: [
      { path: "dashboard", name: "Dashboard", component: Dashboard },
      { path: "productos", name: "Productos", component: Productos },
      { path: "clientes", name: "Clientes", component: Clientes },
      { path: "proveedores", name: "Proveedores", component: Proveedores },
      { path: "pedidos", name: "Pedidos", component: Pedidos },
      { path: "ventas", name: "Ventas", component: Ventas },
      { path: "crear-ventas", name: "CrearVentas", component: CrearVentas },
    ],
  },
];

const router = createRouter({
  history: createWebHistory(),
  routes,
});

// Protección global
router.beforeEach(authGuard);

export default router;
