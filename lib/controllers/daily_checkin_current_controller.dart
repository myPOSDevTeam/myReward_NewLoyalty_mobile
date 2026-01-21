

import 'package:loyaltyapp/models/daily_checkin_current_models.dart';
import 'package:loyaltyapp/services/api_service.dart';
import 'package:loyaltyapp/services/common.dart';
import 'package:loyaltyapp/services/secure_storage_service.dart';

class DailyStreakController {
  /// Fetch current daily streak for the user
  // Future<DailyStreakResponse?> getDailyStreak() async {
  //   try {
  //     final token = await SecureStorageService.getToken();
  //     if (token == null || token.isEmpty) return null;

  //     final response = await ApiService.postRequestWithAuth(
  //       "/Loyalty/getDailyStreak",
  //       {},
  //        // empty body
  //       token: token,
  //     );

  //     return DailyStreakResponse.fromJson(response.data);
  //   } catch (e) {
  //     print("Daily streak API failed: $e");
  //     return null;
  //   }
  // }


  Future<DailyStreakResponse?> getDailyStreak() async {
  try {
    // Ensure token exists
    if (ApiService.bearerToken.isEmpty) {
      ApiService.bearerToken =
          Common.bearerToken ?? '';
    }

    if (ApiService.bearerToken.isEmpty) {
      return null;
    }

    final response = await ApiService.call(
      "Loyalty/getDailyStreak",
      ApiMethod.POST,
      data: {}, // empty body
      authorized: true,
      successCode: 200,
      errorToast: true,
    );

    if (response == null) return null;

    return DailyStreakResponse.fromJson(response.data);
  } catch (e) {
    print("Daily streak API failed: $e");
    return null;
  }
}


  // Check if today's streak is already claimed
  bool isTodayClaimed(DailyStreakData data) {
    return data.isClaimed == "1";
  }

  // Current streak count
  int getStreakCount(DailyStreakData data) {
    return int.tryParse(data.totalAttempt) ?? 0;
  }


  int getUnlockedDayIndex(String lastDate, int totalAttempt) {
    final last = DateTime.parse(lastDate);
    final now = DateTime.now();

    final lastDay = DateTime(last.year, last.month, last.day);
    final today = DateTime(now.year, now.month, now.day);

    final diffDays = today.difference(lastDay).inDays;

    // ❌ Already claimed today → all locked
    if (diffDays == 0) return -1;

    // ❌ Missed a day → RESET streak
    if (diffDays > 1) return 0;

    // ✅ Claimed yesterday → unlock next streak day
    return totalAttempt % 7;
  }
  
  // Total points earned
  int getTotalPoints(DailyStreakData data) {
    return int.tryParse(data.totalPoints) ?? 0;
  }
}
