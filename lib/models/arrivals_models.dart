class ArrivalsResponse {
  final bool success;
  final String message;
  final List<ArrivalData> data;

  ArrivalsResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ArrivalsResponse.fromJson(Map<String, dynamic> json) {
    return ArrivalsResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>?)
              ?.map((item) => ArrivalData.fromJson(item))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() => {
        'success': success,
        'message': message,
        'data': data.map((e) => e.toJson()).toList(),
      };
}

class ArrivalData {
  final String loginUser;
  final String menuCode;
  final String loginLocation;
  final String productCode;
  final String productDescription;
  final double productSell;
  final AuditInfo auditInfo;

  ArrivalData({
    required this.loginUser,
    required this.menuCode,
    required this.loginLocation,
    required this.productCode,
    required this.productDescription,
    required this.productSell,
    required this.auditInfo,
  });

  factory ArrivalData.fromJson(Map<String, dynamic> json) {
    return ArrivalData(
      loginUser: json['loginUser'] ?? '',
      menuCode: json['menuCode'] ?? '',
      loginLocation: json['loginLocation'] ?? '',
      productCode: json['productCode'] ?? '',
      productDescription: json['productDescription'] ?? '',
      productSell: (json['productSell'] ?? 0).toDouble(),
      auditInfo: AuditInfo.fromJson(json['auditInfo'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() => {
        'loginUser': loginUser,
        'menuCode': menuCode,
        'loginLocation': loginLocation,
        'productCode': productCode,
        'productDescription': productDescription,
        'productSell': productSell,
        'auditInfo': auditInfo.toJson(),
      };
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
      modifiedBy: json['modifiedBy'] ?? '',
      modifiedDate: json['modifiedDate'] != null
          ? DateTime.tryParse(json['modifiedDate'])
          : null,
      createdBy: json['createdBy'] ?? '',
      createdDate: json['createdDate'] != null
          ? DateTime.tryParse(json['createdDate'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'modifiedBy': modifiedBy,
        'modifiedDate': modifiedDate?.toIso8601String(),
        'createdBy': createdBy,
        'createdDate': createdDate?.toIso8601String(),
      };
}
