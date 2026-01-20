import 'package:loyaltyapp/models/signup_otp_model.dart';
import 'package:loyaltyapp/services/api_service.dart';
import 'package:loyaltyapp/services/common.dart';
import 'package:loyaltyapp/services/secure_storage_service.dart';

class SignupOtpController {
  // Future<SignupOtpVerificationResponse> verifySignupOtp(
  //     SignupOtpVerificationRequest request) async {
  //   try {
  //     final response = await ApiService.postRequest(
  //       "Auth/validate-signup-otp",
  //       request.toJson(),
  //     );

  //     print("ChallengeId: ${request.challengeId}, OTP: ${request.enteredOtp}");
  //     print("Response: ${response.data}");

  //     if (response.statusCode == 200 && response.data["success"] == true) {
  //       // Save token if returned by API
  //       ("Token: ${response.data["data"]["token"]}");
  //       Common.bearerToken = response.data["data"]["token"];
  //       await SecureStorageService.saveToken(response.data["data"]["token"]);

  //       return SignupOtpVerificationResponse.fromJson(response.data);
  //     } else {
  //       throw Exception(
  //           response.data['message'] ?? "Signup OTP verification failed");
  //     }
  //   } catch (e) {
  //     throw Exception("Signup OTP verification failed: $e");
  //   }
  // }

  Future<SignupOtpVerificationResponse> verifySignupOtp(
  SignupOtpVerificationRequest request,
) async {
  try {
    final response = await ApiService.call(
      "Auth/validate-signup-otp",
      ApiMethod.POST,
      data: request.toJson(),
      authorized: false, // signup OTP does not need auth
      successCode: 200,
      errorToast: true,
    );

    print(
        "ChallengeId: ${request.challengeId}, OTP: ${request.enteredOtp}");
    print("Response: ${response?.data}");

    if (response == null) {
      throw Exception("No response from server");
    }

    if (response.statusCode == 200 && response.data?["success"] == true) {
      final String token = response.data["data"]?["token"] ?? '';

      if (token.isNotEmpty) {
        // Save token centrally
        ApiService.bearerToken = token;
        Common.bearerToken = token;
        await SecureStorageService.saveToken(token);
      }

      return SignupOtpVerificationResponse.fromJson(response.data);
    } else {
      throw Exception(
        response.data?['message'] ?? "Signup OTP verification failed",
      );
    }
  } catch (e) {
    throw Exception("Signup OTP verification failed: $e");
  }
}

}
