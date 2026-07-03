<?php

namespace App\Http\Controllers;

use App\Models\User;
use App\Models\Pendaftaran;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\Log;

class AdminController extends Controller
{
    // Helper method untuk cek admin
    private function checkAdmin(Request $request)
    {
        $user = $request->user();
        
        Log::info('Check Admin in Controller:', [
            'user' => $user,
            'role' => $user ? $user->role : null
        ]);
        
        if (!$user || $user->role !== 'admin') {
            return response()->json([
                'success' => false,
                'message' => 'Akses ditolak. Hanya admin yang dapat mengakses.',
                'debug' => [
                    'user_exists' => $user !== null,
                    'user_role' => $user ? $user->role : null,
                    'expected_role' => 'admin'
                ]
            ], 403);
        }
        
        return null;
    }

    // Get all users (admin only)
    public function getAllUsers(Request $request)
    {
        // Cek admin
        $adminCheck = $this->checkAdmin($request);
        if ($adminCheck) return $adminCheck;
        
        try {
            $users = User::orderBy('created_at', 'desc')->get();
            
            return response()->json([
                'success' => true,
                'data' => $users
            ], 200);
        } catch (\Exception $e) {
            Log::error('Get All Users Error: ' . $e->getMessage());
            return response()->json([
                'success' => false,
                'message' => 'Gagal mengambil data: ' . $e->getMessage()
            ], 500);
        }
    }

    // Add new user (admin only)
    public function addUser(Request $request)
    {
        // Cek admin
        $adminCheck = $this->checkAdmin($request);
        if ($adminCheck) return $adminCheck;
        
        try {
            Log::info('Add User Request:', $request->all());

            $validator = Validator::make($request->all(), [
                'name' => 'required|string|max:255',
                'email' => 'required|string|email|max:255|unique:users',
                'password' => 'required|string|min:6',
                'phone' => 'nullable|string|max:15',
                'role' => 'required|in:admin,user',
            ]);

            if ($validator->fails()) {
                Log::error('Validation Failed:', $validator->errors()->toArray());
                return response()->json([
                    'success' => false,
                    'message' => 'Validasi gagal',
                    'errors' => $validator->errors()
                ], 422);
            }

            $user = User::create([
                'name' => $request->name,
                'email' => $request->email,
                'password' => Hash::make($request->password),
                'phone' => $request->phone,
                'role' => $request->role,
            ]);

            Log::info('User Created Successfully:', ['user_id' => $user->id]);

            return response()->json([
                'success' => true,
                'message' => 'User berhasil ditambahkan',
                'data' => $user
            ], 201);

        } catch (\Exception $e) {
            Log::error('Add User Error: ' . $e->getMessage());
            return response()->json([
                'success' => false,
                'message' => 'Gagal menambahkan user: ' . $e->getMessage()
            ], 500);
        }
    }

    // Update user (admin only)
    public function updateUser(Request $request, $id)
    {
        // Cek admin
        $adminCheck = $this->checkAdmin($request);
        if ($adminCheck) return $adminCheck;
        
        try {
            $user = User::findOrFail($id);

            Log::info('Update User Request:', [
                'user_id' => $id,
                'data' => $request->all()
            ]);

            $validator = Validator::make($request->all(), [
                'name' => 'sometimes|required|string|max:255',
                'email' => 'sometimes|required|string|email|max:255|unique:users,email,' . $id,
                'password' => 'sometimes|nullable|string|min:6',
                'phone' => 'nullable|string|max:15',
                'role' => 'sometimes|required|in:admin,user',
            ]);

            if ($validator->fails()) {
                return response()->json([
                    'success' => false,
                    'message' => 'Validasi gagal',
                    'errors' => $validator->errors()
                ], 422);
            }

            // Update fields
            if ($request->has('name')) {
                $user->name = $request->name;
            }
            if ($request->has('email')) {
                $user->email = $request->email;
            }
            if ($request->has('password') && !empty($request->password)) {
                $user->password = Hash::make($request->password);
            }
            if ($request->has('phone')) {
                $user->phone = $request->phone;
            }
            if ($request->has('role')) {
                $user->role = $request->role;
            }

            $user->save();

            Log::info('User Updated Successfully:', ['user_id' => $user->id]);

            return response()->json([
                'success' => true,
                'message' => 'User berhasil diupdate',
                'data' => $user
            ], 200);

        } catch (\Exception $e) {
            Log::error('Update User Error: ' . $e->getMessage());
            return response()->json([
                'success' => false,
                'message' => 'Gagal update user: ' . $e->getMessage()
            ], 500);
        }
    }

