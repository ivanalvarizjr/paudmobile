<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\DB;

class AdminSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        // Cegah duplicate admin
        $exists = DB::table('users')
            ->where('email', 'admin@example.com')
            ->exists();

        if (!$exists) {
            DB::table('users')->insert([
                'name'              => 'Administrator',
                'email'             => 'admin@example.com',
                'email_verified_at' => now(),
                'password'          => Hash::make('admin123'),
                'role'              => 'admin',
                'created_at'        => now(),
                'updated_at'        => now(),
            ]);
        }
    }
}
