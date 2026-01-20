
import 'package:loyaltyapp/models/daily_checkin_models.dart';
import 'package:loyaltyapp/services/api_service.dart';

class DailyCheckInController {

  // Future<DailyCheckInResponse?> getDailyCheckInPoints() async {
  //   try {
  //     final response = await ApiService.getRequest(
  //       "/Loyalty/dayPoints",
  //       headers: {}, 
  //     );

  //     return DailyCheckInResponse.fromJson(response.data);

  //   } catch (e) {
  //     print("Daily streak API failed: $e");
  //     return null;
  //   }
  // }

  Future<DailyCheckInResponse?> getDailyCheckInPoints() async {
  try {
    final response = await ApiService.call(
      "Loyalty/dayPoints",
      ApiMethod.GET,
      authorized: true, // set to false if this endpoint is public
      successCode: 200,
      errorToast: true,
    );

    if (response == null) return null;

    return DailyCheckInResponse.fromJson(response.data);
  } catch (e) {
    print("Daily check-in API failed: $e");
    return null;
  }
}


  /// Returns which day user is on (0-6)
  int getCurrentDay(List<DailyCheckInData>? data) {
    if (data == null || data.isEmpty) return 0;
    int completedDays = data.where((e) => e.dayActualPoint > 0).length;

    if (completedDays >= 7) return 0; // reset week

    return completedDays;
  }
}
