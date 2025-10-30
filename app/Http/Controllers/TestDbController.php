<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;

use Illuminate\Support\Facades\DB;

class TestDbController extends Controller
{
    public function testDb()
    {
        try {
            $connection = DB::connection()->getName();
            return response()->json(['connection' => $connection]);
        } catch (\Exception $e) {
            return response()->json(['error' => $e->getMessage()], 500);
        }
    }
}
