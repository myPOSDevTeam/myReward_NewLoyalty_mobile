class SignupRequest {
  final String firstName;
  final String lastName;
  final String mobileNumber;
  final String countryCode;
  final String email;
  final String dob;
  final String nic;

  SignupRequest({
    required this.firstName,
    required this.lastName,
    required this.mobileNumber,
    required this.countryCode,
    required this.email,
    required this.dob,
    required this.nic,
  });

  Map<String, dynamic> toJson() {
    return {
      "firstName": firstName,
      "lastName": lastName,
      "mobileNumber": mobileNumber,
      "countryCode": countryCode,
      "email": email,
      "dob": dob,
      "nic": nic,
    };
  }
}

class SignupResponse {
  final bool success;
  final String? message;
  final String? challengeId;

  SignupResponse({
    required this.success,
    this.message,
    this.challengeId,
  });

  factory SignupResponse.fromJson(Map<String, dynamic> json) {
    return SignupResponse(
      success: json['success'] ?? false,
      message: json['message'],
      challengeId: json['data'] != null ? json['data']['challengeId'] : null,
    );
  }
}
