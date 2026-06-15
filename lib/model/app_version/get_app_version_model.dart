import 'dart:convert';

GetAppVersion getAppVersionFromJson(String str) => GetAppVersion.fromJson(json.decode(str));

String getAppVersionToJson(GetAppVersion data) => json.encode(data.toJson());

class GetAppVersion {
  final int statusCode;
  final int status;
  final List<Datum> data;
  final String errors;
  final String metaData;
  final String message;

  GetAppVersion({
    required this.statusCode,
    required this.status,
    required this.data,
    required this.errors,
    required this.metaData,
    required this.message,
  });

  factory GetAppVersion.fromJson(Map<String, dynamic> json) => GetAppVersion(
    statusCode: json["statusCode"]??0,
    status: json["status"]??0,
    data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
    errors: json["errors"]??"",
    metaData: json["metaData"]??"",
    message: json["message"]??"",
  );

  Map<String, dynamic> toJson() => {
    "statusCode": statusCode,
    "status": status,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
    "errors": errors,
    "metaData": metaData,
    "message": message,
  };
}

class Datum {
  final String codeType;
  final String codeId;
  final String codeDesc;
  final String codeAccess;

  Datum({
    required this.codeType,
    required this.codeId,
    required this.codeDesc,
    required this.codeAccess,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    codeType: json["codeType"]??"",
    codeId: json["codeId"]??"",
    codeDesc: json["codeDesc"]??"",
    codeAccess: json["codeAccess"]??"",
  );

  Map<String, dynamic> toJson() => {
    "codeType": codeType,
    "codeId": codeId,
    "codeDesc": codeDesc,
    "codeAccess": codeAccess,
  };
}
