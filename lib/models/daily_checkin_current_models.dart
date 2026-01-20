class DailyStreakResponse {
  final bool success;
  final String? message;
  final DailyStreakData? data;

  DailyStreakResponse({
    required this.success,
    this.message,
    this.data,
  });

  factory DailyStreakResponse.fromJson(Map<String, dynamic> json) {
    return DailyStreakResponse(
      success: json["success"] ?? false,
      message: json["message"],
      data: json["data"] != null ? DailyStreakData.fromJson(json["data"]) : null,
    );
  }
}

class DailyStreakData {
  final String loginUser;
  final String menuCode;
  final String loginLocation;
  final String code;
  final String customerID;
  final String customerName;
  final String lastDate;
  final String totalPoints;
  final String totalAttempt;
  final String isClaimed;
  final List<DailyStreakEntry> dailyStreaks;

  DailyStreakData({
    required this.loginUser,
    required this.menuCode,
    required this.loginLocation,
    required this.code,
    required this.customerID,
    required this.customerName,
    required this.lastDate,
    required this.totalPoints,
    required this.totalAttempt,
    required this.isClaimed,
    required this.dailyStreaks,
  });

  factory DailyStreakData.fromJson(Map<String, dynamic> json) {
    return DailyStreakData(
      loginUser: json["loginUser"] ?? "",
      menuCode: json["menuCode"] ?? "",
      loginLocation: json["loginLocation"] ?? "",
      code: json["code"] ?? "",
      customerID: json["customerID"] ?? "",
      customerName: json["customerName"] ?? "",
      lastDate: json["lastDate"] ?? "",
      totalPoints: json["totalPoints"] ?? "0",
      totalAttempt: json["totalAttempt"] ?? "0",
      isClaimed: json["isClaimed"] ?? "0",
      dailyStreaks: (json["dailyStreaks"] as List<dynamic>? ?? [])
          .map((e) => DailyStreakEntry.fromJson(e))
          .toList(),
    );
  }
}

class DailyStreakEntry {
  final String date;
  final String points;
  final String attempts;

  DailyStreakEntry({
    required this.date,
    required this.points,
    required this.attempts,
  });

  factory DailyStreakEntry.fromJson(Map<String, dynamic> json) {
    return DailyStreakEntry(
      date: json["date"] ?? "",
      points: json["points"] ?? "0",
      attempts: json["attempts"] ?? "0",
    );
  }
}
