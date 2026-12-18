<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('mahasiswa', function (Blueprint $table) {
            $table->id();
            $table->String('Npm')-> unique();
            $table->String('Nama');
            $table->String('tempat_lahir');
            $table->date('tanggal_lahir');
            $table->enum('Sex', ['L', 'P']);
            $table->String('alamat');
            $table->String('telp');
            $table->String('email')->unique();
            $table->String('photo')->nullable();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('mahasiswa');
    }
};
