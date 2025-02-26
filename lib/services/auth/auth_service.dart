import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../widgets/show_message.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final _storage = const FlutterSecureStorage();
  final ShowMessage message = ShowMessage();
  User? currentUser;

  AuthService() {
    currentUser = _auth.currentUser;
  }

  // Sign Up
  Future<String?> signUp(String username, String email, String password, BuildContext context) async {
    try {
      // Check if username is already taken
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('users')
          .where('username', isEqualTo: username)
          .limit(1)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        return "Username is already taken. Choose another one.";
      }

      // Create user in Firebase Auth
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      User? user = userCredential.user;
      if (user == null) {
        return "User creation failed.";
      }

      // Store user data in Firestore
      await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
        'username': username,
        'email': email,
        'createdAt': FieldValue.serverTimestamp(),
      });

      // Store username locally
      await _storage.write(key: "username", value: username);
      await _storage.write(key: "email", value: email);

      // Send email verification
      await user.sendEmailVerification();

      return null; // Success
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'email-already-in-use':
          return 'The email address is already in use by another account.';
        case 'invalid-email':
          return 'The email address is not valid.';
        default:
          return 'An error occurred. Please try again.';
      }
    } catch (e) {
      return 'An unexpected error occurred. Please try again.';
    }
  }



  // Sign In
  Future<String?> signIn(BuildContext context, String username, String password) async {
    try {
      // Fetch user document where the username matches
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('users')
          .where('username', isEqualTo: username)
          .limit(1)
          .get();

      if (querySnapshot.docs.isEmpty) {
        return 'No user found with this username.';
      }

      // Extract email from Firestore
      String email = querySnapshot.docs.first.get('email');

      // Proceed with Firebase email authentication
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (userCredential.user == null) {
        return "Authentication failed. Please try again.";
      }

      if (!userCredential.user!.emailVerified) {
        Navigator.pushReplacementNamed(context, '/verify-email');
        return "Redirecting to email verification...";
      }

      return null; // Login successful
    } on FirebaseAuthException catch (e) {
      String errorMessage;
      switch (e.code) {
        case 'user-not-found':
          errorMessage = 'No user found with this username.';
          break;
        case 'wrong-password':
          errorMessage = 'Incorrect password. Please try again.';
          break;
        default:
          errorMessage = 'An error occurred. Please try again.';
      }
      return errorMessage;
    } catch (e) {
      return 'An unexpected error occurred: ${e.toString()}';
    }
  }



  // Check Authentication Status
  Future<String?> checkAuthStatus() async {
    User? user = _auth.currentUser;

    if (user == null) return "signup"; // No user found, go to sign-up
    if (!user.emailVerified) return "verify"; // Email not verified
    return "login"; // User is verified, proceed to login
  }

  // Password Reset
  Future<String?> resetPassword(String email) async {
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      return null; // Success
    } on FirebaseAuthException catch (e) {
      return e.message ?? 'Failed to send password reset email.';
    } catch (e) {
      return 'An unexpected error occurred. Please try again.';
    }
  }

  // Sign Out
  Future<void> signOut() async {
    await _auth.signOut();
    await _storage.delete(key: "username");
  }
}