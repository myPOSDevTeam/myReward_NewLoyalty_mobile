import 'package:loyaltyapp/models/save_daily_streaks_models.dart';
import 'package:loyaltyapp/services/api_service.dart';
import 'package:loyaltyapp/services/common.dart';
import 'package:loyaltyapp/services/secure_storage_service.dart';

class SaveDailyStreakController {
  // Future<SaveDailyStreakResponse?> saveDailyStreak(String points) async {
  //   try {
  //     final token = await SecureStorageService.getToken();
  //     if (token == null || token.isEmpty) return null;

  //     final response = await ApiService.postRequestWithAuth(
  //       "/Loyalty/saveDailyStreak",
  //       {"points": points},
  //       token: token,
  //     );

  //     return SaveDailyStreakResponse.fromJson(response.data);
  //   } catch (e) {
  //     print("Save daily streak API failed: $e");
  //     return null;
  //   }
  // }

  Future<SaveDailyStreakResponse?> saveDailyStreak(String points) async {
  try {
    // Ensure token is available
    if (ApiService.bearerToken.isEmpty) {
      ApiService.bearerToken =
          Common.bearerToken ?? '';
    }

    if (ApiService.bearerToken.isEmpty) {
      return null;
    }

    final response = await ApiService.call(
      "Loyalty/saveDailyStreak",
      ApiMethod.POST,
      data: {"points": points},
      authorized: true,
      successCode: 200,
      errorToast: true,
    );

    if (response == null) {
      return null;
    }

    return SaveDailyStreakResponse.fromJson(response.data);
  } catch (e) {
    print("Save daily streak API failed: $e");
    return null;
  }
}

}
