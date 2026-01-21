import '../models/device_register_model.dart';
import '../services/api_service.dart';

class DeviceController {
  static Future<DeviceRegisterResult> registerDevice(
      DeviceRegisterModel model) async {
    try {
      final response = await ApiService.call(
          "Notification/saveFCMToken", ApiMethod.POST,
          authorized: true,
          successCode: 200,
          errorToast: true,
          data: {
            "fcmToken": model.fcmToken,
            "deviceType": model.deviceType,
            "deviceModel": model.deviceModel,
            "appVersion": model.appVersion,
          });

      if (response == null) {
        throw Exception("No response from server");
      }

      if (response.statusCode == 200 && response.data['success'] == true) {
        return DeviceRegisterResult.fromJson(response.data);
      } else {
        throw Exception(
          response.data['message'] ?? "Failed to register device",
        );
      }
    } catch (e) {
      throw Exception("Error registering device: $e");
    }
  }
}
