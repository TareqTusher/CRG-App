import 'package:crg_flutter_app/common/common_imports.dart';

class ApplicationManageController extends GetxController {
  /*
  |--------------------------------------------------------------------------
  | //! info:: more application details
  |--------------------------------------------------------------------------
  */
  final TextEditingController remarkTextEditingController = TextEditingController();
  void addRemarkAlertDialog(context) {
    remarkTextEditingController.clear();
    showAlertDialog(
      context: context,
      child: CustomAlertDialog(
        title: ksAddRemarks,
        onClose: () => Get.back(),
        addContent: CustomTextField(
          label: ksWriteHere,
          maxLength: k5LinesInputLength,
          maxLines: 5,
          inputAction: TextInputAction.newline,
          inputType: TextInputType.multiline,
          textEditingController: remarkTextEditingController,
        ),
        actions: [CustomButton(label: ksSave, buttonWidth: width / 2.5, onPressed: () {})],
      ),
    );
  }

  void deleteApplicationAlertDialog(context) => showAlertDialog(
        context: context,
        child: CustomAlertDialog(
          title: ksConfirmation,
          onClose: () => Get.back(),
          addContent: Padding(
            padding: const EdgeInsets.symmetric(vertical: kSmallPaddingUnit * 2),
            child: Text(
              ksWouldYouLikeToDeleteTheApplication,
              textAlign: TextAlign.center,
              style: bodyTextStyle(cGrey1Color),
            ),
          ),
          actions: [CustomButton(label: ksDelete, buttonColor: cWarningColor, buttonWidth: width / 2.5, onPressed: () {})],
        ),
      );

  final RxInt selectedMoreDetailsExpansionTile = RxInt(0);
  void setupMoreApplicationDetails() => selectedMoreDetailsExpansionTile.value = 0;
  List extensionTileTitle = [ksCurrentResidence.tr, ksCurrentEmploymentInformation.tr, ksPreviousEmploymentInformation.tr, ksEmergencyContact.tr, ksAction.tr];
}
