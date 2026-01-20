// lib/models/history_models.dart
import 'dart:convert';

class LoyaltyHistoryResponse {
  final bool success;
  final String message;
  final List<LoyaltyHistoryData> data;
  final bool isError;

  LoyaltyHistoryResponse({
    required this.success,
    required this.message,
    required this.data,
    required this.isError,
  });

  factory LoyaltyHistoryResponse.fromJson(Map<String, dynamic> json) {
    return LoyaltyHistoryResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>?)
              ?.map((item) => LoyaltyHistoryData.fromJson(item))
              .toList() ??
          [],
      isError: json['isError'] ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'success': success,
        'message': message,
        'data': data.map((x) => x.toJson()).toList(),
        'isError': isError,
      };

  static LoyaltyHistoryResponse fromRawJson(String str) =>
      LoyaltyHistoryResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());
}

class LoyaltyHistoryData {
  final String loyaltyPointsLocCode;
  final String loyaltyPointsDescription;
  final String loyaltyPointsInvNo;
  final String loyaltyPointsDate;
  final String loyaltyCusCode;
  final String loyaltyCusName;
  final double loyaltyPointsAdded;
  final double loyaltyPointsDeducted;

  LoyaltyHistoryData({
    required this.loyaltyPointsLocCode,
    required this.loyaltyPointsDescription,
    required this.loyaltyPointsInvNo,
    required this.loyaltyPointsDate,
    required this.loyaltyCusCode,
    required this.loyaltyCusName,
    required this.loyaltyPointsAdded,
    required this.loyaltyPointsDeducted,
  });

  factory LoyaltyHistoryData.fromJson(Map<String, dynamic> json) {
    return LoyaltyHistoryData(
      loyaltyPointsLocCode: json['loyaltyPointsLocCode'] ?? '',
      loyaltyPointsDescription: json['loyaltyPointsDescription'] ?? '',
      loyaltyPointsInvNo: json['loyaltyPointsInvNo'] ?? '',
      loyaltyPointsDate: json['loyaltyPointsDate'] ?? '',
      loyaltyCusCode: json['loyaltyCusCode'] ?? '',
      loyaltyCusName: json['loyaltyCusName'] ?? '',
      loyaltyPointsAdded:
          (json['loyaltyPointsAdded'] ?? 0).toDouble(),
      loyaltyPointsDeducted:
          (json['loyaltyPointsDeducted'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
        'loyaltyPointsLocCode': loyaltyPointsLocCode,
        'loyaltyPointsDescription': loyaltyPointsDescription,
        'loyaltyPointsInvNo': loyaltyPointsInvNo,
        'loyaltyPointsDate': loyaltyPointsDate,
        'loyaltyCusCode': loyaltyCusCode,
        'loyaltyCusName': loyaltyCusName,
        'loyaltyPointsAdded': loyaltyPointsAdded,
        'loyaltyPointsDeducted': loyaltyPointsDeducted,
      };
}
