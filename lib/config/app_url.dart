class ApiEndPoint {
  // static String baseUrl = "https://rwanda-tmsmobile.mountmerugroup.com/";
  static String baseUrl = "https://tmsmobile.mountmerugroup.com/";
  // static String baseUrl = "https://uganda-tmsmobileuat.mountmerugroup.com/";

  ///version
  static String appVersion = '1.0.1';

  ///end point
  static String login = "${baseUrl}V1/Authenticate/Login";
  static String podUploadList = "${baseUrl}V1/Operation/GetPODlist";
  static String uploadPODImage = "${baseUrl}V1/Operation/UploadPODImage";
  static String podViewList = "${baseUrl}V1/Operation/GetPODUploadedlist";
  static String fuelList = "${baseUrl}V1/Fleet/GetTripFuelListForApproval";
  static String advanceApprovalList = "${baseUrl}V1/Fleet/GetAdvanceApprovalList";
  static String advanceApproval = "${baseUrl}V1/Fleet/AdvanceRequestApproval";
  static String advanceRequestList = "${baseUrl}V1/Fleet/GetFuelAdvanceRequestListByDriver";
  static String expenseRequestGet = "${baseUrl}V1/Fleet/GetTripSheetListByDriver";
  static String expenseRequestSubmit = "${baseUrl}V1/Fleet/Fuel_AdvanceRequestByDriver";
  static String getAppVersion = "${baseUrl}V1/Master/GetGeneralMasterData?CodeType=CUSTOMERAPKVERSION";

}
