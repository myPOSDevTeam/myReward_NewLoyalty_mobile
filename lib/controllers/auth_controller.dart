import '../services/api_service.dart';

class AuthController {
  // Future<Map<String, dynamic>> sendOtp(String countryCode, String mobileNumber) async {
  //   try {
  //     final fullPhone = "$countryCode$mobileNumber";

  //     final response = await ApiService.postRequest("Auth/login", {
  //       "mobileNumber": mobileNumber,
  //       "countryCode": countryCode,
  //     });

  //     final data = response.data;
  //     return {
  //       "success": data['success'] == true,
  //       "data": data,
  //       "message": data['message'] ?? "OTP sent successfully",
  //     };
  //   } catch (e) {
  //     return {
  //       "success": false,
  //       "message": e.toString(),
  //     };
  //   }
  // }

  Future<Map<String, dynamic>> sendOtp(
  String countryCode,
  String mobileNumber,
) async {
  try {
    final response = await ApiService.call(
      "Auth/login",
      ApiMethod.POST,
      authorized: false, // OTP send doesn't need auth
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

    final data = response. data;

    return {
      "success": data?['success'] == true,
      "data": data,
      "message": data?['message'] ?? "OTP sent successfully",
    };
  } catch (e) {
    return {
      "success": false,
      "message": e.toString(),
      "data": null,
    };
  }
}

}

