import 'package:dio/dio.dart';
import 'package:loyaltyapp/models/location_models.dart';
import 'package:loyaltyapp/services/api_service.dart';

class LocationController {
  // Fetch all locations
  // static Future<List<LocationModel>> fetchLocations() async {
  //   try {
  //     final response = await ApiService.getRequest(
  //       "Location",
  //       headers: {"Content-Type": "application/json"},
  //     );

  //     if (response.statusCode == 200 && response.data['success'] == true) {
  //       final List data = response.data['data'];
  //       return data.map((item) => LocationModel.fromJson(item)).toList();
  //     } else {
  //       throw Exception(response.data['message'] ?? "Failed to load locations");
  //     }
  //   } on DioException catch (e) {
  //     throw Exception("Dio error: ${e.message}");
  //   } catch (e) {
  //     throw Exception("Error fetching locations: $e");
  //   }
  // }

  static Future<List<LocationModel>> fetchLocations() async {
  try {
    final response = await ApiService.call(
      "Location",
      ApiMethod.GET,
      authorized: true, // set to false if no auth required
      successCode: 200,
      errorToast: true,
    );

    if (response == null) {
      throw Exception("No response from server");
    }

    if (response.statusCode == 200 && response.data['success'] == true) {
      final List data = response.data['data'];
      return data.map((item) => LocationModel.fromJson(item)).toList();
    } else {
      throw Exception(
        response.data['message'] ?? "Failed to load locations",
      );
    }
  } catch (e) {
    throw Exception("Error fetching locations: $e");
  }
}

}
