
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final RxBool isPasswordVisible = false.obs;
  final RxBool isConfirmPasswordVisible = false.obs;

  final Color primaryColor = const Color(0xFF6853C7);

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  // Custom TextField
  Widget customTextField({
    required String hint,
    required IconData prefixIcon,
    required TextEditingController controller,
    bool isPassword = false,
    bool isConfirmPassword = false,
  }) {
    return Obx(() {

      bool isObscure = false;

      if (isPassword) {
        isObscure = !isPasswordVisible.value;
      } else if (isConfirmPassword) {
        isObscure = !isConfirmPasswordVisible.value;
      }

      return TextField(
        controller: controller,
        obscureText: isObscure,
        keyboardType: isPassword || isConfirmPassword
            ? TextInputType.visiblePassword
            : TextInputType.text,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(
            fontSize: 13,
            color: Color(0xFF9292A5),
          ),

          prefixIcon: Icon(
            prefixIcon,
            size: 19,
            color: const Color(0xFF9292A5),
          ),

          suffixIcon: (isPassword || isConfirmPassword)
              ? IconButton(
            onPressed: () {
              if (isPassword) {
                isPasswordVisible.value =
                !isPasswordVisible.value;
              } else {
                isConfirmPasswordVisible.value =
                !isConfirmPasswordVisible.value;
              }
            },
            icon: Icon(
              isObscure
                  ? Icons.visibility_outlined
                  : Icons.visibility,
              size: 19,
              color: const Color(0xFF9292A5),
            ),
          )
              : null,

          filled: true,
          fillColor: Colors.white,

          contentPadding: const EdgeInsets.symmetric(
            vertical: 17,
            horizontal: 12,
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
      );
    });
  }

  // Field Label
  Widget fieldLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Color(0xFF25243A),
        ),
      ),
    );
  }

  // Signup Function
  void signup() {

    if (nameController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        passwordController.text.isEmpty ||
        confirmPasswordController.text.isEmpty) {

      Get.snackbar(
        'Error',
        'Please fill all fields',
        snackPosition: SnackPosition.BOTTOM,
      );

      return;
    }

    if (!GetUtils.isEmail(emailController.text.trim())) {
      Get.snackbar(
        'Error',
        'Please enter a valid email',
        snackPosition: SnackPosition.BOTTOM,
      );

      return;
    }

    if (passwordController.text.length < 6) {
      Get.snackbar(
        'Error',
        'Password must be at least 6 characters',
        snackPosition: SnackPosition.BOTTOM,
      );

      return;
    }

    if (passwordController.text != confirmPasswordController.text) {
      Get.snackbar(
        'Error',
        'Passwords do not match',
        snackPosition: SnackPosition.BOTTOM,
      );

      return;
    }

    // Connect Signup API here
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

                      const SizedBox(height: 42),

                      // Custom Back Button
                      InkWell(
                        onTap: () {
                          Get.back();
                        },
                        borderRadius: BorderRadius.circular(5),

                        child: Container(
                          height: 40,
                          width: 40,

                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(
                              color: primaryColor,
                              width: 1.5,
                            ),
                            borderRadius: BorderRadius.circular(5),
                          ),

                          child: const Icon(
                            Icons.arrow_back_rounded,
                            color: Color(0xFF25243A),
                            size: 23,
                          ),
                        ),
                      ),

                      const SizedBox(height: 22),

                      // Heading
                      const Text(
                        'Create account',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF17152C),
                        ),
                      ),

                      const SizedBox(height: 5),

                      const Text(
                        'Join BookNest and save the books you love.',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF9292A5),
                        ),
                      ),

                      const SizedBox(height: 28),

                      // Full Name
                      fieldLabel('Full name'),

                      customTextField(
                        hint: 'Enter your full name',
                        prefixIcon: Icons.person_outline,
                        controller: nameController,
                      ),

                      const SizedBox(height: 16),

                      // Email
                      fieldLabel('Email'),

                      customTextField(
                        hint: 'Enter your email',
                        prefixIcon: Icons.mail_outline,
                        controller: emailController,
                      ),

                      const SizedBox(height: 16),

                      // Password
                      fieldLabel('Password'),

                      customTextField(
                        hint: 'At least 6 characters',
                        prefixIcon: Icons.lock_outline,
                        controller: passwordController,
                        isPassword: true,
                      ),

                      const SizedBox(height: 16),

                      // Confirm Password
                      fieldLabel('Confirm password'),

                      customTextField(
                        hint: 'Re-enter your password',
                        prefixIcon: Icons.lock_outline,
                        controller: confirmPasswordController,
                        isConfirmPassword: true,
                      ),

                      const SizedBox(height: 24),

                      // Signup Button
                      SizedBox(
                        width: double.infinity,
                        height: 48,

                        child: ElevatedButton(
                          onPressed: signup,

                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            foregroundColor: Colors.white,
                            elevation: 0,

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(11),
                            ),
                          ),

                          child: const Text(
                            'Sign Up',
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

              // Bottom Login Text
              Padding(
                padding: const EdgeInsets.only(
                  top: 15,
                  bottom: 35,
                ),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [

                    const Text(
                      'Already have an account? ',
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFF9292A5),
                      ),
                    ),

                    GestureDetector(
                      onTap: () {
                        Get.back();
                      },

                      child: Text(
                        'Login',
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
