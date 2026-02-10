class PromotionResponse {
  final bool success;
  final String message;
  final List<PromotionData> data;
  final bool isError;

  PromotionResponse({
    required this.success,
    required this.message,
    required this.data,
    required this.isError
  });

  factory PromotionResponse.fromJson(Map<String, dynamic> json) {
    return PromotionResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>? ?? [])
          .map((e) => PromotionData.fromJson(e))
          .toList(),
      isError: json['isError'] ?? false,
    );
  }
}

class PromotionData {
  final AuditInfo? auditInfo;
  final String? promotionCode;
  final String? promotionDescription;
  final String? promotionStartDate;
  final String? promotionEndDate;
  final String? promotionNarration;
  final String? promotionGroup;
  final String? promotionCusGroup;
  final String? loginUser;
  final String? menuCode;
  final String? loginLocation;

  PromotionData({
    this.auditInfo,
    this.promotionCode,
    this.promotionDescription,
    this.promotionStartDate,
    this.promotionEndDate,
    this.promotionNarration,
    this.promotionGroup,
    this.promotionCusGroup,
    this.loginUser,
    this.menuCode,
    this.loginLocation,
  });

  factory PromotionData.fromJson(Map<String, dynamic> json) {
    return PromotionData(
      auditInfo: json['auditInfo'] != null
          ? AuditInfo.fromJson(json['auditInfo'])
          : null,
      promotionCode: json['promotionCode'],
      promotionDescription: json['promotionDescription'],
      promotionStartDate: json['promotionStartDate'],
      promotionEndDate: json['promotionEndDate'],
      promotionNarration: json['promotionNarration'],
      promotionGroup: json['promotionGroup'],
      promotionCusGroup: json['promotionCusGroup'],
      loginUser: json['loginUser'],
      menuCode: json['menuCode'],
      loginLocation: json['loginLocation'],
    );
  }
}

class AuditInfo {
  final String? createdBy;
  final String? createdDate;
  final String? updatedBy;
  final String? updatedDate;

  AuditInfo({
    this.createdBy,
    this.createdDate,
    this.updatedBy,
    this.updatedDate,
  });

  factory AuditInfo.fromJson(Map<String, dynamic> json) {
    return AuditInfo(
      createdBy: json['createdBy'],
      createdDate: json['createdDate'],
      updatedBy: json['updatedBy'],
      updatedDate: json['updatedDate'],
    );
  }
}
