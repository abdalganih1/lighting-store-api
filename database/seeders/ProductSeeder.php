<?php

namespace Database\Seeders;

use App\Models\Product;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class ProductSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        Product::insert([
            [
                'category_id' => 2, // Pendant Lights
                'name' => 'modern chandelier',
                'price' => 12.00,
                'image' => '/data/user/0/com.example.untitled/cache/edcc6ccd-ddb1-4a9e-87e7-b784e5b88de3/1000440121.jpg',
                'created_at' => now(),
                'updated_at' => now(),
            ],
        ]);
    }
}
