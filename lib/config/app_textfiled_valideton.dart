class TextFieldValidation {
  TextFieldValidation._();

  static String? validation({String? value, String? message}) {
    if (value!.isEmpty) {
      return "$message is required!";
    }

    return null;
  }
}