    // Delete user (admin only)
    public function deleteUser(Request $request, $id)
    {
        // Cek admin
        $adminCheck = $this->checkAdmin($request);
        if ($adminCheck) return $adminCheck;
        
        try {
            $user = User::findOrFail($id);
            
            Log::info('Delete User Request:', [
                'user_id' => $id,
                'current_user_id' => $request->user()->id
            ]);

            // Tidak bisa hapus akun sendiri
            if ($user->id === $request->user()->id) {
                return response()->json([
                    'success' => false,
                    'message' => 'Tidak dapat menghapus akun sendiri'
                ], 400);
            }

            $user->delete();

            Log::info('User Deleted Successfully:', ['user_id' => $id]);

            return response()->json([
                'success' => true,
                'message' => 'User berhasil dihapus'
            ], 200);
        } catch (\Exception $e) {
            Log::error('Delete User Error: ' . $e->getMessage());
            return response()->json([
                'success' => false,
                'message' => 'Gagal menghapus user: ' . $e->getMessage()
            ], 500);
        }
    }

    // Get single user (admin only)
    public function getUser(Request $request, $id)
    {
        // Cek admin
        $adminCheck = $this->checkAdmin($request);
        if ($adminCheck) return $adminCheck;
        
        try {
            $user = User::findOrFail($id);
            
            return response()->json([
                'success' => true,
                'data' => $user
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'User tidak ditemukan'
            ], 404);
        }
    }

    // Get all pendaftaran
    public function getAllPendaftaran(Request $request)
    {
        // Cek admin
        $adminCheck = $this->checkAdmin($request);
        if ($adminCheck) return $adminCheck;
        
        try {
            $pendaftarans = Pendaftaran::orderBy('created_at', 'desc')->get();
            
            return response()->json([
                'success' => true,
                'data' => $pendaftarans
            ], 200);
        } catch (\Exception $e) {
            Log::error('Get All Pendaftaran Error: ' . $e->getMessage());
            return response()->json([
                'success' => false,
                'message' => 'Gagal mengambil data: ' . $e->getMessage()
            ], 500);
        }
    }

    // Update status pendaftaran
    public function updateStatusPendaftaran(Request $request, $id)
    {
        // Cek admin
        $adminCheck = $this->checkAdmin($request);
        if ($adminCheck) return $adminCheck;
        
        try {
            Log::info('Update Status Request:', [
                'id' => $id,
                'request_data' => $request->all()
            ]);

            $validator = Validator::make($request->all(), [
                'status' => 'required|string|in:pending,approved,rejected',
            ]);

            if ($validator->fails()) {
                Log::error('Validation Failed:', $validator->errors()->toArray());
                return response()->json([
                    'success' => false,
                    'message' => 'Validasi gagal',
                    'errors' => $validator->errors()
                ], 422);
            }

            $pendaftaran = Pendaftaran::findOrFail($id);
            
            // Pastikan status adalah string yang valid
            $newStatus = trim($request->input('status'));
            
            Log::info('Updating status:', [
                'old_status' => $pendaftaran->status,
                'new_status' => $newStatus,
                'new_status_type' => gettype($newStatus)
            ]);
            
            $pendaftaran->status = $newStatus;
            $pendaftaran->save();

            Log::info('Pendaftaran Status Updated Successfully:', [
                'id' => $id,
                'status' => $pendaftaran->status
            ]);

            return response()->json([
                'success' => true,
                'message' => 'Status berhasil diupdate',
                'data' => $pendaftaran
            ], 200);
        } catch (\Exception $e) {
            Log::error('Update Status Error: ' . $e->getMessage(), [
                'id' => $id,
                'request' => $request->all(),
                'trace' => $e->getTraceAsString()
            ]);
            return response()->json([
                'success' => false,
                'message' => 'Gagal update status: ' . $e->getMessage()
            ], 500);
        }
    }

    // Delete pendaftaran
    public function deletePendaftaran(Request $request, $id)
    {
        // Cek admin
        $adminCheck = $this->checkAdmin($request);
        if ($adminCheck) return $adminCheck;
        
        try {
            $pendaftaran = Pendaftaran::findOrFail($id);
            $pendaftaran->delete();

            Log::info('Pendaftaran Deleted:', ['id' => $id]);

            return response()->json([
                'success' => true,
                'message' => 'Pendaftaran berhasil dihapus'
            ], 200);
        } catch (\Exception $e) {
            Log::error('Delete Pendaftaran Error: ' . $e->getMessage());
            return response()->json([
                'success' => false,
                'message' => 'Gagal menghapus pendaftaran: ' . $e->getMessage()
            ], 500);
        }
    }
}