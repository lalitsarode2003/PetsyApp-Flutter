import 'dart:ui';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import '../routes/app_pages.dart';

class AuthController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Reactive Firebase user
  late Rx<User?> firebaseUser;

  // 🔹 Store user's display name or email
  RxString userName = ''.obs;

  @override
  void onInit() {
    super.onInit();
    firebaseUser = Rx<User?>(_auth.currentUser);
    firebaseUser.bindStream(_auth.authStateChanges());

    // Whenever user changes, update name
    ever(firebaseUser, _setUserName);
  }

  void _setUserName(User? user) {
    if (user != null) {
      userName.value = user.displayName ?? user.email?.split('@')[0] ?? 'User';
    } else {
      userName.value = '';
    }
  }

  // 🔹 SIGN UP
  Future<void> signUp(String email, String password, {String? name}) async {
    try {
      UserCredential cred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Update display name
      if (name != null && name.isNotEmpty) {
        await cred.user!.updateDisplayName(name);
      }

      // Refresh the local name
      _setUserName(cred.user);

      Get.snackbar(
        'Success',
        'Account created successfully!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF4CAF50),
        colorText: const Color(0xFFFFFFFF),
      );

      Get.offAllNamed(Routes.HOME);
    } on FirebaseAuthException catch (e) {
      String message;
      switch (e.code) {
        case 'email-already-in-use':
          message = 'This email is already registered.';
          break;
        case 'invalid-email':
          message = 'Invalid email address format.';
          break;
        case 'weak-password':
          message = 'Password is too weak.';
          break;
        default:
          message = e.message ?? 'Registration failed. Please try again.';
      }
      throw message;
    } catch (e) {
      throw 'An unexpected error occurred during sign up. Please try again.';
    }
  }

  // 🔹 SIGN IN
  Future<void> signIn(String email, String password,String name,) async {
    try {
      UserCredential cred = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Update local username
      _setUserName(cred.user);

      Get.snackbar(
        'Success',
        'Login successful!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF4CAF50),
        colorText: const Color(0xFFFFFFFF),
      );

      Get.offAllNamed(Routes.HOME);
    } on FirebaseAuthException catch (e) {
      String message;
      switch (e.code) {
        case 'invalid-email':
          message = 'Invalid email address format.';
          break;
        case 'user-not-found':
          message = 'No account found for this email.';
          break;
        case 'wrong-password':
          message = 'Incorrect password. Please try again.';
          break;
        default:
          message = e.message ?? 'Login failed. Please try again.';
      }
      throw message;
    } catch (e) {
      throw 'An unexpected error occurred. Please try again.';
    }
  }

  // 🔹 SIGN OUT
  Future<void> signOut() async {
    await _auth.signOut();
    userName.value = ''; // clear locally
    Get.offAllNamed(Routes.SIGN_IN);
  }
}
