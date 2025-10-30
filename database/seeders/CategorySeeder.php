<?php

namespace Database\Seeders;

use App\Models\Category;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class CategorySeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        Category::insert([
            ['name' => 'Chandeliers'],
            ['name' => 'Pendant Lights'],
            ['name' => 'Smart Lighting'],
            ['name' => 'Wall Lights'],
            ['name' => 'lamp'],
        ]);
    }
}
