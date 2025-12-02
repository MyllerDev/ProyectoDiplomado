<template>
  <div class="fixed inset-0 bg-black/50 backdrop-blur-lg flex items-center justify-center p-6 z-50">

    <!-- CONTENEDOR SCROLLEABLE -->
    <div
      class="w-full max-w-3xl max-h-[90vh] overflow-y-auto custom-scroll
             bg-[#0f172a]/80 backdrop-blur-xl rounded-3xl border border-white/10
             shadow-[0_0_40px_rgba(120,0,255,0.25)] p-10 animate-fadeIn"
    >

      <!-- TÍTULO -->
      <h2
        class="text-4xl font-extrabold mb-8 bg-gradient-to-r
               from-indigo-400 via-purple-400 to-pink-400
               text-transparent bg-clip-text drop-shadow-lg"
      >
        {{ productoEditar ? "Editar Producto" : "Nuevo Producto" }}
      </h2>

      <!-- FORMULARIO -->
      <form @submit.prevent="submit" class="space-y-8">

        <!-- NOMBRE -->
        <div class="form-group">
          <label class="label">Nombre del producto</label>
          <input v-model="form.nombre" required class="input" />
        </div>

        <!-- CATEGORIA -->
        <div class="form-group">
          <label class="label">Categoría</label>
          <input v-model="form.categoria" class="input" />
        </div>

        <!-- PRECIO Y STOCK -->
        <div class="grid grid-cols-2 gap-6">
          <div class="form-group">
            <label class="label">Precio</label>
            <input type="number" v-model.number="form.precio" required class="input" />
          </div>

          <div class="form-group">
            <label class="label">Stock</label>
            <input type="number" v-model.number="form.stock" required class="input" />
          </div>
        </div>

        <!-- DESCRIPCIÓN -->
        <div class="form-group">
          <label class="label">Descripción</label>
          <textarea v-model="form.descripcion" class="input min-h-[140px]"></textarea>
        </div>

        <!-- SUBIR IMÁGENES NUEVAS -->
        <div class="form-group">
          <label class="label">Agregar nuevas imágenes</label>

          <input type="file" multiple @change="onImagesSelected" class="file-input mt-2" />

          <!-- PREVIEW -->
          <div class="flex flex-wrap gap-4 mt-4">
            <div
              v-for="(img, index) in previews"
              :key="'new-'+index"
              class="relative group shadow-xl rounded-xl overflow-hidden"
            >
              <img :src="img" class="w-24 h-24 object-cover rounded-xl border border-white/10" />

              <button
                @click="removeImage(index)"
                class="absolute top-1 right-1 bg-red-600 text-white w-6 h-6 rounded-full text-xs flex items-center justify-center opacity-0 group-hover:opacity-100 transition"
              >
                ✕
              </button>
            </div>
          </div>
        </div>

        <!-- IMÁGENES EXISTENTES -->
        <div v-if="imagenesExistentes.length > 0" class="mt-8">
          <h3 class="label mb-4">Imágenes existentes</h3>

          <div class="flex flex-wrap gap-4">
            <div
              v-for="img in imagenesExistentes"
              :key="img.id"
              class="relative group shadow-xl rounded-xl overflow-hidden"
            >

              <img :src="img.url" class="w-28 h-28 object-cover rounded-xl border border-white/10" />

              <button
                @click="eliminarImagen(img.id)"
                class="absolute top-1 right-1 bg-red-600 text-white w-6 h-6 rounded-full text-xs flex items-center justify-center opacity-0 group-hover:opacity-100 transition"
              >
                ✕
              </button>

              <button
                @click="marcarPrincipal(img.id)"
                :class="img.principal ? 'bg-green-600' : 'bg-gray-700'"
                class="absolute bottom-1 left-1 text-white text-xs px-2 py-1 rounded opacity-90"
              >
                {{ img.principal ? "Principal" : "Marcar" }}
              </button>

              <input
                type="file"
                class="absolute bottom-1 right-1 text-xs opacity-70 hover:opacity-100"
                @change="reemplazarImagen(img.id, $event.target.files[0])"
              />
            </div>
          </div>
        </div>

        <!-- BOTONES -->
        <div class="flex justify-end gap-4 pt-6">
          <button @click="$emit('cerrar')" type="button" class="cancel-btn">
            Cancelar
          </button>

          <button type="submit" class="save-btn">
            Guardar
          </button>
        </div>

      </form>
    </div>

  </div>
</template>

<script>
import api from "../../apimkdir/api";

export default {
  props: { productoEditar: Object },
  data() {
    return {
      form: {
        id: null,
        nombre: "",
        categoria: "",
        precio: 0,
        stock: 0,
        descripcion: ""
      },
      selectedImages: [],
      previews: [],
      imagenesExistentes: []
    };
  },

  created() {
    if (this.productoEditar) {
      this.form = { ...this.productoEditar };
      this.imagenesExistentes = this.productoEditar.imagenes ?? [];
    }
  },

  methods: {
    onImagesSelected(e) {
      const files = [...e.target.files];
      files.forEach(f => {
        this.selectedImages.push(f);
        this.previews.push(URL.createObjectURL(f));
      });
    },

    removeImage(i) {
      this.selectedImages.splice(i, 1);
      this.previews.splice(i, 1);
    },

    async eliminarImagen(id) {
      if (!confirm("¿Eliminar esta imagen?")) return;
      await api.delete(`/productos/imagen/${id}`);
      this.imagenesExistentes = this.imagenesExistentes.filter(i => i.id !== id);
    },

    async marcarPrincipal(id) {
      await api.post(`/productos/imagen/${id}/principal`);
      this.imagenesExistentes.forEach(img => (img.principal = img.id === id));
    },

    async reemplazarImagen(id, archivo) {
      const formData = new FormData();
      formData.append("imagen", archivo);
      const res = await api.post(`/productos/imagen/${id}/reemplazar`, formData);
      const nueva = res.data.imagen;
      this.imagenesExistentes = this.imagenesExistentes.map(i =>
        i.id === id ? { ...i, url: nueva.url } : i
      );
    },

    submit() {
      this.$emit("guardar", this.form, this.selectedImages);
    }
  }
};
</script>

<style scoped>
.label {
  @apply font-semibold text-gray-300 mb-1 block;
}
.input {
  @apply w-full px-4 py-3 rounded-xl bg-white/5 border border-white/10 text-gray-100
         focus:ring-2 focus:ring-purple-500 outline-none transition;
}
.file-input {
  @apply text-gray-200 bg-white/10 border border-white/20 p-2 rounded-xl cursor-pointer
         hover:bg-white/20 transition;
}
.cancel-btn {
  @apply px-6 py-3 rounded-xl border border-gray-500 text-gray-300 hover:bg-gray-700 transition;
}
.save-btn {
  @apply px-7 py-3 rounded-xl bg-gradient-to-r from-purple-600 to-indigo-600
         text-white font-bold hover:opacity-90 transition shadow-lg;
}
/* SCROLL PRO */
.custom-scroll::-webkit-scrollbar {
  width: 10px;
}
.custom-scroll::-webkit-scrollbar-thumb {
  background: rgba(150, 100, 255, 0.4);
  border-radius: 20px;
}
/* ANIMACIÓN */
@keyframes fadeIn {
  from { opacity: 0; transform: scale(.97); }
  to { opacity: 1; transform: scale(1); }
}
.animate-fadeIn {
  animation: fadeIn .25s ease-out;
}
</style>
