<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class BookingProductSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        // Insert the booking-product relationship data
        $booking1 = \DB::table('bookings')->first();
        $booking2 = \DB::table('bookings')->orderBy('id', 'desc')->first();
        $product = \DB::table('products')->where('name', 'modern chandelier')->first();

        if ($booking1 && $booking2 && $product) {
            \DB::table('booking_products')->insert([
                [
                    'booking_id' => $booking1->id,
                    'product_id' => $product->id,
                    'quantity' => 1,
                    'created_at' => now(),
                    'updated_at' => now(),
                ],
                [
                    'booking_id' => $booking2->id,
                    'product_id' => $product->id,
                    'quantity' => 1,
                    'created_at' => now(),
                    'updated_at' => now(),
                ],
            ]);
        }
    }
}
