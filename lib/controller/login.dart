import 'package:college_project/view/home.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController{
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  final FirebaseAuth auth = FirebaseAuth.instance;
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }
  void onLogin(){
    signIn(email.text,password.text);

  }
  Future<void> signIn(String email,String password) async {
    try{
      await auth.signInWithEmailAndPassword(email: email, password: password);
      if (kDebugMode) {
        print("Login");
      }
      Get.snackbar("Congratulations ", "Login Succesful ");
      Get.off(const Homescr());
    }
    on FirebaseAuthException catch (e){
      if (e.code == "user-not-found"){
        if (kDebugMode) {
          print("Email id does not exist");
        }
        Get.snackbar("Error", "Account not found ",
            backgroundColor: Colors.white);

      }
      else if (e.code == "wrong-password"){
        if (kDebugMode) {
          print("wrong password");
        }
        Get.snackbar("Error", "Entered password is wrong",
            backgroundColor: Colors.white);
      }else {
        Get.snackbar("Error ", "Something went Wrong ",
            backgroundColor: Colors.white);
      }
    }

  }
}