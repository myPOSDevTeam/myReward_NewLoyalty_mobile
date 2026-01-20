// lib/models/points_models.dart

class LoyaltyPoints {
  final bool success;
  final String message;
  final LoyaltyData data;
  final bool isError;

  LoyaltyPoints({
    required this.success,
    required this.message,
    required this.data,
    required this.isError,
  });

  factory LoyaltyPoints.fromJson(Map<String, dynamic> json) {
    return LoyaltyPoints(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: LoyaltyData.fromJson(json['data'] ?? {}),
      isError: json['isError'] ?? false,
    );
  }
}

class LoyaltyData {
  final String? loyaltyCusCode;
  final String? loyaltyCusName;
  final String? loyaltyStatus;
  final String? loyaltyGroup;
  final int loyaltyTotalPoints;

  LoyaltyData({
    this.loyaltyCusCode,
    this.loyaltyCusName,
    this.loyaltyStatus,
    this.loyaltyGroup,
    required this.loyaltyTotalPoints,
  });

  factory LoyaltyData.fromJson(Map<String, dynamic> json) {
    return LoyaltyData(
      loyaltyCusCode: json['loyaltyCusCode'],
      loyaltyCusName: json['loyaltyCusName'],
      loyaltyStatus: json['loyaltyStatus'],
      loyaltyGroup: json['loyaltyGroup'],
      loyaltyTotalPoints: json['loyaltyTotalPoints'] ?? 0,
    );
  }
}
