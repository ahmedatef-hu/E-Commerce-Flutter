import 'package:material_ui/material_ui.dart';

class PasswordProvider extends ChangeNotifier {
  bool isPasswordObscure = true;
  bool isConfirmPasswordObscure = true;

  void togglePassword() {
    isPasswordObscure = !isPasswordObscure;
    notifyListeners();
  }

  void toggleConfirmPassword() {
    isConfirmPasswordObscure = !isConfirmPasswordObscure;
    notifyListeners();
  }
}
