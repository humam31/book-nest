
import 'dart:convert';
import 'package:booknest/view/dashboard_screen.dart';
import 'package:get/get.dart';
import 'package:booknest/controller/api_controller.dart';
import '../constants/api_endpoints.dart';

class AuthController extends GetxController {
  RxBool isLoading = false.obs;

  RxString _accessToken = ''.obs;
  // RxString userId = ''.obs;
  // RxString userName = ''.obs;
  // RxString userEmail = ''.obs;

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

      print('Login Status Code: ${jsonResponse.$1}');
      print('Login Response: ${jsonResponse.$2}');

      final response = jsonDecode(jsonResponse.$2);

      if (response['success'] == true) {
        final data = response['data'];
        final user = data['user'];

        _accessToken.value = data['accessToken'];
        // userId.value = user['id'];
        // userName.value = user['name'];
        // userEmail.value = user['email'];

        Get.offAll(() => DashboardScreen());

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

  Future<void> signup({
    required String fullName,
    required String email,
    required String password,
  }) async {
    try {
      isLoading.value = true;

      final jsonResponse = await ApiController().post(
        url: ApiEndpoints.signUpApi,
        body: {
          'name': fullName,
          'email': email,
          'password': password,
        },
      );

      print('Signup Status Code: ${jsonResponse.$1}');
      print('Signup Response: ${jsonResponse.$2}');

      final response = jsonDecode(jsonResponse.$2);

      if (response['success'] == true) {
        Get.snackbar(
          'Success',
          response['message'] ?? 'Signup successful',
        );
      } else {
        Get.snackbar(
          'Error',
          response['message'] ?? 'Signup failed',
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



  Future<Map<String, dynamic>?> authMe() async {
    try {
      isLoading.value = true;

      final jsonResponse = await ApiController().get(
        url: ApiEndpoints.authMe,
        token: _accessToken.value,
      );

      final response = jsonDecode(jsonResponse.$2);

      if (response['success'] == true) {
        return Map<String, dynamic>.from(
          response['data']['user'],
        );
      } else {
        Get.snackbar(
          'Error',
          response['message'] ?? 'Unable to fetch user',
        );

        return null;
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Something went wrong: $e',
      );

      return null;
    } finally {
      isLoading.value = false;
    }
  }

}
