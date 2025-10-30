<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class ProductColorSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        // Insert the product-color relationship data
        $product = \DB::table('products')->where('name', 'modern chandelier')->first();

        if ($product) {
            \DB::table('product_colors')->insert([
                [
                    'product_id' => $product->id,
                    'color_id' => 2,    // Blue
                    'created_at' => now(),
                    'updated_at' => now(),
                ],
            ]);
        }
    }
}
