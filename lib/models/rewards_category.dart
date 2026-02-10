class RewardResponse {
  final bool success;
  final String message;
  final List<RewardCategory> data;

  RewardResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory RewardResponse.fromJson(Map<String, dynamic> json) {
    return RewardResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>?)
              ?.map((e) => RewardCategory.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data.map((e) => e.toJson()).toList(),
    };
  }
}

class RewardCategory {
  final int categoryId;
  final String categoryCode;
  final String categoryName;
  final int minPoints;
  final int maxPoints;
  final String categoryDescription;
  final bool categoryIsActive;
  final List<Reward> rewards;

  RewardCategory({
    required this.categoryId,
    required this.categoryCode,
    required this.categoryName,
    required this.minPoints,
    required this.maxPoints,
    required this.categoryDescription,
    required this.categoryIsActive,
    required this.rewards,
  });

  factory RewardCategory.fromJson(Map<String, dynamic> json) {
    return RewardCategory(
      categoryId: json['categoryId'] ?? 0,
      categoryCode: json['categoryCode'] ?? '',
      categoryName: json['categoryName'] ?? '',
      minPoints: json['minPoints'] ?? 0,
      maxPoints: json['maxPoints'] ?? 0,
      categoryDescription: json['categoryDescription'] ?? '',
      categoryIsActive: json['categoryIsActive'] ?? false,
      rewards: (json['rewards'] as List<dynamic>?)
              ?.map((e) => Reward.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'categoryId': categoryId,
      'categoryCode': categoryCode,
      'categoryName': categoryName,
      'minPoints': minPoints,
      'maxPoints': maxPoints,
      'categoryDescription': categoryDescription,
      'categoryIsActive': categoryIsActive,
      'rewards': rewards.map((e) => e.toJson()).toList(),
    };
  }
}

class Reward {
  final int rewardId;
  final String rewardTitle;
  final String rewardDescription;
  final String rewardType;
  final double rewardValue;
  final DateTime rewardValidFrom;
  final DateTime rewardValidTo;
  final bool rewardIsActive;

  Reward({
    required this.rewardId,
    required this.rewardTitle,
    required this.rewardDescription,
    required this.rewardType,
    required this.rewardValue,
    required this.rewardValidFrom,
    required this.rewardValidTo,
    required this.rewardIsActive,
  });

  factory Reward.fromJson(Map<String, dynamic> json) {
    return Reward(
      rewardId: json['rewardId'] ?? 0,
      rewardTitle: json['rewardTitle'] ?? '',
      rewardDescription: json['rewardDescription'] ?? '',
      rewardType: json['rewardType'] ?? '',
      rewardValue: (json['rewardValue'] ?? 0).toDouble(),
      rewardValidFrom: DateTime.parse(json['rewardValidFrom']),
      rewardValidTo: DateTime.parse(json['rewardValidTo']),
      rewardIsActive: json['rewardIsActive'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'rewardId': rewardId,
      'rewardTitle': rewardTitle,
      'rewardDescription': rewardDescription,
      'rewardType': rewardType,
      'rewardValue': rewardValue,
      'rewardValidFrom': rewardValidFrom.toIso8601String(),
      'rewardValidTo': rewardValidTo.toIso8601String(),
      'rewardIsActive': rewardIsActive,
    };
  }
}
