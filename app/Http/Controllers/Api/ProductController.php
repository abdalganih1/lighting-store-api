<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Product;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Facades\Validator;

class ProductController extends Controller
{
    /**
     * Display a listing of the products with pagination.
     */
    public function index(Request $request)
    {
        $limit = $request->input('limit', 10);
        $offset = $request->input('offset', 0);

        $products = Product::with(['category', 'colors'])
            ->offset($offset)
            ->limit($limit)
            ->get();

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

    /**
     * Display the specified product.
     */
    public function show(string $id)
    {
        $product = Product::with(['category', 'colors'])->find($id);

        if (!$product) {
            return response()->json([
                'success' => false,
                'message' => 'Product not found'
            ], 404);
        }

        return response()->json([
            'success' => true,
            'product' => $product
        ], 200);
    }

    /**
     * Add a new product.
     */
    public function store(Request $request)
    {
        $rules = [
            'category_id' => 'required|exists:categories,id',
            'name' => 'required|string|max:255',
            'price' => 'required|numeric|min:0',
            'colors' => 'required|array|min:1',
            'colors.*' => 'exists:colors,id',
        ];

        if ($request->hasFile('image')) {
            $rules['image'] = 'required|image|mimes:jpeg,png,jpg,gif,svg|max:2048';
        } else {
            $rules['image'] = 'required|string|url';
        }

        $validator = Validator::make($request->all(), $rules);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validation error',
                'errors' => $validator->errors()
            ], 422);
        }

        try {
            DB::beginTransaction();

            $image_path = '';
            if ($request->hasFile('image')) {
                $path = $request->file('image')->store('products', 'public');
                $image_path = asset('storage/' . $path);
            } else {
                $image_path = $request->image;
            }

            $product = Product::create([
                'category_id' => $request->category_id,
                'name' => $request->name,
                'price' => $request->price,
                'image' => $image_path,
            ]);

            // Attach colors to the product
            $product->colors()->attach($request->colors);

            DB::commit();

            return response()->json([
                'success' => true,
                'message' => 'Product added successfully',
                'product_id' => $product->id
            ], 201);
        } catch (\Exception $e) {
            DB::rollback();

            return response()->json([
                'success' => false,
                'message' => 'Database error: ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * Update an existing product.
     */
    public function update(Request $request, $id)
    {
        $product = Product::with('colors')->find($id);

        if (!$product) {
            return response()->json([
                'success' => false,
                'message' => 'Product not found'
            ], 404);
        }

        $rules = [
            'category_id' => 'sometimes|exists:categories,id',
            'name' => 'sometimes|string|max:255',
            'price' => 'sometimes|numeric|min:0',
            'colors' => 'sometimes|array',
            'colors.*' => 'exists:colors,id',
        ];

        if ($request->hasFile('image')) {
            $rules['image'] = 'sometimes|image|mimes:jpeg,png,jpg,gif,svg|max:2048';
        } else {
            $rules['image'] = 'sometimes|string|url';
        }

        $validator = Validator::make($request->all(), $rules);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validation error',
                'errors' => $validator->errors()
            ], 422);
        }

        try {
            DB::beginTransaction();

            $updateData = $request->only(['category_id', 'name', 'price']);

            if ($request->hasFile('image')) {
                // New image uploaded
                if ($product->image && str_contains($product->image, '/storage/')) {
                    $relativePath = parse_url($product->image, PHP_URL_PATH);
                    Storage::disk('public')->delete(str_replace('/storage', '', $relativePath));
                }
                $path = $request->file('image')->store('products', 'public');
                $updateData['image'] = asset('storage/' . $path);

            } elseif ($request->filled('image') && $request->image !== $product->image) {
                // New image URL provided
                if ($product->image && str_contains($product->image, '/storage/')) {
                    $relativePath = parse_url($product->image, PHP_URL_PATH);
                    Storage::disk('public')->delete(str_replace('/storage', '', $relativePath));
                }
                $updateData['image'] = $request->image;
            }

            $product->update($updateData);

            if ($request->has('colors')) {
                $product->colors()->sync($request->colors);
            }

            DB::commit();

            return response()->json([
                'success' => true,
                'message' => 'Product updated successfully'
            ], 200);
        } catch (\Exception $e) {
            DB::rollback();

            return response()->json([
                'success' => false,
                'message' => 'Database error: ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * Delete a product.
     */
    public function destroy($id)
    {
        $product = Product::find($id);

        if (!$product) {
            return response()->json([
                'success' => false,
                'message' => 'Product not found'
            ], 404);
        }

        $product->delete();

        return response()->json([
            'success' => true,
            'message' => 'Product deleted successfully'
        ], 200);
    }
}
