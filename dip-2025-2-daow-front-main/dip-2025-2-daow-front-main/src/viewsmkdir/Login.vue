<template>
  <div class="min-h-screen flex items-center justify-center bg-gray-100 dark:bg-gray-900">
    <!-- Background dinámico -->
    <div class="absolute inset-0 overflow-hidden">
      <div class="absolute top-[-15%] left-[-15%] w-80 h-80 bg-blue-400/30 rounded-full animate-pulse-slow"></div>
      <div class="absolute bottom-[-15%] right-[-15%] w-80 h-80 bg-purple-400/30 rounded-full animate-pulse-slow"></div>
    </div>

    <!-- Card de login -->
    <div class="relative z-10 w-full max-w-sm bg-white dark:bg-gray-800 rounded-2xl shadow-xl p-8 animate-fade-in">
      <div class="text-center mb-6">
        <h1 class="text-2xl font-bold text-gray-800 dark:text-gray-100">Bienvenido</h1>
        <p class="text-gray-500 dark:text-gray-300 mt-1 text-sm">Inicia sesión para continuar</p>
      </div>

      <!-- Formulario -->
      <form @submit.prevent="login" class="space-y-4 relative z-10">
        <!-- Email -->
        <div>
          <label for="email" class="block text-gray-700 dark:text-gray-200 text-sm font-medium mb-1">Correo</label>
          <div class="relative">
            <input
              v-model="email"
              type="email"
              id="email"
              placeholder="correo@ejemplo.com"
              :class="[
                'w-full rounded-lg border px-3 py-2 focus:outline-none focus:ring-2 transition-all duration-300 pl-10 text-sm',
                errors.email ? 'border-red-500 focus:ring-red-400' : 'border-gray-300 focus:ring-blue-400'
              ]"
            />
            <!-- Icono -->
            <svg class="w-4 h-4 absolute left-3 top-2.5 text-gray-400" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" d="M16 12H8m8 0H8m4 0V8m0 4v4"></path>
            </svg>
          </div>
          <p v-if="errors.email" class="text-red-500 text-xs mt-1">{{ errors.email }}</p>
        </div>

        <!-- Password -->
        <div>
          <label for="password" class="block text-gray-700 dark:text-gray-200 text-sm font-medium mb-1">Contraseña</label>
          <div class="relative">
            <input
              v-model="password"
              :type="showPassword ? 'text' : 'password'"
              id="password"
              placeholder="********"
              :class="[
                'w-full rounded-lg border px-3 py-2 focus:outline-none focus:ring-2 transition-all duration-300 pl-10 text-sm',
                errors.password ? 'border-red-500 focus:ring-red-400' : 'border-gray-300 focus:ring-blue-400'
              ]"
            />
            <svg class="w-4 h-4 absolute left-3 top-2.5 text-gray-400" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" d="M15 12H9m6 0H9m3 0V9m0 3v3"></path>
            </svg>
            <button type="button" @click="togglePassword" class="absolute right-3 top-2.5 text-gray-400 hover:text-gray-600 text-xs">
              {{ showPassword ? 'Ocultar' : 'Mostrar' }}
            </button>
          </div>
          <p v-if="errors.password" class="text-red-500 text-xs mt-1">{{ errors.password }}</p>
        </div>

        <!-- Submit -->
        <button
          type="submit"
          class="w-full bg-gradient-to-r from-blue-600 to-indigo-600 text-white py-2 rounded-lg font-medium hover:from-blue-700 hover:to-indigo-700 disabled:opacity-50 flex justify-center items-center text-sm transition-all duration-300"
          :disabled="loading"
        >
          <span v-if="loading" class="mr-2 animate-spin border-2 border-white border-t-transparent rounded-full w-4 h-4"></span>
          {{ loading ? 'Cargando...' : 'Iniciar Sesión' }}
        </button>
      </form>

      <!-- Error global -->
      <p v-if="error" class="mt-3 text-red-600 text-center text-sm font-medium">{{ error }}</p>

      <!-- Links -->
      <div class="mt-4 text-center text-sm">
        <router-link to="/forgot-password" class="text-blue-700 hover:underline dark:text-blue-400">¿Olvidaste tu contraseña?</router-link>
      </div>
    </div>
  </div>
</template>

<script>
import api from "../apimkdir/api";


export default {
  data() {
    return {
      email: "",
      password: "",
      showPassword: false,
      error: null,
      errors: {},
      loading: false,
    };
  },
  methods: {
    togglePassword() {
      this.showPassword = !this.showPassword;
    },
    validate() {
      this.errors = {};
      let valid = true;

      if (!this.email) {
        this.errors.email = "El correo es obligatorio";
        valid = false;
      } else if (!/\S+@\S+\.\S+/.test(this.email)) {
        this.errors.email = "Formato de correo inválido";
        valid = false;
      }

      if (!this.password) {
        this.errors.password = "La contraseña es obligatoria";
        valid = false;
      } else if (this.password.length < 6) {
        this.errors.password = "Debe tener al menos 6 caracteres";
        valid = false;
      }

      return valid;
    },
    async login() {
      if (!this.validate()) return;

      this.error = null;
      this.loading = true;

      try {
        const res = await api.post("/auth/login", {
          email: this.email,
          password: this.password,
        });

        const token = res.data.token;
        localStorage.setItem("token", token);


        this.$router.push("/dashboard");
      } catch (err) {
        if (err.response && err.response.status === 401) {
          this.error = "Correo o contraseña incorrectos";
        } else {
          this.error = "Error al iniciar sesión, intente más tarde";
        }
      } finally {
        this.loading = false;
      }
    },
  },
};
</script>

<style scoped>
@keyframes fade-in {
  from { opacity: 0; transform: translateY(5px); }
  to { opacity: 1; transform: translateY(0); }
}
.animate-fade-in { animation: fade-in 0.4s ease forwards; }

@keyframes pulse-slow {
  0%,100% { transform: scale(1); opacity: 0.25; }
  50% { transform: scale(1.03); opacity: 0.45; }
}
.animate-pulse-slow { animation: pulse-slow 6s infinite ease-in-out; }
</style>

