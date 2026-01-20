import 'package:dio/dio.dart';
import 'package:loyaltyapp/services/common.dart';
import '../services/api_service.dart';
import '../services/secure_storage_service.dart';

class OtpController {
  /// Validate the entered OTP
  // Future<Map<String, dynamic>> validateOtp({
  //   required String challengeId,
  //   required String enteredOtp,
  //   required String mobileNumber,
  //   required String countryCode,
  // }) async {
  //   final Response response = await ApiService.postRequest(
  //     "auth/validate-otp",
  //     {
  //       "challengeId": challengeId,
  //       "enteredOtp": enteredOtp,
  //       "mobileNumber": mobileNumber,
  //       "countryCode": countryCode,
  //     },
  //   );

  //   // Debugging
  //   print("ChallengeId: $challengeId, OTP: $enteredOtp");
  //   print("Response: ${response.data}");

  //   if (response.statusCode == 200 && response.data['success'] == true) {
  //     // Save token if returned by API
  //     print("Token: ${response.data['data']['token']}");
  //     Common.bearerToken = response.data['data']['token'];
  //     await SecureStorageService.saveToken(response.data['data']['token']);

  //     return {
  //       "success": true,
  //       "message": response.data['message'] ?? "OTP verification completed",
  //       "data": response.data,
  //     };
  //   } else {
  //     return {
  //       "success": false,
  //       "message": response.data['message'] ?? "OTP verification failed",
  //       "data": response.data,
  //     };
  //   }
  // }

  Future<Map<String, dynamic>> validateOtp({
    required String challengeId,
    required String enteredOtp,
    required String mobileNumber,
    required String countryCode,
  }) async {
    try {
      final response = await ApiService.call(
        "auth/validate-otp",
        ApiMethod.POST,
        authorized: false, // OTP validation doesn't require auth
        data: {
          "challengeId": challengeId,
          "enteredOtp": enteredOtp,
          "mobileNumber": mobileNumber,
          "countryCode": countryCode,
        },
        successCode: 200,
        errorToast: true,
      );

      // Debugging
      print("ChallengeId: $challengeId, OTP: $enteredOtp");
      print("Response: ${response?.data}");

      if (response == null) {
        return {
          "success": false,
          "message": "No response from server",
          "data": null,
        };
      }

      if (response.statusCode == 200 && response.data?['success'] == true) {
        final String token = response.data['data']?['token'] ?? '';

        if (token.isNotEmpty) {
          ApiService.bearerToken = token;
          Common.bearerToken = token;
          await SecureStorageService.saveToken(token);
        }

        return {
          "success": true,
          "message": response.data['message'] ?? "OTP verification completed",
          "data": response.data,
        };
      } else {
        return {
          "success": false,
          "message": response.data?['message'] ?? "OTP verification failed",
          "data": response.data,
        };
      }
    } catch (e) {
      return {
        "success": false,
        "message": "OTP verification failed: $e",
        "data": null,
      };
    }
  }

  /// Resend OTP
  // Future<Map<String, dynamic>> resendOtp({
  //   required String mobileNumber,
  //   required String countryCode,
  // }) async {
  //   try {
  //     final Response response = await ApiService.postRequest(
  //       "auth/login",
  //       {
  //         "mobileNumber": mobileNumber,
  //         "countryCode": countryCode,
  //       },
  //     );

  //     final data = response.data;

  //     return {
  //       "success": data['success'] == true,
  //       "message": data['message'] ?? "OTP resent successfully",
  //       "data": data,
  //     };
  //   } catch (e) {
  //     return {
  //       "success": false,
  //       "message": e.toString(),
  //     };
  //   }
  // }

  Future<Map<String, dynamic>> resendOtp({
    required String mobileNumber,
    required String countryCode,
  }) async {
    try {
      final response = await ApiService.call(
        "auth/login",
        ApiMethod.POST,
        authorized: false, // resend OTP doesn't require auth
        data: {
          "mobileNumber": mobileNumber,
          "countryCode": countryCode,
        },
        successCode: 200,
        errorToast: true,
      );

      if (response == null) {
        return {
          "success": false,
          "message": "No response from server",
          "data": null,
        };
      }

      final data = response.data;

      return {
        "success": data?['success'] == true,
        "message": data?['message'] ?? "OTP resent successfully",
        "data": data,
      };
    } catch (e) {
      return {
        "success": false,
        "message": e.toString(),
        "data": null,
      };
    }
  }

  /// Fetch logged-in user info
  Future<Map<String, dynamic>> fetchUserInfo() async {
    try {
      final token = await SecureStorageService.getToken();
      if (token == null || token.isEmpty) {
        return {
          "success": false,
          "message": "No token found",
        };
      }
      return {
        "success": true,
        "message": "Token retrieved successfully",
        "data": {"token": token},
      };
    } catch (e) {
      return {
        "success": false,
        "message": e.toString(),
      };
    }
  }
}
