<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class FixDatabaseController extends Controller
{
    public function fixDatabase()
    {
        $dbName = DB::getDatabaseName();
        try {
            DB::statement('DROP DATABASE `' . $dbName . '`');
            DB::statement('CREATE DATABASE `' . $dbName . '`');
            return 'Successfully dropped and recreated the database.';
        } catch (\Exception $e) {
            return 'Error: ' . $e->getMessage();
        }
    }
}
