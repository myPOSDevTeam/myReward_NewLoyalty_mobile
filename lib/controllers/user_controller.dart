// import 'package:loyaltyapp/models/user_models.dart';
// import 'package:loyaltyapp/services/api_service.dart';

// class UserController {
//   // Fetch user details
//   Future<UserProfile?> getUserDetails() async {
//     final res = await ApiService.getRequest("auth/user", headers: {});
//     if (res.statusCode == 200) {
//       final result = UserProfileResult.fromJson(res.data);
//       if (result.success == true && result.user != null) {
//         return result.user;
//       } else {
//         throw Exception(result.message ?? "Unknown error");
//       }
//     } else {
//       throw Exception("Failed to fetch user details");
//     }
//   }

//   // Update user details - send full object including 'code'
//   Future<bool> updateUserDetails(UserProfile user) async {
//     final body = {
//       "code": user.code ?? "",
//       "title": user.title ?? "",
//       "firstName": user.firstName ?? "",
//       "lastName": user.lastName ?? "",
//       "fullName": "${user.firstName ?? ''} ${user.lastName ?? ''}".trim(),
//       "loyaltyGroup": user.loyaltyGroup ?? "",
//       "group": user.group ?? "",
//       "nic": user.nic ?? "",
//       "gender": user.gender ?? "",
//       "dob": user.dob?.toIso8601String().split('T').first ?? "",
//       "status": user.status == 'True' ? '1':'0',
//       "mobile1": user.mobile1 ?? "",
//       "phone1": user.phone1 ?? "",
//       "email": user.email ?? "",
//     };
//     print(body);

//     final res = await ApiService.postRequestWithAuth("Customer", body);

//     if (res.statusCode == 200 && res.data['success'] == true) {
//       return true;
//     } else {
//       throw Exception(res.data['message'] ?? "Failed to update user");
//     }
//   }
// }

import 'package:dio/dio.dart';
import 'package:loyaltyapp/models/image-models.dart';
import 'package:loyaltyapp/models/user_models.dart';
import 'package:loyaltyapp/services/api_service.dart';
import 'package:loyaltyapp/services/common.dart';
import 'package:loyaltyapp/services/secure_storage_service.dart';

class UserController {
  /// Fetch user details from API
  Future<UserProfile?> getUserDetails() async {
    // Get token from memory or secure storage
    String? token;
    if (Common.bearerToken != null && Common.bearerToken!.isNotEmpty) {
      token = Common.bearerToken;
    } else {
      token = await SecureStorageService.getToken();
    }

    if (token == null || token.isEmpty) {
      throw Exception("User not logged in");
    }

    final res = await ApiService.call(
      // "auth/user",
      // headers: {"Authorization": "Bearer $token"},
      'auth/user',
      ApiMethod.GET,
      authorized: true,
    );

    if (res?.statusCode == 200) {
      final result = UserProfileResult.fromJson(res?.data);

      // ✅ Null-safe check for success
      if (result.success == true && result.user != null) {
        return result.user;
      } else {
        throw Exception(result.message ?? "Unknown error");
      }
    } else {
      throw Exception("Failed to fetch user details");
    }
  }

  /// Update user details - send full object including 'code'
  // Future<bool> updateUserDetails(UserProfile user) async {
  //   // Get token
  //   String? token;
  //   if (Common.bearerToken != null && Common.bearerToken!.isNotEmpty) {
  //     token = Common.bearerToken;
  //   } else {
  //     token = await SecureStorageService.getToken();
  //   }

  //   if (token == null || token.isEmpty) {
  //     throw Exception("User not logged in");
  //   }

  //   final body = {
  //     "code": user.code ?? "",
  //     "title": user.title ?? "",
  //     "firstName": user.firstName ?? "",
  //     "lastName": user.lastName ?? "",
  //     // "fullName": "${user.firstName ?? ''} ${user.lastName ?? ''}".trim(),
  //     "fullName": user.fullName ?? "",
  //     "loyaltyGroup": user.loyaltyGroup ?? "",
  //     "group": user.group ?? "",
  //     "nic": user.nic ?? "",
  //     "gender": user.gender ?? "",
  //     "dob": user.dob?.toIso8601String().split('T').first ?? "",
  //     "status": user.status == 'True' ? '1' : '0',
  //     "mobile1": user.mobile1 ?? "",
  //     "phone1": user.phone1 ?? "",
  //     "email": user.email ?? "",
  //   };

  //   print("Updating user details: $body");

  //   // ✅ Pass token for authorization
  //   final res = await ApiService.postRequestWithAuth(
  //     "Customer",
  //     body,
  //     token: token,
  //   );

  //   if (res.statusCode == 200 && res.data['success'] == true) {
  //     return true;
  //   } else {
  //     throw Exception(res.data['message'] ?? "Failed to update user");
  //   }
  // }

  Future<bool> updateUserDetails(UserProfile user) async {
    // Ensure token exists
    if (ApiService.bearerToken.isEmpty) {
      ApiService.bearerToken =
          Common.bearerToken ?? await SecureStorageService.getToken() ?? '';
    }

    if (ApiService.bearerToken.isEmpty) {
      throw Exception("User not logged in");
    }

    final Map<String, dynamic> body = {
      "code": user.code ?? "",
      "title": user.title ?? "",
      "firstName": user.firstName ?? "",
      "lastName": user.lastName ?? "",
      // "fullName": user.fullName ?? "",
      "fullName": "",
      //"${user.firstName ?? ''} ${user.lastName ?? ''}".trim(),
      "loyaltyGroup": user.loyaltyGroup ?? "",
      "group": user.group ?? "",
      "nic": user.nic ?? "",
      "gender": user.gender ?? "",
      "dob": user.dob?.toIso8601String().split('T').first ?? "",
      "status": true,
      //user.status == 'True' ? '1' : '0',
      "mobile1": user.mobile1 ?? "",
      "phone1": user.phone1 ?? "",
      "email": user.email ?? "",
    };

    print("Updating user details: $body");

    final response = await ApiService.call(
      "Customer",
      ApiMethod.POST,
      data: body,
      authorized: true,
      successCode: 200,
      errorToast: true,
    );

    if (response == null) {
      throw Exception("No response from server");
    }

    if (response.statusCode == 200 && response.data?['success'] == true) {
      return true;
    } else {
      throw Exception(
        response.data?['message'] ?? "Failed to update user",
      );
    }
  }

  Future<ImageUploadResponse?> uploadProfilePicture(
      {String? imagePath, String? customerCode}) async {
    var image = await MultipartFile.fromFile(imagePath ?? "");

    final res = await ApiService.call(
      "Image/upload-image",
      ApiMethod.POST,
      formData: FormData.fromMap({
        "customerCode": customerCode,
        "file": image,
      }),
      authorized: true,
      successCode: 200,
      errorToast: true,
    );

    if (res == null) {
      throw Exception("No response from server");
    }

    if (res.statusCode == 200 && res.data['success'] == true) {
      return ImageUploadResponse.fromJson(res.data);
    } else {
      throw Exception(
          res.data['message'] ?? "Failed to upload profile picture");
    }
  }
}
