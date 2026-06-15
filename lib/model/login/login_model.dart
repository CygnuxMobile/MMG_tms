import 'dart:convert';

LoginApiResponse loginApiResponseFromJson(String str) =>
    LoginApiResponse.fromJson(json.decode(str));

String loginApiResponseToJson(LoginApiResponse data) => json.encode(data.toJson());

class LoginApiResponse {
  final int statusCode;
  final int status;
  final Data data;
  final Errors errors;
  final String metaData;
  final String message;

  LoginApiResponse({
    required this.statusCode,
    required this.status,
    required this.data,
    required this.errors,
    required this.metaData,
    required this.message,
  });

  factory LoginApiResponse.fromJson(Map<String, dynamic> json) => LoginApiResponse(
    statusCode: json["statusCode"],
    status: json["status"],
    data: Data.fromJson(json["data"]),
    errors: Errors.fromJson(json["errors"]),
    metaData: json["metaData"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "statusCode": statusCode,
    "status": status,
    "data": data.toJson(),
    "errors": errors.toJson(),
    "metaData": metaData,
    "message": message,
  };
}

class Data {
  final String token;
  final String tokenExpireTime;
  final String userId;
  final String name;
  final String emailId;
  final dynamic userImage;
  final String baseCompanyCode;
  final String branchCode;
  final String finYear;
  final String empType;
  final List<MultiLocation> multiLocation;

  Data({
    required this.token,
    required this.tokenExpireTime,
    required this.userId,
    required this.name,
    required this.emailId,
    required this.userImage,
    required this.baseCompanyCode,
    required this.branchCode,
    required this.finYear,
    required this.empType,
    required this.multiLocation,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    token: json["token"],
    tokenExpireTime: json["tokenExpireTime"],
    userId: json["userId"],
    name: json["name"],
    emailId: json["emailId"],
    userImage: json["userImage"],
    baseCompanyCode: json["baseCompanyCode"],
    branchCode: json["branchCode"],
    finYear: json["finYear"],
    empType: json["emptype"],
    multiLocation: List<MultiLocation>.from(
      json["multiLocation"].map((x) => MultiLocation.fromJson(x)),
    ),
  );

  Map<String, dynamic> toJson() => {
    "token": token,
    "tokenExpireTime": tokenExpireTime,
    "userId": userId,
    "name": name,
    "emailId": emailId,
    "userImage": userImage,
    "baseCompanyCode": baseCompanyCode,
    "branchCode": branchCode,
    "finYear": finYear,
    "multiLocation": List<dynamic>.from(multiLocation.map((x) => x.toJson())),
  };
}

class MultiLocation {
  final String locCode;
  final String locName;

  MultiLocation({required this.locCode, required this.locName});

  factory MultiLocation.fromJson(Map<String, dynamic> json) =>
      MultiLocation(locCode: json["locCode"], locName: json["locName"]);

  Map<String, dynamic> toJson() => {"locCode": locCode, "locName": locName};
}

class Errors {
  final int status;
  final String message;
  final String errors;
  final String timeStamp;

  Errors({
    required this.status,
    required this.message,
    required this.errors,
    required this.timeStamp,
  });

  factory Errors.fromJson(Map<String, dynamic> json) => Errors(
    status: json["status"],
    message: json["message"],
    errors: json["errors"],
    timeStamp: json["timeStamp"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "errors": errors,
    "timeStamp": timeStamp,
  };
}
