import 'package:college_project/view/phonelogin.dart';
import 'package:college_project/view/signuppage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


import '../controller/googlecontroller.dart';
import '../controller/login.dart';
import 'home.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    LoginController loginController = Get.put(LoginController());
    GoogleController googleController = Get.put(GoogleController());

    return Scaffold(
        body: SafeArea(
          child: ListView(
            children: [

              Container(
              decoration: const BoxDecoration(
                  gradient:
                  LinearGradient(colors: [Colors.purple, Colors.lightBlue])),
              child: Column(
                children: [
                  const SizedBox(
                    height: 20,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      height: MediaQuery.of(context).size.height / 3,
                      child: ClipRRect(
                          borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(90),
                              bottomRight: Radius.circular(90)),
                          child: Image.asset(
                            "assets/back1.jpg",
                            width: MediaQuery.of(context).size.width / 1,
                          )),
                    ),
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height,
                    width: MediaQuery.of(context).size.width,
                    child: Card(
                        elevation: 3,
                        child: Container(
                          decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                  colors: [Colors.purple, Colors.lightBlue])),
                          child: Column(
                            children: [
                              const SizedBox(
                                height: 10,
                              ),
                              const Text("Welcome Back...",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 30)),
                              const SizedBox(
                                height: 20,
                              ),
                              TextField(
                                controller: loginController.email,
                                style: const TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold),
                                decoration: InputDecoration(
                                    hintText: "Email ",
                                    filled: true,
                                    fillColor: Colors.white54,
                                    prefixIcon: const Icon(
                                      Icons.alternate_email_rounded,
                                      color: Colors.black,
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: const BorderSide(
                                        color: Colors.black,
                                        width: 2,
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                    )),
                              ),
                              const SizedBox(
                                height: 15,
                              ),
                              TextField(
                                controller: loginController.password,
                                style: const TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold),
                                obscureText: true,
                                decoration: InputDecoration(
                                    hintText: "password ",
                                    filled: true,
                                    fillColor: Colors.white54,
                                    prefixIcon: const Icon(
                                      Icons.password,
                                      color: Colors.black,
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: const BorderSide(
                                        color: Colors.black,
                                        width: 2,
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                    )),
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width / 3.2,
                                child: ElevatedButton(
                                    onPressed: () {
                                      loginController.onLogin();
                                    },
                                    style: const ButtonStyle(
                                        backgroundColor: MaterialStatePropertyAll(
                                            Colors.white54)),
                                    child: const Text(
                                      'Login',
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold),
                                    )),
                              ),
                              const SizedBox(
                                height: 20,
                              ),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  GestureDetector(
                                    onTap: () async{
                                      await googleController.signInWithGoogle();
                                      Get.snackbar("congrats!!", "Login successful");
                                      Get.offAll(()=>const Homescr());
                                    },
                                    child: ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: Image.asset("assets/google.png",height: 40,)),
                                  ),

                                  const SizedBox(
                                    width: 15,
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      Get.to(()=> const Phonelogin());
                                    },
                                    child: Image.asset("assets/phone1.webp",height: 40,),
                                  ),
                                ],
                              ),

                              const SizedBox(
                                height: 20,
                              ),

                              TextButton(onPressed: (){
                                Get.to(()=> const Signup());

                              }, child:const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text("Didn't have a account ! ",style: TextStyle(color: Colors.black,fontSize: 20),),
                                  Text("Create new",style: TextStyle(color: Colors.amberAccent,fontSize: 20),)
                                ],
                              )
                              )
                            ],
                          ),
                        )),
                  )
                ],
              ),
            ),]
          ),
        ));
  }
}
