// class SignupRequest {
//   final String name;
//   final String email;
//   final String phone;
//   final String password;
//   final String drivingLicensePath;

//   SignupRequest({
//     required this.name,
//     required this.email,
//     required this.phone,
//     required this.password,
//     required this.drivingLicensePath,
//   });

//   Map<String, String> toMap() {
//     return {
//       'name': name,
//       'email': email,
//       'phone': phone,
//       'password': password,
//     };
//   }
// }

// class SignupResponse {
//   final bool success;
//   final String message;
//   final SignupData? data;
//   final String? error;

//   SignupResponse({
//     required this.success,
//     required this.message,
//     this.data,
//     this.error,
//   });

//   factory SignupResponse.fromJson(Map<String, dynamic> json) {
//     return SignupResponse(
//       success: json['success'] ?? false,
//       message: json['message'] ?? '',
//       data: json['data'] != null ? SignupData.fromJson(json['data']) : null,
//       error: json['error'],
//     );
//   }

//   factory SignupResponse.error(String errorMessage) {
//     return SignupResponse(
//       success: false,
//       message: errorMessage,
//       error: errorMessage,
//     );
//   }
// }

// class SignupData {
//   final String? riderId;
//   final String? name;
//   final String? email;
//   final String? phone;
//   final String? token;

//   SignupData({
//     this.riderId,
//     this.name,
//     this.email,
//     this.phone,
//     this.token,
//   });

//   factory SignupData.fromJson(Map<String, dynamic> json) {
//     return SignupData(
//       riderId: json['rider_id']?.toString(),
//       name: json['name'],
//       email: json['email'],
//       phone: json['phone'],
//       token: json['token'],
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'rider_id': riderId,
//       'name': name,
//       'email': email,
//       'phone': phone,
//       'token': token,
//     };
//   }
// }

















class SignupRequest {
  final String name;
  final String email;
  final String phone;
  final String password;
  final String drivingLicensePath;
  final String profileImage;

  SignupRequest({
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
    required this.drivingLicensePath,
    required this.profileImage
  });

  Map<String, String> toMap() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'password': password,
      'profileImage':profileImage,
    };
  }
}

class SignupResponse {
  final bool success;
  final String message;
  final String? error;
  final RiderData? rider;

  SignupResponse({
    required this.success,
    required this.message,
    this.error,
    this.rider,
  });

  // Fixed factory constructor to handle your API response
  factory SignupResponse.fromJson(Map<String, dynamic> json) {
    return SignupResponse(
      success: true, // If we reach this point with 200/201, it's successful
      message: json['message'] ?? 'Success',
      rider: json['rider'] != null ? RiderData.fromJson(json['rider']) : null,
    );
  }

  // Error constructor
  factory SignupResponse.error(String errorMessage, {String? error}) {
    return SignupResponse(
      success: false,
      message: errorMessage,
      error: error,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'error': error,
      'rider': rider?.toJson(),
    };
  }
}

class RiderData {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String drivingLicense;
  final String profileImage;
  final double wallet;
  final double deliveryCharge;
  final String status;
  final List<dynamic> rideImages;
  final List<dynamic> accountDetails;
  final String createdAt;
  final String updatedAt;


  RiderData({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.drivingLicense,
    required this.profileImage,
    required this.wallet,
    required this.deliveryCharge,
    required this.status,
    required this.rideImages,
    required this.accountDetails,
    required this.createdAt,
    required this.updatedAt,
  });

  factory RiderData.fromJson(Map<String, dynamic> json) {
    return RiderData(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      drivingLicense: json['drivingLicense'] ?? '',
      wallet: (json['wallet'] ?? 0).toDouble(),
      deliveryCharge: (json['deliveryCharge'] ?? 0).toDouble(),
      status: json['status'] ?? 'offline',
      rideImages: json['rideImages'] ?? [],
      accountDetails: json['accountDetails'] ?? [],
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
      profileImage: json['profileImage'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'drivingLicense': drivingLicense,
      'wallet': wallet,
      'deliveryCharge': deliveryCharge,
      'status': status,
      'rideImages': rideImages,
      'accountDetails': accountDetails,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'profileImage':profileImage
    };
  }
}