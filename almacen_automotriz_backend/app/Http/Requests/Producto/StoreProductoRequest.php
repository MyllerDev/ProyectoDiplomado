<?php

namespace App\Http\Requests\Producto;

use Illuminate\Foundation\Http\FormRequest;

class StoreProductoRequest extends FormRequest
{
    public function authorize(): bool
    {
        // Ya viene protegido por middleware de permisos
        return true;
    }

    public function rules(): array
    {
        return [
            'nombre'       => ['required', 'string', 'max:200'],
            'descripcion'  => ['nullable', 'string'],
            'categoria'    => ['nullable', 'string', 'max:150'],
            'marca'        => ['nullable', 'string', 'max:150'],
            'modelo'       => ['nullable', 'string', 'max:150'],
            'codigo'       => ['nullable', 'string', 'max:80', 'unique:productos,codigo'],
            'precio'       => ['required', 'numeric', 'min:0'],
            'stock'        => ['nullable', 'integer', 'min:0'],
            'stock_minimo' => ['nullable', 'integer', 'min:0'],
            'estado'       => ['nullable', 'in:activo,inactivo'],

            // imágenes opcionales
            'imagenes'     => ['nullable', 'array', 'max:10'],
            'imagenes.*'   => ['file', 'mimes:jpg,jpeg,png,webp', 'max:4096'],
        ];
    }
}
