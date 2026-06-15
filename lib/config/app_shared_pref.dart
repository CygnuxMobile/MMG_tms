import '../main.dart';

class LocalStorageKey {
  static String isLogin = "isLogin";
  static String token = "token";
  static String userId = "userId";
  static String branchCode = "branchCode";
  static String companyCode = "companyCode";
  static String empType = "empType";
}

class Pref {
  static bool getIsLogin() {
    return pref!.getBool(LocalStorageKey.isLogin) ?? false;
  }

  static String? getToken() {
    return pref!.getString(LocalStorageKey.token);
  }

  static String? getUserId() {
    return pref!.getString(LocalStorageKey.userId);
  }

  static String? getBranchCode() {
    return pref!.getString(LocalStorageKey.branchCode);
  }

  static String? getCompanyCode() {
    return pref!.getString(LocalStorageKey.companyCode);
  }

  static String? getEmpType() {
    return pref!.getString(LocalStorageKey.empType);
  }

  static Future<void> clearAll() async {
    await pref!.clear();
  }
}
