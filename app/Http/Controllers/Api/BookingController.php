<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Booking;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class BookingController extends Controller
{
    /**
     * Create a new booking.
     */
    public function store(Request $request)
    {
        $request->validate([
            'user_id' => 'required|exists:users,id',
            'products' => 'required|array|min:1',
            'products.*.product_id' => 'required|exists:products,id',
            'products.*.quantity' => 'required|integer|min:1',
        ]);

        try {
            DB::beginTransaction();

            // Create booking
            $booking = Booking::create([
                'user_id' => $request->user_id,
                'status' => 'pending',
            ]);

            // Attach products to booking
            foreach ($request->products as $product) {
                $booking->products()->attach($product['product_id'], [
                    'quantity' => $product['quantity']
                ]);
            }

            DB::commit();

            return response()->json([
                'success' => true,
                'message' => 'Booking created successfully',
                'booking_id' => $booking->id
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
     * Display bookings for a specific user.
     */
    public function showUserBookings(Request $request, $userId)
    {
        $user = User::find($userId);
        
        if (!$user) {
            return response()->json([
                'success' => false,
                'message' => 'User not found'
            ], 404);
        }

        $bookings = Booking::where('user_id', $userId)
            ->with(['products' => function ($query) {
                $query->select('products.*', 'booking_products.quantity');
            }])
            ->get()
            ->map(function ($booking) {
                return [
                    'booking_id' => $booking->id,
                    'booking_date' => $booking->booking_date,
                    'status' => $booking->status,
                    'products' => $booking->products->map(function ($product) {
                        return [
                            'product_name' => $product->name,
                            'quantity' => $product->pivot->quantity
                        ];
                    })
                ];
            });

        if ($bookings->isNotEmpty()) {
            return response()->json([
                'success' => true,
                'bookings' => $bookings
            ], 200);
        } else {
            return response()->json([
                'success' => false,
                'message' => 'No bookings found for this user'
            ], 404);
        }
    }
}
