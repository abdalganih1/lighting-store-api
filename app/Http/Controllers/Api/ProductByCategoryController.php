<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Category;
use Illuminate\Http\Request;

class ProductByCategoryController extends Controller
{
    /**
     * Display products by category.
     */
    public function show($categoryId)
    {
        $category = Category::with('products.colors')->find($categoryId);

        if (!$category) {
            return response()->json([
                'success' => false,
                'message' => 'Category not found'
            ], 404);
        }

        if ($category->products->isEmpty()) {
            return response()->json([
                'success' => false,
                'message' => 'No products found in this category'
            ], 404);
        }

        // Format the response to match your original API
        $formattedProducts = $category->products->map(function ($product) {
            return [
                'id' => $product->id,
                'name' => $product->name,
                'price' => $product->price,
                'image' => $product->image,
                'colors' => $product->colors->pluck('name')->join(', ')
            ];
        });

        return response()->json([
            'success' => true,
            'products' => $formattedProducts
        ], 200);
    }
}
