class DailyCheckInResponse {
  final bool success;
  final String message;
  final List<DailyCheckInData>? data;
  final String? rawString; // for error case

  DailyCheckInResponse({
    required this.success,
    required this.message,
    this.data,
    this.rawString,
  });

  factory DailyCheckInResponse.fromJson(Map<String, dynamic> json) {
    // CASE 1: API returns proper list
    if (json["data"] is List) {
      return DailyCheckInResponse(
        success: json["success"] ?? false,
        message: json["message"] ?? "",
        data: (json["data"] as List)
            .map((e) => DailyCheckInData.fromJson(e))
            .toList(),
      );
    }

    // CASE 2: Bad request with string
    return DailyCheckInResponse(
      success: json["success"] ?? false,
      message: json["message"] ?? "",
      rawString: json["data"]?.toString(),
      data: null,
    );
  }
}

class DailyCheckInData {
  final String loginUser;
  final String menuCode;
  final String loginLocation;
  final String dayCode;
  final String dayName;
  final int dayDisplayPoint;
  final int dayActualPoint;
  final AuditInfo auditInfo;
   bool? isClaimed = false; // default value

  DailyCheckInData({
    required this.loginUser,
    required this.menuCode,
    required this.loginLocation,
    required this.dayCode,
    required this.dayName,
    required this.dayDisplayPoint,
    required this.dayActualPoint,
    required this.auditInfo,
    this.isClaimed
  });

  factory DailyCheckInData.fromJson(Map<String, dynamic> json) {
    return DailyCheckInData(
      loginUser: json["loginUser"] ?? "",
      menuCode: json["menuCode"] ?? "",
      loginLocation: json["loginLocation"] ?? "",
      dayCode: json["dayCode"] ?? "",
      dayName: json["dayName"] ?? "",
      dayDisplayPoint: json["dayDisplayPoint"] ?? 0,
      dayActualPoint: json["dayActualPoint"] ?? 0,
      auditInfo: AuditInfo.fromJson(json["auditInfo"] ?? {}),
    );
  }
}

class AuditInfo {
  final String modifiedBy;
  final DateTime? modifiedDate;
  final String createdBy;
  final DateTime? createdDate;

  AuditInfo({
    required this.modifiedBy,
    required this.modifiedDate,
    required this.createdBy,
    required this.createdDate,
  });

  factory AuditInfo.fromJson(Map<String, dynamic> json) {
    return AuditInfo(
      modifiedBy: json["modifiedBy"] ?? "",
      modifiedDate: json["modifiedDate"] != null
          ? DateTime.tryParse(json["modifiedDate"])
          : null,
      createdBy: json["createdBy"] ?? "",
      createdDate: json["createdDate"] != null
          ? DateTime.tryParse(json["createdDate"])
          : null,
    );
  }
}
