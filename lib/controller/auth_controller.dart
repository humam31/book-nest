
import 'dart:convert';
import 'package:booknest/view/dashboard_screen.dart';
import 'package:get/get.dart';
import 'package:booknest/controller/api_controller.dart';
import '../constants/api_endpoints.dart';

class AuthController extends GetxController {
  RxBool isLoading = false.obs;

  RxString accessToken = ''.obs;
  RxString userId = ''.obs;
  RxString userName = ''.obs;
  RxString userEmail = ''.obs;

  Future<void> login({
    required String email,
    required String password,
  }) async {
    try {
      isLoading.value = true;

      final jsonResponse = await ApiController().post(
        url: ApiEndpoints.logInApi,
        body: {
          'email': email,
          'password': password,
        },
      );

      final response = jsonDecode(jsonResponse.$2);

      if (response['success'] == true) {
        final data = response['data'];
        final user = data['user'];

        Get.offAll(() => DashboardScreen(user: user,));
        Get.snackbar(
          'Success',
          response['message'] ?? 'Login successful',
        );
      } else {
        Get.snackbar(
          'Error',
          response['message'] ?? 'Login failed',
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Something went wrong: $e',
      );
    } finally {
      isLoading.value = false;
    }
  }
}
