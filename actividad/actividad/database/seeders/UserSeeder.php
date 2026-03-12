<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\User;
use Illuminate\Support\Facades\Hash;

class UserSeeder extends Seeder
{
    public function run(): void
    {
        User::create([
            'usuario' => 'Luis Guerra',
            'password' => Hash::make('123456')
        ]);

        User::create([
            'usuario' => '123456789',
            'password' => Hash::make('123456')
        ]);

        user::create([
            'usuario' => 'luis@gmail.com',
            'password' => Hash::make('123456')
        ]);
    }
}