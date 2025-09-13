import 'package:college_project/view/login.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: OnboardingScreen(),
    );
  }
}

class OnboardingScreen extends StatelessWidget {
  final List<OnboardingPageModel> pages = [
    OnboardingPageModel(
      imagePath: 'assets/d1.jpeg',
      title: 'Discover Beautiful Wallpapers',
      description:
      'Explore a vast collection of stunning wallpapers to personalize your device.',
    ),
    OnboardingPageModel(
      imagePath: 'assets/d2.jpeg',
      title: 'Save Your Favorites',
      description:
      'Save your favorite wallpapers to easily access and use them later.',
    ),
    OnboardingPageModel(
      imagePath: 'assets/d3.jpeg',
      title: 'Set Wallpaper Easily',
      description:
      'Set wallpapers directly from the app with just a few taps.',
    ),
  ];
  OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            itemCount: pages.length,
            itemBuilder: (context, index) {
              return OnboardingPage(
                imagePath: pages[index].imagePath,
                title: pages[index].title,
                description: pages[index].description,
                isLastPage: index == pages.length - 1,
              );
            },
          ),

        ],
      ),
    );
  }
}

class OnboardingPage extends StatelessWidget {
  final String imagePath;
  final String title;
  final String description;
  final bool isLastPage;

  const OnboardingPage({super.key,
    required this.imagePath,
    required this.title,
    required this.description,
    required this.isLastPage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(imagePath),
          const SizedBox(height: 48.0),
          Text(
            title,
            style: const TextStyle(
              fontSize: 28.0,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 16.0),
          Text(
            description,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18.0,
              color: Colors.grey[700],
            ),
          ),
          const SizedBox(
            height: 50,
          ),
          if (isLastPage) Positioned(
            bottom: 20.0,
            left: 0,
            right: 0,
            child: Container(
              alignment: Alignment.center,
              child: ElevatedButton(
                onPressed: () {
                  Get.offAll(()=>const Login());
                  // Navigate to the next screen or perform any action
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30.0),
                  ),
                ),
                child: const Text('Get Started'),
              ),
            ),
          ), // Extra space for the last page
        ],
      ),
    );
  }
}

class OnboardingPageModel {
  final String imagePath;
  final String title;
  final String description;

  OnboardingPageModel({
    required this.imagePath,
    required this.title,
    required this.description,
  });
}
