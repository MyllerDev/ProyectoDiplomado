<?php

namespace App\Http\Controllers;

use App\Models\Auditoria;
use Illuminate\Http\Request;

class AuditoriaController extends Controller
{
    public function index(Request $request)
    {
        $registros = Auditoria::orderBy('id', 'desc')->paginate(25);

        return response()->json([
            'data' => $registros,
            'total' => $registros->total()
        ]);
    }
}
