<?php

namespace App\Http\Requests\Producto;

use Illuminate\Foundation\Http\FormRequest;

class UpdateProductoRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    public function rules(): array
    {
        $productoId = $this->route('producto'); // viene de route model binding (apiResource)

        return [
            'nombre'       => ['sometimes', 'required', 'string', 'max:200'],
            'descripcion'  => ['nullable', 'string'],
            'categoria'    => ['nullable', 'string', 'max:150'],
            'marca'        => ['nullable', 'string', 'max:150'],
            'modelo'       => ['nullable', 'string', 'max:150'],
            'codigo'       => ['nullable', 'string', 'max:80', 'unique:productos,codigo,' . $productoId],
            'precio'       => ['sometimes', 'required', 'numeric', 'min:0'],
            'stock'        => ['nullable', 'integer', 'min:0'],
            'stock_minimo' => ['nullable', 'integer', 'min:0'],
            'estado'       => ['nullable', 'in:activo,inactivo'],

            'imagenes'     => ['nullable', 'array', 'max:10'],
            'imagenes.*'   => ['file', 'mimes:jpg,jpeg,png,webp', 'max:4096'],
        ];
    }
}
