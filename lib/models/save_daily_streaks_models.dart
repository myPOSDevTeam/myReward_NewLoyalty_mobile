class SaveDailyStreakResponse {
  final bool success;
  final String? message;
  final SaveDailyStreakData? data;

  SaveDailyStreakResponse({
    required this.success,
    this.message,
    this.data,
  });

  factory SaveDailyStreakResponse.fromJson(Map<String, dynamic> json) {
    return SaveDailyStreakResponse(
      success: json["success"] ?? false,
      message: json["message"],
      data: json["data"] != null ? SaveDailyStreakData.fromJson(json["data"]) : null,
    );
  }
}

class SaveDailyStreakData {
  final String points;

  SaveDailyStreakData({
    required this.points,
  });

  factory SaveDailyStreakData.fromJson(Map<String, dynamic> json) {
    return SaveDailyStreakData(
      points: json["points"] ?? "0",
    );
  }
}
