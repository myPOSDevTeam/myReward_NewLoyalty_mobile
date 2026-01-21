class DeviceRegisterResult {
  bool? success;
  String? message;
  dynamic data;

  DeviceRegisterResult({this.success, this.message,this.data});

  DeviceRegisterResult.fromJson(Map<String, dynamic> json) {
    success = json['success'] ?? false;
    message = json['message'];
    data = json['data']; // Since data is null, this is fine
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['message'] = message;
    data['data'] = this.data;
    return data;
  }
}

class DeviceRegisterModel {
  String fcmToken;
  String deviceType;
  String deviceModel;
  String appVersion;

  DeviceRegisterModel({
    required this.fcmToken,
    required this.deviceType,
    required this.deviceModel,
    required this.appVersion,
  });

  factory DeviceRegisterModel.fromJson(Map<String, dynamic> json) {
    return DeviceRegisterModel(
      fcmToken: json['fcmToken'] ?? '',
      deviceType: json['deviceType'] ?? '',
      deviceModel: json['deviceModel'] ?? '',
      appVersion: json['appVersion'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "fcmToken": fcmToken,
      "deviceType": deviceType,
      "deviceModel": deviceModel,
      "appVersion": appVersion,
    };
  }
}
