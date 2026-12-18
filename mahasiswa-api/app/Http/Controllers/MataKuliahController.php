<?php

namespace App\Http\Controllers;

use App\Models\MataKuliah;
use Illuminate\Http\Request;

class MataKuliahController extends Controller
{
    public function index()
    {
        return MataKuliah::all();
    }

    public function store(Request $request)
    {
        $data = $request->validate([
            'kode' => 'required|string',
            'matakuliah' => 'required|string',
            'sks' => 'required|integer',
            'semester' => 'required|integer',
        ]);

        return response()->json(MataKuliah::create($data), 201);
    }

    public function show($id)
    {
        return MataKuliah::findOrFail($id);
    }

    public function update(Request $request, $id)
    {
        $mataKuliah = MataKuliah::findOrFail($id);
        $mataKuliah->update($request->all());

        return response()->json($mataKuliah, 200);
    }

    public function destroy($id)
    {
        MataKuliah::destroy($id);

        return response()->json(null, 204);
    }
}