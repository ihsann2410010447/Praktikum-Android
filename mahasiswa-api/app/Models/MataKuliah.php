<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class MataKuliah extends Model
{
    // harus sama dengan nama tabel di file migration
    protected $table = 'mata_kuliahs';

    protected $fillable = [
        'kode',
        'matakuliah',
        'sks',
        'semester',
    ];
}