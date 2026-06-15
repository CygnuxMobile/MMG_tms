import 'dart:convert';

import 'package:get/get.dart';
import 'package:mmg_driver/module/pod_upload/pod_upload_controller.dart';

AdvanceApprovalResponse advanceApprovalResponseFromJson(String str) =>
    AdvanceApprovalResponse.fromJson(json.decode(str));

String advanceApprovalResponseToJson(AdvanceApprovalResponse data) => json.encode(data.toJson());

class AdvanceApprovalResponse {
  final int statusCode;
  final int status;
  final Data data;
  final dynamic errors;
  final dynamic metaData;
  final String message;

  AdvanceApprovalResponse({
    required this.statusCode,
    required this.status,
    required this.data,
    required this.errors,
    required this.metaData,
    required this.message,
  });

  factory AdvanceApprovalResponse.fromJson(Map<String, dynamic> json) => AdvanceApprovalResponse(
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
  final List<ApproveList> approveList;

  Data({required this.approveList});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    approveList: List<ApproveList>.from(json["approveList"].map((x) => ApproveList.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "approveList": List<dynamic>.from(approveList.map((x) => x.toJson())),
  };
}

class ApproveList {
  final String tripSheetNo;
  final String vehicleNo;
  final String driver;
  final dynamic thCno;
  final String advLoc;
  final String advDate;
  final String advAmt;
  final String branchCode;
  final String signature;
  final String advTranstype;
  final String advChqno;
  final String advChqdate;
  final String advAcccode;
  final String entryby;
  final String entrydt;
  final dynamic lastUpdatedDate;
  final dynamic lastUpdatedBy;
  final dynamic voucherRefNo;
  final String companYCode;
  final String? remarks;
  final num qtyInLtr;
  final dynamic advanceSlipNo;
  final num srno;
  final dynamic isCancelled;
  final dynamic updateComment;
  final dynamic type;
  final num sr;
  final dynamic subType;
  final Rx<ApiStatus> approveApiStatus;

  ApproveList({
    required this.tripSheetNo,
    required this.vehicleNo,
    required this.driver,
    required this.thCno,
    required this.advLoc,
    required this.advDate,
    required this.advAmt,
    required this.branchCode,
    required this.signature,
    required this.advTranstype,
    required this.advChqno,
    required this.advChqdate,
    required this.advAcccode,
    required this.entryby,
    required this.entrydt,
    required this.lastUpdatedDate,
    required this.lastUpdatedBy,
    required this.voucherRefNo,
    required this.companYCode,
    required this.remarks,
    required this.qtyInLtr,
    required this.advanceSlipNo,
    required this.srno,
    required this.isCancelled,
    required this.updateComment,
    required this.type,
    required this.sr,
    required this.subType,
    required this.approveApiStatus,
  });

  factory ApproveList.fromJson(Map<String, dynamic> json) => ApproveList(
    tripSheetNo: json["tripSheetNo"],
    vehicleNo: json["vehicleNo"],
    driver: json["driver"],
    thCno: json["thCno"],
    advLoc: json["advLoc"],
    advDate: json["advDate"],
    advAmt: json["advAmt"],
    branchCode: json["branchCode"],
    signature: json["signature"],
    advTranstype: json["adv_Transtype"],
    advChqno: json["adv_Chqno"] ?? "",
    advChqdate: json["adv_Chqdate"] ?? '',
    advAcccode: json["adv_acccode"],
    entryby: json["entryby"],
    entrydt: json["entrydt"],
    lastUpdatedDate: json["lastUpdatedDate"],
    lastUpdatedBy: json["lastUpdatedBy"],
    voucherRefNo: json["voucherRefNo"],
    companYCode: json["companY_CODE"],
    remarks: json["remarks"],
    qtyInLtr: json["qtyInLtr"],
    advanceSlipNo: json["advance_SlipNo"],
    srno: json["srno"],
    isCancelled: json["isCancelled"],
    updateComment: json["updateComment"],
    type: json["type"],
    sr: json["sr"],
    subType: json["subType"],
    approveApiStatus: Rx(json["approveApiStatus"] ?? ApiStatus.none),
  );

  Map<String, dynamic> toJson() => {
    "tripSheetNo": tripSheetNo,
    "thCno": thCno,
    "advLoc": advLoc,
    "advDate": advDate,
    "advAmt": advAmt,
    "branchCode": branchCode,
    "signature": signature,
    "adv_Transtype": advTranstype,
    "adv_Chqno": advChqno,
    "adv_Chqdate": advChqdate,
    "adv_acccode": advAcccode,
    "entryby": entryby,
    "entrydt": entrydt,
    "lastUpdatedDate": lastUpdatedDate,
    "lastUpdatedBy": lastUpdatedBy,
    "voucherRefNo": voucherRefNo,
    "companY_CODE": companYCode,
    "remarks": remarks,
    "qtyInLtr": qtyInLtr,
    "advance_SlipNo": advanceSlipNo,
    "srno": srno,
    "isCancelled": isCancelled,
    "updateComment": updateComment,
    "type": type,
    "sr": sr,
    "subType": subType,
  };
}
