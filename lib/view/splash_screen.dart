
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:booknest/view/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    onInitCalled();
  }

  void onInitCalled() async {
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    Get.offAll(() => LoginScreen());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7FC),
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              const Spacer(flex: 3),

              Container(
                height: 80,
                width: 80,
                decoration: BoxDecoration(
                  color: const Color(0xFF6853C7),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(
                  Icons.menu_book_rounded,
                  color: Colors.white,
                  size: 48,
                ),
              ),

              const SizedBox(height: 12),

              RichText(
                text: const TextSpan(
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                  children: [
                    TextSpan(
                      text: 'Book',
                      style: TextStyle(color: Color(0xFF17152C)),
                    ),
                    TextSpan(
                      text: 'Nest',
                      style: TextStyle(color: Color(0xFF6853C7)),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Discover Your Next Read',
                style: TextStyle(
                  fontSize: 11,
                  color: Color(0xFF9292A5),
                ),
              ),

              const Spacer(flex: 4),

              const SizedBox(
                height: 25,
                width: 25,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  valueColor: AlwaysStoppedAnimation(
                    Color(0xFF6853C7),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Checking your session...',
                style: TextStyle(
                  fontSize: 10,
                  color: Color(0xFF77778B),
                ),
              ),

              const SizedBox(height: 60),
            ],
          ),
        ),
      ),
    );
  }
}
