import 'package:college_project/view/phoneotp.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/phonecontroller.dart';

class Phonelogin extends StatelessWidget {
  const Phonelogin({super.key});

  @override
  Widget build(BuildContext context) {
    AuthWithNumber authWithNumber = Get.put(AuthWithNumber());
    return Scaffold(
      backgroundColor: Colors.purple.shade100,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              const SizedBox(
                height: 40,
              ),
              Center(
                child: Container(
                    height: 100,
                    width: 100,
                    decoration: BoxDecoration(
                        color: Colors.blue.shade600,
                        borderRadius: BorderRadius.circular(50)),
                    child: const Icon(
                      Icons.lock,
                      size: 70,
                    )),
              ),
              const SizedBox(
                height: 30,
              ),
              const Text("Mobile Verification", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),),
              const SizedBox(
                height: 80,
              ),
              const Text(
                "Please enter your mobile number to create account...!",
                style: TextStyle(fontWeight: FontWeight.w300, fontSize: 25),
              ),
              const SizedBox(
                height: 40,
              ),
              TextField(
                controller: authWithNumber.number,
                decoration: const InputDecoration(
                    label: Center(
                        child: Text(
                  "Enter 10 digit number",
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
                    authWithNumber.signUpWithNumber();
                    Get.to(() => const Phoneotp());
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
