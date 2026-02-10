import 'package:loyaltyapp/models/history_models.dart';
import 'package:loyaltyapp/services/api_service.dart';

class HistoryController {
  // Future<LoyaltyHistoryResponse> fetchLoyaltyHistory({
  //   required int pageNumber,
  //   required int pageSize,
  // }) async {
  //   try {
  //     final response = await ApiService.getRequest(
  //       "Transaction/loyaltyPointsHistory",
  //       params: {
  //         "pageNumber": pageNumber,
  //         "pageSize": pageSize,
  //       },
  //       headers: const {},
  //     );

  //     if (response.statusCode == 200) {
  //       return LoyaltyHistoryResponse.fromJson(response.data);
  //     } else {
  //       throw Exception(
  //           "Failed to load loyalty history (status: ${response.statusCode})");
  //     }
  //   } catch (e) {
  //     throw Exception("Error fetching loyalty history: $e");
  //   }
  // }

  Future<LoyaltyHistoryResponse> fetchLoyaltyHistory({
    required int pageNumber,
    required int pageSize,
  }) async {
    try {
      final response = await ApiService.call(
        "Transaction/loyaltyPointsHistory?pageNumber=$pageNumber&pageSize=$pageSize",
        ApiMethod.GET,
        authorized: true, // set to false if endpoint is public
        successCode: 200,
        errorToast: true,
        // Query params are handled by adding to the endpoint
        // since ApiService.call() doesn't support params directly
        // (you can modify ApiService if needed)
        // For now we append params manually:
        // data: {
        //   "pageNumber": pageNumber,
        //   "pageSize": pageSize,
        // },
      );

      if (response == null) {
        throw Exception("No response from server");
      }

      if (response.statusCode == 200) {
        return LoyaltyHistoryResponse.fromJson(response.data);
      } else {
        throw Exception(
          "Failed to load loyalty history (status: ${response.statusCode})",
        );
      }
    } catch (e) {
      throw Exception("Error fetching loyalty history: $e");
    }
  }
}
