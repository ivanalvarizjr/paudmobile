<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    public function up(): void
    {
        // Fix status column type
        Schema::table('pendaftarans', function (Blueprint $table) {
            $table->string('status', 20)->default('pending')->change();
        });
        
        // Update existing data to ensure valid values
        DB::table('pendaftarans')->whereNotIn('status', ['pending', 'approved', 'rejected'])
            ->update(['status' => 'pending']);
    }

    public function down(): void
    {
        Schema::table('pendaftarans', function (Blueprint $table) {
            $table->string('status')->change();
        });
    }
};