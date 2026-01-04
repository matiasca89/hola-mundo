import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_profile_model.dart';
import '../models/category_model.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Get current user
  User? get currentUser => _auth.currentUser;

  // Auth state changes stream
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Sign in with email and password
  Future<UserCredential> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      return await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    }
  }

  // Register with email and password
  Future<UserCredential> registerWithEmailAndPassword(
    String email,
    String password,
    String? displayName,
  ) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Update display name
      if (displayName != null && displayName.isNotEmpty) {
        await credential.user?.updateDisplayName(displayName);
      }

      // Create user profile in Firestore
      if (credential.user != null) {
        await _createUserProfile(credential.user!, displayName);
        await _createDefaultCategories(credential.user!.uid);
      }

      return credential;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    }
  }

  // Create user profile in Firestore
  Future<void> _createUserProfile(User user, String? displayName) async {
    final profile = UserProfileModel(
      id: user.uid,
      email: user.email ?? '',
      displayName: displayName,
      currencyCode: 'UYU',
      languageCode: 'es',
    );

    await _firestore.collection('users').doc(user.uid).set(profile.toMap());
  }

  // Create default categories for new user
  Future<void> _createDefaultCategories(String userId) async {
    final categories = CategoryModel.defaultCategories(userId);
    final batch = _firestore.batch();

    for (var category in categories) {
      final docRef = _firestore.collection('categories').doc();
      batch.set(docRef, category.toMap());
    }

    await batch.commit();
  }

  // Sign out
  Future<void> signOut() async {
    await _auth.signOut();
  }

  // Reset password
  Future<void> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    }
  }

  // Delete account
  Future<void> deleteAccount() async {
    try {
      final userId = currentUser?.uid;
      if (userId != null) {
        // Delete user data from Firestore
        await _deleteUserData(userId);
        // Delete auth account
        await currentUser?.delete();
      }
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    }
  }

  // Delete all user data from Firestore
  Future<void> _deleteUserData(String userId) async {
    final batch = _firestore.batch();

    // Delete transactions
    final transactions = await _firestore
        .collection('transactions')
        .where('userId', isEqualTo: userId)
        .get();
    for (var doc in transactions.docs) {
      batch.delete(doc.reference);
    }

    // Delete categories
    final categories = await _firestore
        .collection('categories')
        .where('userId', isEqualTo: userId)
        .get();
    for (var doc in categories.docs) {
      batch.delete(doc.reference);
    }

    // Delete budgets
    final budgets = await _firestore
        .collection('budgets')
        .where('userId', isEqualTo: userId)
        .get();
    for (var doc in budgets.docs) {
      batch.delete(doc.reference);
    }

    // Delete recurring transactions
    final recurring = await _firestore
        .collection('recurring')
        .where('userId', isEqualTo: userId)
        .get();
    for (var doc in recurring.docs) {
      batch.delete(doc.reference);
    }

    // Delete user profile
    batch.delete(_firestore.collection('users').doc(userId));

    await batch.commit();
  }

  // Handle auth exceptions
  String _handleAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'No user found with this email.';
      case 'wrong-password':
        return 'Wrong password provided.';
      case 'email-already-in-use':
        return 'An account already exists with this email.';
      case 'weak-password':
        return 'Password should be at least 6 characters.';
      case 'invalid-email':
        return 'The email address is not valid.';
      default:
        return 'An error occurred. Please try again.';
    }
  }
}
