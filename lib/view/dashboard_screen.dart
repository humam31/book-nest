
import 'package:booknest/view/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/auth_controller.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final AuthController authController = Get.find<AuthController>();

  RxInt selectedIndex = 0.obs;

  RxBool isUserLoading = true.obs;

  RxMap<String, dynamic> user = <String, dynamic>{}.obs;

  final Color primaryColor = const Color(0xFF6853C7);

  Future<void> onInitCalled() async {
    final userData = await authController.authMe();

    if (userData != null) {
      user.assignAll(userData);
    }

    isUserLoading.value = false;
  }

  @override
  void initState() {
    super.initState();
    onInitCalled();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7FC),

      body: SafeArea(
        child: Obx(() {
          if (isUserLoading.value) {
            return Center(
              child: CircularProgressIndicator(
                color: primaryColor,
              ),
            );
          }

          final List<Widget> screens = [
            HomeScreen(user: user),
            const Center(
              child: Text('Saved Screen'),
            ),
            const Center(
              child: Text('Profile Screen'),
            ),
          ];

          return screens[selectedIndex.value];
        }),
      ),

      bottomNavigationBar: Obx(
            () => BottomNavigationBar(
          currentIndex: selectedIndex.value,
          onTap: (index) {
            selectedIndex.value = index;
          },
          backgroundColor: Colors.white,
          selectedItemColor: primaryColor,
          unselectedItemColor: const Color(0xFF9292A5),
          selectedFontSize: 11,
          unselectedFontSize: 11,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.bookmark_border),
              activeIcon: Icon(Icons.bookmark),
              label: 'Saved',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
