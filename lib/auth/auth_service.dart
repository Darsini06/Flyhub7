// import 'dart:convert';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:http/http.dart' as http;
//
// /// 🔹 Firebase + Twilio OTP Authentication Service
// class AuthService {
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//   final FirebaseFirestore _db = FirebaseFirestore.instance;
//
//   /// 🔹 Use --dart-define=API_URL to set your backend endpoint
//   static const String baseUrl = String.fromEnvironment(
//     'API_URL',
//     defaultValue: 'http://192.168.1.178:5001', // fallback for local dev
//   );
//
//   // ─────────────────────────────
//   // 🔹 TWILIO OTP METHODS
//   // ─────────────────────────────
//
//   /// Send OTP via Twilio backend
//   Future<bool> sendOTP(String phone) async {
//     try {
//       if (!phone.startsWith('+')) {
//         print("❌ Invalid phone number format. Must include country code.");
//         return false;
//       }
//
//       final res = await http.post(
//         Uri.parse("$baseUrl/send-otp"),
//         headers: {"Content-Type": "application/json"},
//         body: jsonEncode({"phone": phone}),
//       );
//
//       if (res.statusCode == 200) {
//         print("📲 OTP sent successfully to $phone");
//         return true;
//       } else {
//         print("❌ Failed to send OTP: ${res.body}");
//         return false;
//       }
//     } catch (e) {
//       print("❌ Twilio send OTP error: $e");
//       return false;
//     }
//   }
//
//   /// Verify OTP via Twilio backend
//   Future<bool> verifyOTP(String phone, String code) async {
//     try {
//       final res = await http.post(
//         Uri.parse("$baseUrl/verify-otp"),
//         headers: {"Content-Type": "application/json"},
//         body: jsonEncode({"phone": phone, "code": code}),
//       );
//
//       if (res.statusCode == 200) {
//         final body = jsonDecode(res.body);
//         if (body["success"] == true) {
//           print("✅ OTP verified successfully for $phone");
//           return true;
//         } else {
//           print("❌ Invalid OTP for $phone");
//         }
//       }
//       return false;
//     } catch (e) {
//       print("❌ Twilio verify OTP error: $e");
//       return false;
//     }
//   }
//
//   // ─────────────────────────────
//   // 🔹 FIREBASE AUTH METHODS
//   // ─────────────────────────────
//
//   /// 🔹 Sign up with email & password (after OTP verification)
//   Future<User?> signUp(
//     String email,
//     String password,
//     String phone,
//     String otpCode, {
//     String? firstName,
//     String? lastName,
//   }) async {
//     try {
//       // 1️⃣ Verify OTP via Twilio
//       final otpValid = await verifyOTP(phone, otpCode);
//       if (!otpValid) {
//         print("❌ OTP verification failed. Signup aborted.");
//         return null;
//       }
//
//       // 2️⃣ Create Firebase account
//       final userCredential = await _auth.createUserWithEmailAndPassword(
//         email: email,
//         password: password,
//       );
//
//       final user = userCredential.user;
//       if (user == null) return null;
//
//       // 3️⃣ Send email verification
//       await user.sendEmailVerification();
//
//       // 4️⃣ Save user info to Firestore
//       await _db.collection('users').doc(user.uid).set({
//         'uid': user.uid,
//         'email': email,
//         'phone': phone,
//         'firstName': firstName ?? '',
//         'lastName': lastName ?? '',
//         'createdAt': FieldValue.serverTimestamp(),
//       });
//
//       print("✅ User created & stored in Firestore: ${user.email}");
//       return user;
//     } on FirebaseAuthException catch (e) {
//       print("❌ Firebase Sign Up Error: ${e.code} - ${e.message}");
//       return null;
//     } catch (e) {
//       print("❌ Unexpected Sign Up Error: $e");
//       return null;
//     }
//   }
//
//   /// 🔹 Login with email & password (after optional OTP check)
//   Future<User?> login(
//     String email,
//     String password, {
//     String? phone,
//     String? otpCode,
//   }) async {
//     try {
//       if (phone != null && otpCode != null) {
//         final otpValid = await verifyOTP(phone, otpCode);
//         if (!otpValid) {
//           print("❌ Invalid OTP. Login aborted.");
//           return null;
//         }
//       }
//
//       final userCredential = await _auth.signInWithEmailAndPassword(
//         email: email,
//         password: password,
//       );
//
//       final user = userCredential.user;
//       if (user == null) return null;
//
//       if (!user.emailVerified) {
//         print("⚠ Email not verified. Please verify before login.");
//       }
//
//       print("✅ Login successful for: ${user.email}");
//       return user;
//     } on FirebaseAuthException catch (e) {
//       print("❌ Firebase Login Error: ${e.code} - ${e.message}");
//       return null;
//     } catch (e) {
//       print("❌ Unexpected Login Error: $e");
//       return null;
//     }
//   }
//
//   /// 🔹 Logout user
//   Future<bool> logout() async {
//     try {
//       await _auth.signOut();
//       print("👋 User logged out successfully.");
//       return true;
//     } catch (e) {
//       print("❌ Logout Error: $e");
//       return false;
//     }
//   }
//
//   /// 🔹 Send password reset email
//   Future<bool> sendPasswordResetEmail(String email) async {
//     try {
//       await _auth.sendPasswordResetEmail(email: email);
//       print("📩 Password reset email sent to $email");
//       return true;
//     } on FirebaseAuthException catch (e) {
//       print("❌ Password Reset Error: ${e.code} - ${e.message}");
//       return false;
//     }
//   }
//
//   /// 🔹 Update display name
//   Future<bool> updateDisplayName(String name) async {
//     try {
//       await _auth.currentUser?.updateDisplayName(name);
//       await _auth.currentUser?.reload();
//       print("🧑‍💼 Display name updated to $name");
//       return true;
//     } catch (e) {
//       print("❌ Update Display Name Error: $e");
//       return false;
//     }
//   }
//
//   /// 🔹 Auth state stream (for login/logout listener)
//   Stream<User?> get authStateChanges => _auth.authStateChanges();
//
//   /// 🔹 Get current logged-in user
//   User? get currentUser => _auth.currentUser;
// }
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Sign up
  Future<User?> signUp(String email, String password) async {
    try {
      UserCredential userCredential =
          await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential.user;
    } catch (e) {
      print("Sign Up Error: $e");
      return null;
    }
  }

  // Login
  Future<User?> login(String email, String password) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential.user;
    } catch (e) {
      print("Login Error: $e");
      return null;
    }
  }

  // Logout
  Future<void> logout() async {
    await _auth.signOut();
  }

  // Stream to check user state (logged in or not)
  Stream<User?> get authStateChanges => _auth.authStateChanges();
}
