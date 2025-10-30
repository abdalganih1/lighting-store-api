<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class UserSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        User::insert([
            [
                'name' => 'name',
                'email' => 'testusder@example.com',
                'password' => Hash::make('password'), // Using a default password
                'created_at' => now(),
                'updated_at' => now(),
            ],
            [
                'name' => 'abir',
                'email' => 'testusdaser@example.com',
                'password' => Hash::make('password'), // Using a default password
                'created_at' => now(),
                'updated_at' => now(),
            ],
        ]);
    }
}
