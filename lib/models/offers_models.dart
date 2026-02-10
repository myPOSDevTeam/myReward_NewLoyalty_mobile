// class offers {
//   bool? success;
//   String? message;
//   List<PromotionData>? data;
//   bool? isError;

//   offers({this.success, this.message, this.data, this.isError});

//   offers.fromJson(Map<String, dynamic> json) {
//     success = json['success'];
//     message = json['message'];
//     isError = json['isError'];
//     if (json['data'] != null) {
//       data = <PromotionData>[];
//       json['data'].forEach((v) {
//         data!.add(PromotionData.fromJson(v));
//       });
//     }
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> map = <String, dynamic>{};
//     map['success'] = success;
//     map['message'] = message;
//     map['isError'] = isError;
//     if (data != null) {
//       map['data'] = data!.map((v) => v.toJson()).toList();
//     }
//     return map;
//   }
// }

// class PromotionData {
//   AuditInfo? auditInfo;
//   String? promotionCode;
//   String? promotionDescription;
//   String? promotionStartDate;
//   String? promotionEndDate;
//   String? promotionNarration;
//   String? promotionGroup;
//   String? promotionCusGroup;
//   String? promotionCusDescription;
//   String? promotionCusCode;
//   String? promotionCusName;
//   String? loginUser;
//   String? menuCode;
//   String? loginLocation;

//   PromotionData({
//     this.auditInfo,
//     this.promotionCode,
//     this.promotionDescription,
//     this.promotionStartDate,
//     this.promotionEndDate,
//     this.promotionNarration,
//     this.promotionGroup,
//     this.promotionCusGroup,
//     this.promotionCusDescription,
//     this.promotionCusCode,
//     this.promotionCusName,
//     this.loginUser,
//     this.menuCode,
//     this.loginLocation,
//   });

//   PromotionData.fromJson(Map<String, dynamic> json) {
//     auditInfo = json['auditInfo'] != null
//         ? AuditInfo.fromJson(json['auditInfo'])
//         : null;
//     promotionCode = json['promotionCode'];
//     promotionDescription = json['promotionDescription'];
//     promotionStartDate = json['promotionStartDate'];
//     promotionEndDate = json['promotionEndDate'];
//     promotionNarration = json['promotionNarration'];
//     promotionGroup = json['promotionGroup'];
//     promotionCusGroup = json['promotionCusGroup'];
//     promotionCusDescription = json['promotionCusDescription'];
//     promotionCusCode = json['promotionCusCode'];
//     promotionCusName = json['promotionCusName'];
//     loginUser = json['loginUser'];
//     menuCode = json['menuCode'];
//     loginLocation = json['loginLocation'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> map = <String, dynamic>{};
//     if (auditInfo != null) {
//       map['auditInfo'] = auditInfo!.toJson();
//     }
//     map['promotionCode'] = promotionCode;
//     map['promotionDescription'] = promotionDescription;
//     map['promotionStartDate'] = promotionStartDate;
//     map['promotionEndDate'] = promotionEndDate;
//     map['promotionNarration'] = promotionNarration;
//     map['promotionGroup'] = promotionGroup;
//     map['promotionCusGroup'] = promotionCusGroup;
//     map['promotionCusDescription'] = promotionCusDescription;
//     map['promotionCusCode'] = promotionCusCode;
//     map['promotionCusName'] = promotionCusName;
//     map['loginUser'] = loginUser;
//     map['menuCode'] = menuCode;
//     map['loginLocation'] = loginLocation;
//     return map;
//   }
// }

// class AuditInfo {
//   String? modifiedBy;
//   String? modifiedDate;
//   String? createdBy;
//   String? createdDate;

//   AuditInfo({this.modifiedBy, this.modifiedDate, this.createdBy, this.createdDate});

//   AuditInfo.fromJson(Map<String, dynamic> json) {
//     modifiedBy = json['modifiedBy'];
//     modifiedDate = json['modifiedDate'];
//     createdBy = json['createdBy'];
//     createdDate = json['createdDate'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> map = <String, dynamic>{};
//     map['modifiedBy'] = modifiedBy;
//     map['modifiedDate'] = modifiedDate;
//     map['createdBy'] = createdBy;
//     map['createdDate'] = createdDate;
//     return map;
//   }
// }
