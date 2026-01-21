class UserProfileResult {
  bool? success;
  String? message;
  bool? isError;
  UserProfile? user;

  UserProfileResult({this.success, this.message, this.isError, this.user});

  UserProfileResult.fromJson(Map<String, dynamic> json) {
    success = json['success'] ?? false;
    message = json['message'];
    isError = json['isError'] ?? false;
    user = json['data'] != null ? UserProfile.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['message'] = message;
    data['isError'] = isError;
    if (user != null) data['data'] = user!.toJson();
    return data;
  }
}

class UserProfile {
  String? code;
  String? title;
  String? firstName;
  String? lastName;
  String? fullName;
  String? loyaltyGroup;
  String? group;
  String? nic;
  String? gender;
  DateTime? dob;
  bool? status;
  String? mobile1;
  String? phone1;
  String? email;

  UserProfile({
    this.code,
    this.title,
    this.firstName,
    this.lastName,
    this.fullName,
    this.loyaltyGroup,
    this.group,
    this.nic,
    this.gender,
    this.dob,
    this.status,
    this.mobile1,
    this.phone1,
    this.email,
  });

  UserProfile.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    title = json['title'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    // fullName = json['fullName'];
    fullName = '${json['firstName'] ?? ''} ${json['lastName'] ?? ''}'.trim();
    loyaltyGroup = json['loyaltyGroup'];
    group = json['group'];
    nic = json['nic'];
    gender = json['gender'];
// dob = json['dob'] != null && json['dob'].toString().isNotEmpty
//         ? DateTime.tryParse(json['dob'])
//         : null;
//     status = json['status'];

    // ✅ DOB from API (date string)
    dob = json['dob'] != null && json['dob'].toString().isNotEmpty
        ? DateTime.tryParse(json['dob'].toString())
        : null;

    // ✅ status is already bool
    status = json['status'] as bool?;
    mobile1 = json['mobile1'];
    phone1 = json['phone1'];
    email = json['email'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['title'] = title;
    data['firstName'] = firstName;
    data['lastName'] = lastName;
    data['fullName'] = fullName;
    data['loyaltyGroup'] = loyaltyGroup;
    data['group'] = group;
    data['nic'] = nic;
    data['gender'] = gender;
    // data['dob'] = dob;
    // data['status'] = status;
    // ✅ Send dob as date string
    data['dob'] = dob != null ? dob!.toIso8601String().split('T').first : null;

    // ✅ Send status as bool
    data['status'] = status ?? false;
    data['mobile1'] = mobile1;
    data['phone1'] = phone1;
    data['email'] = email;
    return data;
  }
}
