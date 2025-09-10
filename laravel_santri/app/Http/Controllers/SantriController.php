<?php

namespace App\Http\Controllers;

use App\Models\Santri;
use Illuminate\Http\Request;

class SantriController extends Controller
{
    // READ - ambil semua data
    public function index()
    {
        return response()->json(Santri::all(), 200);
    }

    // CREATE - tambah data
    public function store(Request $request)
    {
        // Validasi input
        $request->validate([
            'nama' => 'required|string|max:100',
            'jurusan' => 'required|string|max:100',
        ]);

        // Buat data baru
        $santri = Santri::create([
            'nama' => $request->input('nama'),
            'jurusan' => $request->input('jurusan'),
        ]);

        return response()->json($santri, 201);
    }

    // UPDATE - ubah data
    public function update(Request $request, $id)
    {
        // Validasi input
        $request->validate([
            'nama' => 'required|string|max:100',
            'jurusan' => 'required|string|max:100',
        ]);

        $santri = Santri::findOrFail($id);
        $santri->update([
            'nama' => $request->input('nama'),
            'jurusan' => $request->input('jurusan'),
        ]);

        return response()->json($santri, 200);
    }

    // DELETE - hapus data
    public function destroy($id)
    {
        $santri = Santri::findOrFail($id);
        $santri->delete();

        return response()->json(['message' => 'Data berhasil dihapus'], 200);
    }
}
