import 'package:college_project/view/home.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../view/phoneotp.dart';


class AuthWithNumber extends GetxController {
  FirebaseAuth auth = FirebaseAuth.instance;
  TextEditingController number = TextEditingController();
  TextEditingController otp = TextEditingController();
  String verifyId = " ";
  RxString userMobileNumber = "".obs;
  User? users = FirebaseAuth.instance.currentUser;
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }
  void getUserData(){
    if(users != null ){
      userMobileNumber.value = users!.phoneNumber.toString();

    }
  }
  void logoutUser()async{
    await auth.signOut();
    getUserData();
  }
  void signUpWithNumber()async{
    try{
      await auth.verifyPhoneNumber(
        phoneNumber: '+91${number.text}',
        verificationCompleted: (PhoneAuthCredential credential){
          print(credential);
        },
        verificationFailed: (FirebaseException e){
          print(e);

        },
        codeSent: (String verificationId,int? resendToken){
          verifyId = verificationId;
          Get.snackbar("OTP sent", "check your messages ");
          Get.to(()=>const Phoneotp());
        },
        codeAutoRetrievalTimeout: (String verificationId){},

      );

    }catch(e){
      Get.snackbar("$e", "");
      print(e);
    }
  }
  void verifyMobileNumber()async{
    try{
      PhoneAuthCredential credential = PhoneAuthProvider.credential(smsCode: otp.text,
          verificationId: verifyId);
      await auth.signInWithCredential(credential);
      Get.snackbar("OTP verified", "Login is succesful ");
      Get.offAll(()=> const Homescr());
    }
    catch(e){
      print(e);
      Get.snackbar("$e", "try again");
    }
  }
}