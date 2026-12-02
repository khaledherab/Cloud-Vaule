import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/state_manager.dart';
import 'package:google_sign_in/google_sign_in.dart';

class LoginController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  RxBool isPasswordHidden = true.obs;
  RxBool isLoading = false.obs;
  RxBool isGoogleLoading = false.obs;

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  Future<void> loginWithEmail() async {
    if (!(formKey.currentState?.validate() ?? false)) return;

    isLoading.value = true;
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      Get.offAllNamed('/homepage');
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        Get.snackbar(
          'Worning',
          'There is no account registered with this email address',
        );
      } else if (e.code == 'wrong-password') {
        Get.snackbar('Worning', 'The password is incorrect');
      } else if (e.code == 'invalid-email') {
        Get.snackbar('Worning', 'The email is incorrect');
      } else {
        Get.snackbar('Error', e.message ?? 'Unable to sign in');
      }
    } catch (e) {
      Get.snackbar('Error', 'An unexpected error occurred while logging in');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loginWithGoogle() async {
    isGoogleLoading.value = true;
    try {
      final googleSignIn = GoogleSignIn.instance;

      await googleSignIn.initialize();

      final GoogleSignInAccount googleUser = await googleSignIn.authenticate();

      final GoogleSignInAuthentication googleAuth = googleUser.authentication;

      final OAuthCredential credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      await FirebaseAuth.instance.signInWithCredential(credential);

      Get.offAllNamed('/homepage');
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        return;
      }
      Get.snackbar('Error', e.description ?? 'Unable to sign in via Google');
    } on FirebaseAuthException catch (e) {
      Get.snackbar('Error', e.message ?? 'Google sign-in failed');
    } catch (e) {
      Get.snackbar(
        'Error',
        'An error occurred while connecting to the Google account',
      );
    } finally {
      isGoogleLoading.value = false;
    }
  }

  Future<void> resetPassword() async {
    final String email = emailController.text.trim();

    if (email.isEmpty) {
      Get.snackbar(
        "Worning",
        "Please enter your email first to have a reset link sent to you.",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      Get.snackbar(
        'The link has been sent.',
        'A password reset link has been sent to $email،\nPlease check your email to set a new password.',
        snackPosition: SnackPosition.BOTTOM,
        duration: Duration(seconds: 4),
      );
    } on FirebaseException catch (e) {
      if (e.code == 'user-not-found') {
        Get.snackbar(
          'Worning',
          'There is no account registered with this email address',
          snackPosition: SnackPosition.BOTTOM,
        );
      } else if (e.code == 'invalid-email') {
        Get.snackbar(
          'Worning',
          'The Email Format is incorrect',
          snackPosition: SnackPosition.BOTTOM,
        );
      } else {
        Get.snackbar(
          'Error',
          e.message ?? 'Unable to send the password reset link',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'An unexpected error occurred while sending the reset request.',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
