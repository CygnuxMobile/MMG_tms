import 'dart:convert';

ExpenseAddListResponse expenseAddListResponseFromJson(String str) =>
    ExpenseAddListResponse.fromJson(json.decode(str));

String expenseAddListResponseToJson(ExpenseAddListResponse data) => json.encode(data.toJson());

class ExpenseAddListResponse {
  final int statusCode;
  final int status;
  final Data data;
  final dynamic errors;
  final dynamic metaData;
  final String message;

  ExpenseAddListResponse({
    required this.statusCode,
    required this.status,
    required this.data,
    required this.errors,
    required this.metaData,
    required this.message,
  });

  factory ExpenseAddListResponse.fromJson(Map<String, dynamic> json) => ExpenseAddListResponse(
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
  final List<ExpenseRequestList> expenseRequestList;

  Data({required this.expenseRequestList});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    expenseRequestList: List<ExpenseRequestList>.from(
      json["requestlist"].map((x) => ExpenseRequestList.fromJson(x)),
    ),
  );

  Map<String, dynamic> toJson() => {
    "requestlist": List<dynamic>.from(expenseRequestList.map((x) => x.toJson())),
  };
}

class ExpenseRequestList {
  final String tripSheetNo;
  final String requestType;
  final String vehicleNo;
  final num litre;
  final String requestBy;
  final String requestDate;
  final String? approveBy;
  final String? approveDate;
  final num pendamt;
  final num reqAmt;
  final num pendLitre;
  final num reqLitre;
  final num approvedLiter;
  final num approvedAmt;
  final String companYCode;
  final String reqFlag;

  ExpenseRequestList({
    required this.tripSheetNo,
    required this.requestType,
    required this.vehicleNo,
    required this.litre,
    required this.requestBy,
    required this.requestDate,
    required this.approveBy,
    required this.approveDate,
    required this.pendamt,
    required this.reqAmt,
    required this.pendLitre,
    required this.approvedAmt,
    required this.approvedLiter,
    required this.reqLitre,
    required this.companYCode,
    required this.reqFlag,
  });

  factory ExpenseRequestList.fromJson(Map<String, dynamic> json) => ExpenseRequestList(
    tripSheetNo: json["tripSheetNo"] ?? '',
    requestType: json["requestType"] ?? '',
    vehicleNo: json["vehicleNo"] ?? '',
    litre: json["litre"] ?? 0,
    requestBy: json["requestBy"] ?? '',
    requestDate: json["requestDate"] ?? '',
    approveBy: json["approveBy"] ?? '',
    approveDate: json["approveDate"] ?? '',
    pendamt: json["pendamt"] ?? 0,
    reqAmt: json["reqAmt"] ?? 0,
    pendLitre: json["pendLitre"] ?? 0,
    companYCode: json["companY_CODE"] ?? '',
    reqFlag: json["req_Flag"] ?? '',
    approvedAmt: json["approvedAmt"] ?? 0,
    approvedLiter: json["approvedLiter"] ?? 0,
    reqLitre: json["reqLitre"] ?? 0,
  );

  Map<String, dynamic> toJson() => {
    "tripSheetNo": tripSheetNo,
    "requestType": requestType,
    "vehicleNo": vehicleNo,
    "litre": litre,
    "requestBy": requestBy,
    "requestDate": requestDate,
    "approveBy": approveBy,
    "approveDate": approveDate,
    "pendamt": pendamt,
    "reqAmt": reqAmt,
    "pendLitre": pendLitre,
    "companY_CODE": companYCode,
    "req_Flag": reqFlag,
  };
}
