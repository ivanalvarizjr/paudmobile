<?php

namespace App\Http\Controllers;

use App\Models\Pendaftaran;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\Log;

class PendaftaranController extends Controller
{
    // Submit pendaftaran siswa
    public function store(Request $request)
    {
        try {
            Log::info('Pendaftaran attempt', $request->all());

            $validator = Validator::make($request->all(), [
                'nama_lengkap' => 'required|string|max:255',
                'email_ortu' => 'required|string|email|max:255|unique:pendaftarans,email_ortu',
                'no_hp_ortu' => 'required|string|max:15',
                'password' => 'required|string|min:6',
            ]);

            if ($validator->fails()) {
                return response()->json([
                    'success' => false,
                    'message' => 'Validasi gagal',
                    'errors' => $validator->errors()
                ], 422);
            }

            $pendaftaran = Pendaftaran::create([
                'nama_lengkap' => $request->nama_lengkap,
                'email_ortu' => $request->email_ortu,
                'no_hp_ortu' => $request->no_hp_ortu,
                'password' => Hash::make($request->password),
                'status' => 'pending',
            ]);

            Log::info('Pendaftaran successful', ['pendaftaran_id' => $pendaftaran->id]);

            return response()->json([
                'success' => true,
                'message' => 'Pendaftaran berhasil dikirim',
                'data' => $pendaftaran
            ], 201);

        } catch (\Exception $e) {
            Log::error('Pendaftaran error: ' . $e->getMessage());
            
            return response()->json([
                'success' => false,
                'message' => 'Terjadi kesalahan: ' . $e->getMessage()
            ], 500);
        }
    }

    // Get all pendaftaran (protected route)
    public function index()
    {
        try {
            $pendaftarans = Pendaftaran::latest()->get();
            
            return response()->json([
                'success' => true,
                'data' => $pendaftarans
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Terjadi kesalahan: ' . $e->getMessage()
            ], 500);
        }
    }

    // Get single pendaftaran
    public function show($id)
    {
        try {
            $pendaftaran = Pendaftaran::findOrFail($id);
            
            return response()->json([
                'success' => true,
                'data' => $pendaftaran
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Data tidak ditemukan'
            ], 404);
        }
    }
}