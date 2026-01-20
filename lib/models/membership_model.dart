class MembershipResult {
  final bool success;
  final String message;
  final MembershipData? data;

  MembershipResult({
    required this.success,
    required this.message,
    this.data,
  });

  factory MembershipResult.fromJson(Map<String, dynamic> json) {
    return MembershipResult(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? MembershipData.fromJson(json['data'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data?.toJson(),
    };
  }
}

class MembershipData {
  final String? loyaltyGroup;
  final String? loyaltyGroupName;

  // changed to double
  final double currentPoints;
  final String nextLoyaltyGroup;
  final String nextLoyaltyGroupName;

  // changed to double
  final double minPointsForNextLevel;
  final double minPointsRequiredForNextLevel;

  MembershipData({
    this.loyaltyGroup,
    this.loyaltyGroupName,
    required this.currentPoints,
    required this.nextLoyaltyGroup,
    required this.nextLoyaltyGroupName,
    required this.minPointsForNextLevel,
    required this.minPointsRequiredForNextLevel,
  });

  factory MembershipData.fromJson(Map<String, dynamic> json) {
    return MembershipData(
      loyaltyGroup: json['loyaltyGroup'],
      loyaltyGroupName: json['loyaltyGroupName'],

      // convert to double safely
      currentPoints: (json['currentPoints'] ?? 0).toDouble(),

      nextLoyaltyGroup: json['nextLoyaltyGroup'] ?? '',
      nextLoyaltyGroupName: json['nextLoyaltyGroupName'] ?? '',

      // convert to double safely
      minPointsForNextLevel: (json['minPointsForNextLevel'] ?? 0).toDouble(),
      minPointsRequiredForNextLevel:
          (json['minPointsRequiredForNextLevel'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'loyaltyGroup': loyaltyGroup,
      'loyaltyGroupName': loyaltyGroupName,
      'currentPoints': currentPoints,
      'nextLoyaltyGroup': nextLoyaltyGroup,
      'nextLoyaltyGroupName': nextLoyaltyGroupName,
      'minPointsForNextLevel': minPointsForNextLevel,
      'minPointsRequiredForNextLevel':
          minPointsRequiredForNextLevel,
    };
  }
}
