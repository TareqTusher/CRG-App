import 'package:crg_flutter_app/common/common_imports.dart';

class HomeController extends GetxController {
  final TextEditingController homeSearchTextEditingController = TextEditingController();

  /*
  |--------------------------------------------------------------------------
  | //! info:: login
  |--------------------------------------------------------------------------
  */
  final TextEditingController loginEmailTextEditingController = TextEditingController();
  final TextEditingController loginPasswordTextEditingController = TextEditingController();
  final RxBool canLogin = RxBool(false);
  void checkCanLogin() {
    if (loginEmailTextEditingController.text.isEmail || loginPasswordTextEditingController.text.length >= kMinPasswordLength) {
      canLogin.value = true;
    } else {
      canLogin.value = false;
    }
  }
}
