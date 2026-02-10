import 'package:loyaltyapp/models/membership_model.dart';
import 'package:loyaltyapp/models/rewards_category.dart';
import 'package:loyaltyapp/services/api_service.dart';

class MembershipController {
  static Future<MembershipResult> fetchMembershipDetails() async {
    try {
      final response = await ApiService.call(
        "Loyalty/membership",
        ApiMethod.GET,
        authorized: true,
        successCode: 200,
        errorToast: true,
      );

      if (response == null) {
        throw Exception("No response from server");
      }

      if (response.statusCode == 200 && response.data['success'] == true) {
        return MembershipResult.fromJson(response.data);
      } else {
        throw Exception(
          response.data['message'] ?? "Failed to load membership details",
        );
      }
    } catch (e) {
      throw Exception("Error fetching membership details: $e");
    }
  }



  Future<RewardResponse?> fetchRewardsCategories() async {
    final response = await ApiService.call(
      "Loyalty/rewards_category_details",
      ApiMethod.GET,
      authorized: true,
      successCode: 200,
      errorToast: true,
    );

    if (response == null) {
      throw Exception("No response from server");
    }
    if (response.statusCode == 200 && response.data['success'] == true) {
      return RewardResponse.fromJson(response.data);
    } else {
      throw Exception(
        response.data['message'] ?? "Failed to load rewards categories",
      );
    }
  }
}
