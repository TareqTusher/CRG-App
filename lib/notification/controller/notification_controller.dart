import 'package:crg_flutter_app/common/widgets/rich_text/custom_required_text.dart';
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
        title: ksShareDetails.tr,
        onClose: () => Get.back(),
        addContent: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomRequiredText(text: ksEmail.tr),
              kH8sizedBox,
              CustomTextField(
                label: ksWriteEmail.tr,
                textEditingController: emailTextEditingController,
              ),
            ],
          ),
        ),
        actions: [CustomButton(label: ksShare, buttonWidth: width / 2.5, onPressed: () {})],
      ),
    );
  }

  void deleteNotificationAlertDialog(context) => showAlertDialog(
        context: context,
        child: CustomAlertDialog(
          title: ksConfirmation,
          onClose: () => Get.back(),
          addContent: Padding(
            padding: const EdgeInsets.symmetric(vertical: kSmallPaddingUnit * 2),
            child: Text(
              ksWouldYouLikeToDeleteThisNotification,
              textAlign: TextAlign.center,
              style: bodyTextStyle(cGrey1Color),
            ),
          ),
          actions: [CustomButton(label: ksDelete, buttonColor: cWarningColor, buttonWidth: width / 2.5, onPressed: () {})],
        ),
      );

  /*
  |--------------------------------------------------------------------------
  | //! info:: create new notification
  |--------------------------------------------------------------------------
  */

  final TextEditingController createTitleTextEditingController = TextEditingController();
  final TextEditingController createDescriptionTextEditingController = TextEditingController();
  final RxString createSelectedLeasedUser = RxString('');

  void setupCreateNewNotification() {
    createTitleTextEditingController.clear();
    createDescriptionTextEditingController.clear();
    createSelectedLeasedUser.value = ksSelectUser;
  }
}
