
import 'package:booknest/view/signup_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/auth_controller.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  // Text Controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // GetX Observable Variables
  final RxBool isPasswordVisible = false.obs;
  final RxBool rememberMe = true.obs;

  final Color primaryColor = const Color(0xFF6853C7);
  final AuthController authController = Get.find<AuthController>();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7FC),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),

          child: Column(
            children: [

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      const SizedBox(height: 60),

                      // App Logo
                      Container(
                        height: 56,
                        width: 56,
                        decoration: BoxDecoration(
                          color: primaryColor,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.menu_book_rounded,
                          color: Colors.white,
                          size: 38,
                        ),
                      ),

                      const SizedBox(height: 22),

                      // Welcome Heading
                      const Text(
                        'Welcome back',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF17152C),
                        ),
                      ),

                      const SizedBox(height: 3),

                      const Text(
                        'Log in to continue discovering books.',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF9292A5),
                        ),
                      ),

                      const SizedBox(height: 28),

                      // Email Label
                      const Text(
                        'Email',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 8),

                      // Email TextField
                      TextField(
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,

                        decoration: InputDecoration(
                          hintText: 'Enter your email',

                          prefixIcon: const Icon(
                            Icons.mail_outline,
                            size: 19,
                          ),

                          filled: true,
                          fillColor: Colors.white,

                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 18,
                          ),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: Color(0xFFE8E6F0),
                            ),
                          ),

                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: Color(0xFFE8E6F0),
                            ),
                          ),

                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: primaryColor,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Password Label
                      const Text(
                        'Password',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 8),

                      // Password TextField
                      Obx(() {
                        return TextField(
                          controller: passwordController,
                          obscureText: !isPasswordVisible.value,

                          decoration: InputDecoration(
                            hintText: 'Enter your password',

                            prefixIcon: const Icon(
                              Icons.lock_outline,
                              size: 19,
                            ),

                            suffixIcon: IconButton(
                              onPressed: () {
                                isPasswordVisible.value =
                                !isPasswordVisible.value;
                              },

                              icon: Icon(
                                isPasswordVisible.value
                                    ? Icons.visibility
                                    : Icons.visibility_outlined,
                                size: 20,
                                color: const Color(0xFF9292A5),
                              ),
                            ),

                            filled: true,
                            fillColor: Colors.white,

                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 18,
                            ),

                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),

                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                color: Color(0xFFE8E6F0),
                              ),
                            ),

                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: primaryColor,
                              ),
                            ),
                          ),
                        );
                      }),

                      const SizedBox(height: 8),

                      // Remember Me
                      Obx(() {
                        return Row(
                          children: [

                            Checkbox(
                              value: rememberMe.value,
                              activeColor: primaryColor,

                              onChanged: (value) {
                                rememberMe.value = value ?? false;
                              },
                            ),

                            const Text(
                              'Remember Me',
                              style: TextStyle(fontSize: 12),
                            ),
                          ],
                        );
                      }),

                      const SizedBox(height: 12),

                      // Login Button
                      SizedBox(
                        width: double.infinity,
                        height: 48,

                        child: ElevatedButton(
                          onPressed: () {

                            if (emailController.text.isEmpty ||
                                passwordController.text.isEmpty) {

                              Get.snackbar(
                                'Error',
                                'Please enter email and password',
                              );

                              return;
                            } else {
                              authController.login(
                                email: emailController.text.trim(),
                                password: passwordController.text.trim(),
                              );
                            }

                            // Connect your login API here
                          },

                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            foregroundColor: Colors.white,
                            elevation: 0,

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),

                          child: const Text(
                            'Login',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Sign Up Bottom Text
              Padding(
                padding: const EdgeInsets.only(
                  bottom: 38,
                  top: 15,
                ),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [

                    const Text(
                      "Don't have an account? ",
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFF9292A5),
                      ),
                    ),

                    GestureDetector(
                      onTap: () {
                        Get.to(() => const SignupScreen());
                      },

                      child: Text(
                        'Sign Up',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
