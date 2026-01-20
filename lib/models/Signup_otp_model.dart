class SignupOtpVerificationRequest {
  final String challengeId;
  final String enteredOtp;
  final String mobileNumber;
  final String countryCode;
  final String firstName;
  final String lastName;
  final String email;
  final String dob;
  final String nic;

  SignupOtpVerificationRequest({
    required this.challengeId,
    required this.enteredOtp,
    required this.mobileNumber,
    required this.countryCode,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.dob,
    required this.nic,
  });

  Map<String, dynamic> toJson() {
    return {
      "challengeId": challengeId,
      "enteredOtp": enteredOtp,
      "mobileNumber": mobileNumber,
      "countryCode": countryCode,
      "firstName": firstName,
      "lastName": lastName,
      "email": email,
      "dob": dob,
      "nic": nic,
    };
  }
}

class SignupOtpVerificationResponse {
  final bool success;
  final String? message;
  final String? token;

  SignupOtpVerificationResponse({
    required this.success,
    this.message,
    this.token,
  });

  factory SignupOtpVerificationResponse.fromJson(Map<String, dynamic> json) {
    return SignupOtpVerificationResponse(
      success: json["success"] ?? false,
      message: json["message"],
      token: json["data"]["token"],
    );
  }
}



