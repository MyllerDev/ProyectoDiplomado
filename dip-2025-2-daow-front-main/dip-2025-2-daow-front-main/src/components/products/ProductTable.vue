<template>
  <div
    class="rounded-3xl border border-white/10 bg-[#0f172a]/70 
           backdrop-blur-xl shadow-[0_0_30px_rgba(80,0,255,0.25)] 
           animate-fadeIn p-4 w-full"
  >

    <!-- CONTENEDOR SCROLLEABLE -->
    <div class="max-h-[500px] overflow-y-auto custom-scroll">

      <table class="w-full">
        
        <!-- ENCABEZADO -->
        <thead
          class="bg-white/5 text-xs uppercase tracking-wider text-gray-400 
                 sticky top-0 backdrop-blur-xl z-10"
        >
          <tr>
            <th class="th">ID</th>
            <th class="th">Producto</th>
            <th class="th">Precio</th>
            <th class="th">Stock</th>
            <th class="th text-center">Acciones</th>
          </tr>
        </thead>

        <!-- CUERPO -->
        <tbody>
          <tr
            v-for="p in productos"
            :key="p.id"
            class="border-b border-white/10 hover:bg-white/5 transition-all duration-300"
          >
            <!-- ID -->
            <td class="td text-indigo-300 font-bold">
              #{{ p.id }}
            </td>

            <!-- PRODUCTO E IMÁGENES -->
            <td class="td">
              <div class="flex items-center gap-4">

                <div class="relative group">

                  <img
                    v-if="p.imagenes && p.imagenes.length"
                    :src="imgUrl(p.imagenes[0].ruta)"
                    class="w-14 h-14 object-cover rounded-xl border border-white/10 shadow-md"
                  />

                  <div
                    v-else
                    class="w-14 h-14 flex items-center justify-center bg-white/10 text-gray-400 rounded-xl"
                  >
                    N/A
                  </div>

                  <!-- Galería hover -->
                  <div
                    v-if="p.imagenes && p.imagenes.length > 1"
                    class="absolute hidden group-hover:flex flex-col gap-2 left-full ml-3 top-0 
                           bg-[#0f172a]/95 backdrop-blur-xl p-3 rounded-xl border border-white/10 
                           shadow-xl z-50"
                  >
                    <img
                      v-for="img in p.imagenes.slice(1)"
                      :key="img.id"
                      :src="imgUrl(img.ruta)"
                      class="w-16 h-16 object-cover rounded-lg border border-white/10"
                    />
                  </div>

                </div>

                <div>
                  <p class="font-semibold text-gray-100 tracking-wide">{{ p.nombre }}</p>
                  <p class="text-gray-400 text-sm">{{ p.categoria || "Sin categoría" }}</p>
                </div>

              </div>
            </td>

            <!-- PRECIO -->
            <td class="td font-semibold text-purple-300">
              $ {{ formatPrecio(p.precio) }}
            </td>

            <!-- STOCK -->
            <td class="td">
              <span :class="stockBadge(p.stock)">
                {{ safeStock(p.stock) }}
              </span>
            </td>

            <!-- ACCIONES -->
            <td class="td text-center">
              <div class="flex justify-center gap-3">
                <button @click="$emit('editar', p)" class="btn-edit">✏️</button>
                <button @click="$emit('eliminar', p.id)" class="btn-delete">🗑️</button>
              </div>
            </td>

          </tr>
        </tbody>

      </table>

    </div>
  </div>
</template>

<script>
export default {
  props: { productos: Array },

  methods: {
    imgUrl(path) {
      return `http://localhost:8000/storage/${path}`;
    },

    formatPrecio(precio) {
      const n = Number(precio);
      return isNaN(n) ? '0' : n.toLocaleString();
    },

    safeStock(stock) {
      const s = Number(stock);
      return isNaN(s) ? 0 : s;
    },

    stockBadge(stock) {
      const s = this.safeStock(stock);

      if (s === 0)
        return "px-3 py-1 rounded-full text-xs font-bold bg-red-600/30 text-red-300 border border-red-500/40";

      if (s < 10)
        return "px-3 py-1 rounded-full text-xs font-bold bg-yellow-600/30 text-yellow-300 border border-yellow-500/40";

      return "px-3 py-1 rounded-full text-xs font-bold bg-green-600/30 text-green-300 border border-green-500/40";
    }
  }
};
</script>

<style scoped>
.th { @apply p-4 text-left; }
.td { @apply p-4 align-middle; }

/* SCROLL PRO */
.custom-scroll::-webkit-scrollbar {
  width: 10px;
}
.custom-scroll::-webkit-scrollbar-thumb {
  background: rgba(120, 120, 255, 0.4);
  border-radius: 20px;
}
.custom-scroll::-webkit-scrollbar-track {
  background: transparent;
}

/* BOTONES */
.btn-edit {
  @apply bg-yellow-500/40 hover:bg-yellow-400/60 px-3 py-2 rounded-lg transition shadow;
}
.btn-delete {
  @apply bg-red-500/40 hover:bg-red-400/60 px-3 py-2 rounded-lg transition shadow;
}
</style>

