<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;
use Illuminate\Support\Facades\Log;

class AdminMiddleware
{
    public function handle(Request $request, Closure $next): Response
    {
        $user = $request->user();
        
        // Debug log - hapus setelah berhasil
        Log::info('AdminMiddleware Check:', [
            'user_exists' => $user !== null,
            'user_id' => $user ? $user->id : null,
            'user_email' => $user ? $user->email : null,
            'user_role' => $user ? $user->role : null,
            //'is_admin' => $user && $user->role === 'admin'
        ]);

        // Cek apakah user login dan role = admin
        if ($user && $user->role === 'admin') {
            return $next($request);
        }

        // Log ketika akses ditolak
        Log::warning('Admin access denied:', [
            'user_id' => $user ? $user->id : null,
            'role' => $user ? $user->role : 'not_logged_in'
        ]);

        return response()->json([
            'success' => false,
            'message' => 'Akses ditolak. Hanya admin yang dapat mengakses.'
        ], 403);
    }
}