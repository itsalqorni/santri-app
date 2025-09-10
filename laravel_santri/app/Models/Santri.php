<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Santri extends Model
{
    use HasFactory;

    protected $table = 'santri'; // kasih tau Laravel pakai tabel 'santri'
    protected $fillable = ['nama', 'jurusan'];
}
