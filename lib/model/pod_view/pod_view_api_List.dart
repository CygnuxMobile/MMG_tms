import 'dart:convert';

PodViewListResponse podViewListResponseFromJson(String str) =>
    PodViewListResponse.fromJson(json.decode(str));

String podViewListResponseToJson(PodViewListResponse data) => json.encode(data.toJson());

class PodViewListResponse {
  final int statusCode;
  final int status;
  final Data data;
  final dynamic errors;
  final dynamic metaData;
  final String message;

  PodViewListResponse({
    required this.statusCode,
    required this.status,
    required this.data,
    required this.errors,
    required this.metaData,
    required this.message,
  });

  factory PodViewListResponse.fromJson(Map<String, dynamic> json) => PodViewListResponse(
    statusCode: json["statusCode"],
    status: json["status"],
    data: Data.fromJson(json["data"]),
    errors: json["errors"],
    metaData: json["metaData"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "statusCode": statusCode,
    "status": status,
    "data": data.toJson(),
    "errors": errors,
    "metaData": metaData,
    "message": message,
  };
}

class Data {
  final List<PodDetList> podDetList;

  Data({required this.podDetList});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    podDetList: List<PodDetList>.from(json["poDdetlist"].map((x) => PodDetList.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "poDdetlist": List<dynamic>.from(podDetList.map((x) => x.toJson())),
  };
}

class PodDetList {
  final String docketNo;
  final String documentNo;
  final String tripSheetNo;
  final String documentDate;
  final String entryBy;
  final String brcd;
  final String documentName;
  final String podLink;

  PodDetList({
    required this.docketNo,
    required this.documentNo,
    required this.documentDate,
    required this.tripSheetNo,
    required this.entryBy,
    required this.brcd,
    required this.documentName,
    required this.podLink,
  });

  factory PodDetList.fromJson(Map<String, dynamic> json) => PodDetList(
    docketNo: json["docketNo"],
    documentNo: json["documentNo"],
    tripSheetNo: json["tripSheetNo"] ?? '',
    documentDate: json["documentDate"],
    entryBy: json["entryBy"],
    brcd: json["brcd"],
    documentName: json["documentName"],
    podLink: json["podLink"],
  );

  Map<String, dynamic> toJson() => {
    "docketNo": docketNo,
    "documentNo": documentNo,
    "documentDate": documentDate,
    "entryBy": entryBy,
    "brcd": brcd,
    "documentName": documentName,
    "podLink": podLink,
  };
}
