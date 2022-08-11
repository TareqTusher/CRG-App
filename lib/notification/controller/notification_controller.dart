import 'package:crg_flutter_app/utils/constants/imports.dart';

class NotificationController extends GetxController {
  /*
  |--------------------------------------------------------------------------
  | //! info:: notification manage
  |--------------------------------------------------------------------------
  */
  final RxInt selectedNotificationIndex = RxInt(0); //* info:: for 0 => To Me notifications, for 1 => From Me notifications

  /*
  |--------------------------------------------------------------------------
  | //! info:: details
  |--------------------------------------------------------------------------
  */
  final TextEditingController emailTextEditingController = TextEditingController();
  void showShareDetailsAlertDialog(context) {
    emailTextEditingController.clear();
    showAlertDialog(
      context: context,
      child: CustomAlertDialog(
        title: ksAddRemarks,
        onClose: () => Get.back(),
        addContent: CustomTextField(
          label: ksEmail,
          maxLength: k5LinesInputLength,
          maxLines: 5,
          textEditingController: emailTextEditingController,
        ),
        actions: [CustomButton(label: ksShare, buttonWidth: width / 2.5, onPressed: () {})],
      ),
    );
  }
}
