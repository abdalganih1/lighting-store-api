<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;
use Illuminate\Support\Facades\Validator;

class PasswordResetController extends Controller
{
    /**
     * Send password reset code to user's email.
     */
    public function forgetPassword(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'email' => 'required|email|exists:users,email',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validation error',
                'errors' => $validator->errors()
            ], 422);
        }

        $user = User::where('email', $request->email)->first();

        // Generate a 6-digit reset code
        $resetCode = str_pad(mt_rand(0, 999999), 6, '0', STR_PAD_LEFT);

        // Set the expiration time for the reset code (15 minutes from now)
        $expiresAt = now()->addMinutes(15);

        // Update the user's record with the reset code and expiration time
        $user->update([
            'reset_code' => $resetCode,
            'reset_code_expires_at' => $expiresAt,
        ]);

        // In a real application, you would send the reset code via email
        // For now, we'll just return the code for testing purposes
        // \Mail::to($user->email)->send(new ResetPasswordMail($resetCode));

        return response()->json([
            'success' => true,
            'message' => 'Reset code sent to your email',
            'reset_code' => $resetCode  // Only for testing; remove in production
        ], 200);
    }

    /**
     * Verify the reset code.
     */
    public function verifyResetCode(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'email' => 'required|email|exists:users,email',
            'reset_code' => 'required|string|size:6',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validation error',
                'errors' => $validator->errors()
            ], 422);
        }

        $user = User::where('email', $request->email)->first();

        if (!$user || !$user->reset_code || !$user->reset_code_expires_at) {
            return response()->json([
                'success' => false,
                'message' => 'Invalid or expired reset code'
            ], 400);
        }

        // Check if the reset code matches and is not expired
        if ($user->reset_code === $request->reset_code && $user->reset_code_expires_at->isFuture()) {
            return response()->json([
                'success' => true,
                'message' => 'Reset code verified'
            ], 200);
        } else {
            return response()->json([
                'success' => false,
                'message' => 'Invalid or expired reset code'
            ], 400);
        }
    }

    /**
     * Reset the user's password.
     */
    public function resetPassword(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'email' => 'required|email|exists:users,email',
            'reset_code' => 'required|string|size:6',
            'new_password' => 'required|string|min:6',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validation error',
                'errors' => $validator->errors()
            ], 422);
        }

        $user = User::where('email', $request->email)->first();

        if (!$user || !$user->reset_code || !$user->reset_code_expires_at) {
            return response()->json([
                'success' => false,
                'message' => 'Invalid or expired reset code'
            ], 400);
        }

        // Check if the reset code matches and is not expired
        if ($user->reset_code === $request->reset_code && $user->reset_code_expires_at->isFuture()) {
            // Hash the new password
            $hashedPassword = Hash::make($request->new_password);

            // Update the user's password and clear the reset code
            $user->update([
                'password' => $hashedPassword,
                'reset_code' => null,
                'reset_code_expires_at' => null,
            ]);

            return response()->json([
                'success' => true,
                'message' => 'Password updated successfully'
            ], 200);
        } else {
            return response()->json([
                'success' => false,
                'message' => 'Invalid or expired reset code'
            ], 400);
        }
    }
}
