
import 'package:loyaltyapp/models/arrivals_models.dart';
import 'package:loyaltyapp/services/api_service.dart';

class ArrivalsController {
  // Fetch arrivals data
  // static Future<List<ArrivalData>> getArrivals() async {
  //   try {
  //     final response = await ApiService.getRequest(
  //       "Product",
  //       headers: {"Content-Type": "application/json"},
  //     );

  //     if (response.statusCode == 200) {
  //       final arrivalsResponse = ArrivalsResponse.fromJson(response.data);
  //       return arrivalsResponse.data;
  //     } else {
  //       throw Exception("Failed to load arrivals data");
  //     }
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  static Future<List<ArrivalData>> getArrivals() async {
  try {
    final response = await ApiService.call(
      "Product",
      ApiMethod.GET,
      authorized: true, // set to false if this endpoint is public
      successCode: 200,
      errorToast: true,
    );

    if (response == null) {
      throw Exception("No response from server");
    }

    if (response.statusCode == 200) {
      final arrivalsResponse = ArrivalsResponse.fromJson(response.data);
      return arrivalsResponse.data;
    } else {
      throw Exception("Failed to load arrivals data");
    }
  } catch (e) {
    rethrow;
  }
}


  // Create or update an arrival (POST example)
  // static Future<bool> createArrival(Map<String, dynamic> data) async {
  //   try {
  //     final response = await ApiService.postRequest("arrivals", data);
  //     return response.statusCode == 200;
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  static Future<bool> createArrival(Map<String, dynamic> data) async {
  try {
    final response = await ApiService.call(
      "arrivals",
      ApiMethod.POST,
      authorized: true, // change to false if not required
      data: data,
      successCode: 200,
      errorToast: true,
    );

    if (response == null) return false;
    return response.statusCode == 200;
  } catch (e) {
    rethrow;
  }
}

}
