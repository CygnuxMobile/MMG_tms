import 'dart:convert';

FuelListResponse fuelListResponseFromJson(String str) =>
    FuelListResponse.fromJson(json.decode(str));

String fuelListResponseToJson(FuelListResponse data) => json.encode(data.toJson());

class FuelListResponse {
  final int statusCode;
  final int status;
  final Data data;
  final dynamic errors;
  final dynamic metaData;
  final String message;

  FuelListResponse({
    required this.statusCode,
    required this.status,
    required this.data,
    required this.errors,
    required this.metaData,
    required this.message,
  });

  factory FuelListResponse.fromJson(Map<String, dynamic> json) => FuelListResponse(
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
  final List<Fuellist> fuelList;

  Data({required this.fuelList});

  factory Data.fromJson(Map<String, dynamic> json) =>
      Data(fuelList: List<Fuellist>.from(json["fuellist"].map((x) => Fuellist.fromJson(x))));

  Map<String, dynamic> toJson() => {
    "fuellist": List<dynamic>.from(fuelList.map((x) => x.toJson())),
  };
}

class Fuellist {
  final num srNo;
  final String vSlipNo;
  final dynamic manualTripsheetNo;
  final String fuelslipno;
  final String vSlipDt;
  final String category;
  final dynamic tripRouteType;
  final String vehicleNo;
  final String driverName;
  final String licenseNo;
  final String valdityDt;
  final dynamic operCloseDt;
  final num quantityinliter;
  final num rate;
  final num amount;
  final String fuelvendor;

  Fuellist({
    required this.srNo,
    required this.vSlipNo,
    required this.manualTripsheetNo,
    required this.fuelslipno,
    required this.vSlipDt,
    required this.category,
    required this.tripRouteType,
    required this.vehicleNo,
    required this.driverName,
    required this.licenseNo,
    required this.valdityDt,
    required this.operCloseDt,
    required this.quantityinliter,
    required this.rate,
    required this.amount,
    required this.fuelvendor,
  });

  factory Fuellist.fromJson(Map<String, dynamic> json) => Fuellist(
    srNo: json["srNo"],
    vSlipNo: json["vSlipNo"],
    manualTripsheetNo: json["manual_TripsheetNo"],
    fuelslipno: json["fuelslipno"],
    vSlipDt: json["vSlipDt"],
    category: json["category"],
    tripRouteType: json["trip_route_type"],
    vehicleNo: json["vehicleNo"],
    driverName: json["driverName"],
    licenseNo: json["license_No"],
    valdityDt: json["valdity_dt"],
    operCloseDt: json["oper_Close_Dt"],
    quantityinliter: json["quantityinliter"],
    rate: json["rate"],
    amount: json["amount"],
    fuelvendor: json["fuelvendor"],
  );

  Map<String, dynamic> toJson() => {
    "srNo": srNo,
    "vSlipNo": vSlipNo,
    "manual_TripsheetNo": manualTripsheetNo,
    "fuelslipno": fuelslipno,
    "vSlipDt": vSlipDt,
    "category": category,
    "trip_route_type": tripRouteType,
    "vehicleNo": vehicleNo,
    "driverName": driverName,
    "license_No": licenseNo,
    "valdity_dt": valdityDt,
    "oper_Close_Dt": operCloseDt,
    "quantityinliter": quantityinliter,
    "rate": rate,
    "amount": amount,
    "fuelvendor": fuelvendor,
  };
}
