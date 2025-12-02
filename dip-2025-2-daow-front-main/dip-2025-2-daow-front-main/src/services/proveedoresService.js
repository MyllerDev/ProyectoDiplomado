// src/services/proveedoresService.js
const API_URL = "http://localhost:8000/v1/proveedores";

// Obtén el token del localStorage y genera headers
function getHeaders() {
  const token = localStorage.getItem("token");
  if (!token) {
    console.warn("No se encontró token en localStorage. Las peticiones podrían fallar.");
  }
  return {
    "Content-Type": "application/json",
    Authorization: token ? `Bearer ${token}` : "",
  };
}

// GET lista de proveedores
export async function getProveedores() {
  try {
    const res = await fetch(API_URL, { headers: getHeaders() });
    if (!res.ok) throw new Error(`HTTP ${res.status} - Error al obtener proveedores`);
    const data = await res.json();
    return data.data || []; // retorna solo el array de proveedores
  } catch (err) {
    console.error("Error al obtener proveedores:", err);
    return [];
  }
}

// POST crear proveedor
export async function crearProveedor(payload) {
  try {
    const res = await fetch(API_URL, {
      method: "POST",
      headers: getHeaders(),
      body: JSON.stringify(payload),
    });
    if (!res.ok) throw new Error(`HTTP ${res.status} - Error al crear proveedor`);
    return await res.json();
  } catch (err) {
    console.error("Error creando proveedor:", err);
    throw err;
  }
}

// PUT actualizar proveedor
export async function actualizarProveedor(id, payload) {
  try {
    const res = await fetch(`${API_URL}/${id}`, {
      method: "PUT",
      headers: getHeaders(),
      body: JSON.stringify(payload),
    });
    if (!res.ok) throw new Error(`HTTP ${res.status} - Error al actualizar proveedor`);
    return await res.json();
  } catch (err) {
    console.error("Error actualizando proveedor:", err);
    throw err;
  }
}

// DELETE proveedor
export async function eliminarProveedor(id) {
  try {
    const res = await fetch(`${API_URL}/${id}`, {
      method: "DELETE",
      headers: getHeaders(),
    });
    if (!res.ok) throw new Error(`HTTP ${res.status} - Error al eliminar proveedor`);
    return await res.json();
  } catch (err) {
    console.error("Error eliminando proveedor:", err);
    throw err;
  }
}
