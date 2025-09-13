import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/phonecontroller.dart';

class Phoneotp extends StatelessWidget {
  const Phoneotp({super.key});

  @override
  Widget build(BuildContext context) {
    AuthWithNumber authWithNumber = Get.put(AuthWithNumber());
    return Scaffold(
      backgroundColor: Colors.purple.shade100,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              /*TextField(
                keyboardType: TextInputType.number,
                controller: authWithNumber.otp,
              ),
              ElevatedButton(onPressed: (){
                authWithNumber.verifyMobileNumber();

              }, child: const  Text('verify'))*/
              const SizedBox(
                height: 20,
              ),
              Center(
                child: 
                SizedBox(
                    height: 200,
                    width: 200,
                    child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.asset("assets/v1.jpeg",fit: BoxFit.cover,))),
              ),
              const SizedBox(
                height: 30,
              ),
              const Center(
                child: Text("OTP Verification",style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),),
              ),
              const SizedBox(
                height: 80,
              ),
              const Text(
                "Please enter one time password sent to your phone...!",
                style: TextStyle(fontWeight: FontWeight.w300, fontSize: 25),
              ),
              const SizedBox(
                height: 40,
              ),
              TextField(
                controller:  authWithNumber.otp,
                obscureText: true,
                decoration: const InputDecoration(
                    label: Center(
                        child: Text(
                          "Enter Otp",
                          style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w500,
                              color: Colors.black),
                        ))),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(
                height: 40,
              ),
              ElevatedButton(
                  onPressed: () {
                    authWithNumber.verifyMobileNumber();
                  },
                  style: ButtonStyle(
                      backgroundColor:
                      MaterialStatePropertyAll(Colors.blue.shade600)),
                  child: const Text(
                    "Verify",
                    style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                        fontSize: 25),
                  )),

            ],
          ),
        ),
      ),
    );
  }
}
