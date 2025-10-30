<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Product;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class SearchController extends Controller
{
    /**
     * Search for products based on various criteria.
     */
    public function searchProducts(Request $request)
    {
        $query = Product::with(['category', 'colors']);
        
        // Search by name
        if ($request->has('q') && !empty($request->q)) {
            $searchTerm = $request->q;
            $query->where('name', 'LIKE', "%{$searchTerm}%");
        }
        
        // Filter by category
        if ($request->has('category_id') && !empty($request->category_id)) {
            $query->where('category_id', $request->category_id);
        }
        
        // Filter by color
        if ($request->has('color_id') && !empty($request->color_id)) {
            $query->whereHas('colors', function ($q) use ($request) {
                $q->where('colors.id', $request->color_id);
            });
        }
        
        // Filter by price range
        if ($request->has('min_price') && $request->min_price !== null) {
            $query->where('price', '>=', $request->min_price);
        }
        
        if ($request->has('max_price') && $request->max_price !== null) {
            $query->where('price', '<=', $request->max_price);
        }
        
        $products = $query->get();
        
        // Format the response to match your original API
        $formattedProducts = $products->map(function ($product) {
            return [
                'id' => $product->id,
                'name' => $product->name,
                'price' => $product->price,
                'image' => $product->image,
                'colors' => $product->colors->pluck('name')->join(', ')
            ];
        });

        if ($formattedProducts->isNotEmpty()) {
            return response()->json([
                'success' => true,
                'products' => $formattedProducts
            ], 200);
        } else {
            return response()->json([
                'success' => false,
                'message' => 'No products found'
            ], 404);
        }
    }
}
