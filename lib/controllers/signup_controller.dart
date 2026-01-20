import 'package:dio/dio.dart';
import 'package:loyaltyapp/models/signup_model.dart';
import 'package:loyaltyapp/services/api_service.dart';

class SignupController {
  // Future<SignupResponse> signup(SignupRequest request) async {
  //   try {
  //     final Response response = await ApiService.postRequest(
  //       "Auth/signup",
  //       request.toJson(),
  //     );

  //     print(request.toJson());

  //     if (response.statusCode == 200) {
  //       return SignupResponse.fromJson(response.data);
  //     } else {
  //       throw Exception("Signup failed with status: ${response.statusCode}");
  //     }
  //   } catch (e) {
  //     throw Exception("Signup failed: $e");
  //   }
  // }

  Future<SignupResponse> signup(SignupRequest request) async {
  try {
    final response = await ApiService.call(
      "Auth/signup",
      ApiMethod.POST,
      data: request.toJson(),
      authorized: false, // signup does not require token
      successCode: 200,
      errorToast: true,
    );

    print("Signup Request: ${request.toJson()}");

    if (response == null) {
      throw Exception("No response from server");
    }

    if (response.statusCode == 200) {
      return SignupResponse.fromJson(response.data);
    } else {
      throw Exception(
        response.data?['message'] ??
            "Signup failed with status: ${response.statusCode}",
      );
    }
  } catch (e) {
    throw Exception("Signup failed: $e");
  }
}

}
