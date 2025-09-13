// ignore_for_file: avoid_print

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../view/login.dart';

class SignupController extends GetxController {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController number = TextEditingController();
  final FirebaseAuth auth = FirebaseAuth.instance;
  void onSignup() {
    print("email${email.text}");
    print("email${password.text}");
    print("email${number.text}");
    createAccount(email.text, password.text);
  }

  Future<void> createAccount(email, password) async {
    try {
      await auth.createUserWithEmailAndPassword(
          email: email, password: password);
      if (kDebugMode) {
        print("Account Created ");
      }
      Get.to(Login);
      Get.snackbar("allert", "Account created Succesfully ");
    } on FirebaseAuthException catch (e) {
      if (e.code == "weak-password") {
        Get.snackbar("Allert", "Week Password");
        print("week password ");
      } else if (e.code == "email-already-in-use") {
        Get.snackbar("Allert", "Email already exist");
        print("Email already exist Try Another one ");
      } else {
        Get.snackbar("Error ", "Some thinng went wrong\n try again..");
      }
    } catch (e) {
      print(e);
    }
  }
}
