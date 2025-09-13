import 'package:college_project/controller/signup.dart';
import 'package:college_project/view/login.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}


class _SignupState extends State<Signup> {

  List<Color> colorList = [
    Colors.red,
    Colors.blue,
    Colors.purple,
    Colors.green,
    Colors.yellow
  ];
  List<Alignment> alignmentList = [
    Alignment.bottomLeft,
    Alignment.bottomRight,
    Alignment.topRight,
    Alignment.topLeft,
  ];
  int index = 0;
  Color bottomColor = Colors.red;
  Color topColor = Colors.yellow;
  Alignment begin = Alignment.bottomLeft;
  Alignment end = Alignment.topRight;
  @override
  void initState() {
    startAnimation();
    super.initState();
  }
  void startAnimation() {
    // Trigger the animation
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        index++;
        bottomColor = colorList[index % colorList.length];
        topColor = colorList[(index + 1) % colorList.length];
        begin = alignmentList[index % alignmentList.length];
        end = alignmentList[(index + 2) % alignmentList.length];
      });
    });
  }
  @override
  Widget build(BuildContext context) {
    SignupController signupController = Get.put(SignupController());
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Container(
              height: MediaQuery.sizeOf(context).height,
              width: MediaQuery.sizeOf(context).width,
              decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [
                Colors.lightBlueAccent,
                Colors.greenAccent.shade400
              ])),
              child: AnimatedContainer(


                duration: const Duration(seconds: 1),
                onEnd: () {
                  setState(() {
                    index = index + 1;
                    // animate the color
                    bottomColor = colorList[index % colorList.length];
                    topColor = colorList[(index + 1) % colorList.length];

                    //// animate the alignment
                     begin = alignmentList[index % alignmentList.length];
                     end = alignmentList[(index + 2) % alignmentList.length];
                  });
                },
                decoration: BoxDecoration(
                    gradient: LinearGradient(
                        begin: begin, end: end, colors: [bottomColor, topColor])),

              ),
            ),
            Positioned(
              top: 40,
              left: 25,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(19),
                  border: Border.all(color: Colors.white,
                    
                    width: 3

                  )
                ),
                child: const Text(
                " Wallpaper Portal ",
                style: TextStyle(fontSize: 50,color: Colors.black,fontWeight: FontWeight.bold),
            ),
              ),),
          /*  Container(
              margin:
                  EdgeInsets.only(top: MediaQuery.sizeOf(context).height / 2.4),
              height: MediaQuery.sizeOf(context).height / 1.6,
              decoration: const BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.only(
                      topRight: Radius.circular(160),
                      topLeft: Radius.circular(160))),
            ),*/
            Positioned(
              top: MediaQuery.sizeOf(context).height / 4.6,
              left: MediaQuery.sizeOf(context).width / 12,
              right: MediaQuery.sizeOf(context).width / 12,
              child: Center(
                child: Container(
                  padding: const EdgeInsets.all(20),
                  height: MediaQuery.sizeOf(context).height / 1.9,
                  width: MediaQuery.sizeOf(context).width / 1.2,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20)),
                  child: Column(
                    children: [
                      TextField(
                        controller: signupController.number,
                        decoration: InputDecoration(
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                                borderSide: const BorderSide(
                                  width: 10.0,
                                )),
                            prefixIcon: const Icon(Icons.phone_android_outlined),
                            label: const Text("Mobile Number")),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      TextField(
                        controller: signupController.email,
                        decoration: InputDecoration(
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                                borderSide: const BorderSide(
                                  width: 10.0,
                                )),
                            prefixIcon: const Icon(Icons.email),
                            label: const Text("Email")),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      TextField(
                        controller: signupController.password,
                        obscureText: true,
                        decoration: InputDecoration(
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                                borderSide: const BorderSide(
                                  width: 10.0,
                                )),
                            prefixIcon: const Icon(Icons.password),
                            label: const Text("Password")),
                      ),
                      const SizedBox(
                        height: 35,
                      ),
                      ElevatedButton(
                          style: const ButtonStyle(
                              backgroundColor: MaterialStatePropertyAll(
                                  Colors.black)),
                          onPressed: () {
                            signupController.createAccount(
                                signupController.email.text,
                                signupController.password.text);
                          },
                          child: const Text("Signup",style: TextStyle(
                            fontSize: 29,color: Colors.white
                          ),)),

                      const SizedBox(
                        height: 20,
                      ),
                      GestureDetector(
                        onTap: (){
                          Get.to(()=>const Login());
                        },
                        child: const Text("Already have a account ?",style: TextStyle(
                          fontSize: 22,
                          color: Colors.blue
                        ),),
                      )
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
