import 'package:crg_flutter_app/utils/constants/imports.dart';

class LeaseManageController extends GetxController {
  /*
  |--------------------------------------------------------------------------
  | //! info:: add-edit leased agreement
  |--------------------------------------------------------------------------
  */
  final RxString addSelectedUser = RxString('');
  final RxString addSelectedProperty = RxString('');
  final TextEditingController addRentFromTextEditingController = TextEditingController();
  final TextEditingController addRentToTextEditingController = TextEditingController();
  final TextEditingController addRentAmountTextEditingController = TextEditingController();
  final TextEditingController addDepositTextEditingController = TextEditingController();
  final TextEditingController addLateFeeTextEditingController = TextEditingController();
  final TextEditingController addDeadlineTextEditingController = TextEditingController();
  final TextEditingController addPaymentNoteTextEditingController = TextEditingController();
  final RxBool isEdit = RxBool(false);

  void setupAddLeasedAgreement() {
    addSelectedUser.value = ksSelectUser.tr;
    addSelectedProperty.value = ksSelectProperty.tr;
    addRentFromTextEditingController.clear();
    addRentToTextEditingController.clear();
    addRentAmountTextEditingController.clear();
    addDepositTextEditingController.clear();
    addLateFeeTextEditingController.clear();
    addDeadlineTextEditingController.clear();
    addPaymentNoteTextEditingController.clear();
    isEdit.value = false;
  }

  void setupEditLeasedAgreement() {
    addSelectedUser.value = ksSelectUser.tr;
    addSelectedProperty.value = ksSelectProperty.tr;
    addRentFromTextEditingController.text = "1500";
    addRentToTextEditingController.text = "2500";
    addRentAmountTextEditingController.text = "1500";
    addDepositTextEditingController.text = "1500";
    addLateFeeTextEditingController.text = "1500";
    addDeadlineTextEditingController.text = "15-01-2022";
    addPaymentNoteTextEditingController.text = "Note";
    isEdit.value = true;
  }

  /*
  |--------------------------------------------------------------------------
  | //! info:: edit service request details
  |--------------------------------------------------------------------------
  */
  final RxString serviceRequestSelectedStatus = RxString('');
  final TextEditingController serviceNoteTextEditingController = TextEditingController();

  void setupEditServiceDetails() {
    serviceRequestSelectedStatus.value = ksSelectUser.tr;
    serviceNoteTextEditingController.text = "note";
  }

  void deleteServiceRequestAlertDialog(context) => showAlertDialog(
        context: context,
        child: CustomAlertDialog(
          title: ksConfirmation,
          onClose: () => Get.back(),
          addContent: Padding(
            padding: const EdgeInsets.symmetric(vertical: kSmallPaddingUnit * 2),
            child: Text(
              ksWouldYouLikeToDeleteThisServiceRequest.tr,
              textAlign: TextAlign.center,
              style: bodyTextStyle(cGrey1Color),
            ),
          ),
          actions: [CustomButton(label: ksDelete, buttonColor: cWarningColor, buttonWidth: width / 2.5, onPressed: () {})],
        ),
      );
}
