import 'package:dio/dio.dart';
import 'package:loyaltyapp/models/points_model.dart';
import 'package:loyaltyapp/services/api_service.dart';
import 'package:loyaltyapp/services/common.dart';
import 'package:loyaltyapp/services/secure_storage_service.dart';

class PointsController {
  /// Fetch total loyalty points using a JWT token
  // Future<LoyaltyPoints?> fetchTotalLoyaltyPoints(String token) async {
  //   try {
  //     final response = await ApiService.getRequest(
  //       'Loyalty/total/totalLoyalty',
  //       headers: {
  //         'Authorization': 'Bearer $token',
  //       },
  //     );

  //     // Debug log
  //     print("Response data: ${response.data}");

  //     if (response.statusCode == 200) {
  //       return LoyaltyPoints.fromJson(response.data);
  //     } else {
  //       print('Error: Unexpected status code ${response.statusCode}');
  //       return null;
  //     }
  //   } on DioException catch (e) {
  //     print('Dio error: ${e.response?.data ?? e.message}');
  //     return null;
  //   } catch (e) {
  //     print('Unexpected error: $e');
  //     return null;
  //   }
  // }

  Future<LoyaltyPoints?> fetchTotalLoyaltyPoints() async {
  try {
    // Ensure token exists
    if (ApiService.bearerToken.isEmpty) {
      ApiService.bearerToken =
          Common.bearerToken ?? await SecureStorageService.getToken() ?? '';
    }

    if (ApiService.bearerToken.isEmpty) return null;

    final response = await ApiService.call(
      'Loyalty/total/totalLoyalty',
      ApiMethod.GET,
      authorized: true,
      successCode: 200,
      errorToast: true,
    );

    if (response == null) return null;

    // Debug log
    print("Response data: ${response.data}");

    if (response.statusCode == 200) {
      return LoyaltyPoints.fromJson(response.data);
    } else {
      print('Error: Unexpected status code ${response.statusCode}');
      return null;
    }
  } catch (e) {
    print('Unexpected error: $e');
    return null;
  }
}

}
