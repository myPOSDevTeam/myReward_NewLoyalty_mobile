class LocationModel {
  final String? locationCode;
  final String? locationDescription;
  final String? locationPhone;
  final String? locationAddress;
  final String? locationEmail;
  final String? locationOpenTime;
  final String? locationCloseTime;
  final String? locationLatitude;
  final String? locationLongtude;

  LocationModel({
    this.locationCode,
    this.locationDescription,
    this.locationPhone,
    this.locationAddress,
    this.locationEmail,
    this.locationOpenTime,
    this.locationCloseTime,
    this.locationLatitude,
    this.locationLongtude,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      locationCode: json['locationCode'] ?? '',
      locationDescription: json['locationDescription'] ?? '',
      locationPhone: json['locationPhone'] ?? '',
      locationAddress: json['locationAddress'] ?? '',
      locationEmail: json['locationEmail'] ?? '',
      locationOpenTime: json['locationOpenTime'] ?? '',
      locationCloseTime: json['locationCloseTime'] ?? '',
      locationLatitude: json['locationLatitude'] ?? '',
      locationLongtude: json['locationLongtude'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'locationCode': locationCode,
      'locationDescription': locationDescription,
      'locationPhone': locationPhone,
      'locationAddress': locationAddress,
      'locationEmail': locationEmail,
      'locationOpenTime': locationOpenTime,
      'locationCloseTime': locationCloseTime,
      'locationLatitude': locationLatitude,
      'locationLongtude': locationLongtude,
    };
  }
}
