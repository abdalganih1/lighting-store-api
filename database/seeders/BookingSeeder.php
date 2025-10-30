<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class BookingSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        // Insert the booking data
        $user1 = \DB::table('users')->where('email', 'testusder@example.com')->first();
        $user2 = \DB::table('users')->where('email', 'testusdaser@example.com')->first();

        if ($user1 && $user2) {
            \DB::table('bookings')->insert([
                [
                    'user_id' => $user1->id,
                    'booking_date' => '2025-02-18 05:46:19',
                    'status' => 'pending',
                    'created_at' => now(),
                    'updated_at' => now(),
                ],
                [
                    'user_id' => $user2->id,
                    'booking_date' => '2025-02-18 05:46:19',
                    'status' => 'success',
                    'created_at' => now(),
                    'updated_at' => now(),
                ],
            ]);
        }
    }
}
