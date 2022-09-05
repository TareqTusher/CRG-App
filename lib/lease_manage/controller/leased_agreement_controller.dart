import 'package:crg_flutter_app/common/controllers/global_controller.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';

class LeaseManageController extends GetxController {
  final GlobalController _globalController = Get.find<GlobalController>();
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
  final TextEditingController addPaymentNoteTextEditingController = TextEditingController();
  final RxBool isEdit = RxBool(false);
  final RxString addRentTo = RxString('');
  final RxString addRentFrom = RxString('');
  final Rx<String?> addDeadlineDate = Rx<String?>(null);

  //* pick date
  final RxList<dynamic> allDate = RxList<dynamic>([]);
  final Rx<DateTime> addDeadlineDateFirstDate = Rx<DateTime>(DateTime.now());
  final Rx<DateTime> lastDate = Rx<DateTime>(DateTime.now());
  Future<dynamic> pickDate({context, required Rx<DateTime> initDate, required Rx<String?> selectedDate /*, RxString? serverDate*/}) async {
    allDate.clear();
    allDate.addAll(await _globalController.selectDate(context, initDate: initDate.value));
    if (allDate[2] != null) {
      initDate.value = allDate[2];
      selectedDate.value = allDate[0];
      // serverDate!.value = allDate[1];
      return true;
    }
    return null;
  }

  void setupAddLeasedAgreement() {
    addSelectedUser.value = ksSelectUser.tr;
    addSelectedProperty.value = ksSelectProperty.tr;
    addRentFromTextEditingController.clear();
    addRentToTextEditingController.clear();
    addRentAmountTextEditingController.clear();
    addDepositTextEditingController.clear();
    addLateFeeTextEditingController.clear();
    addPaymentNoteTextEditingController.clear();
    addRentTo.value = ksSelectMonth;
    addRentFrom.value = ksSelectMonth;
    addDeadlineDateFirstDate.value = DateTime.now();
    addDeadlineDate.value = dateFormat(addDeadlineDateFirstDate.value);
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
    addDeadlineDateFirstDate.value = DateTime.now();
    addDeadlineDate.value = dateFormat(addDeadlineDateFirstDate.value);
    addPaymentNoteTextEditingController.text = "Note";
    addRentTo.value = ksJanuary.tr;
    addRentFrom.value = ksJanuary.tr;
    isEdit.value = true;
  }

  /*
  |--------------------------------------------------------------------------
  | //! info:: service request
  |--------------------------------------------------------------------------
  */
  final RxBool isServiceHistory = RxBool(false);

  void setupServiceRequest() => isServiceHistory.value = false;
  void setupServiceHistory() => isServiceHistory.value = true;

  //* edit service request details
  final RxString serviceRequestSelectedStatus = RxString('');
  final TextEditingController serviceNoteTextEditingController = TextEditingController();

  void setupEditServiceDetails() {
    serviceRequestSelectedStatus.value = ksSelectUser.tr;
    serviceNoteTextEditingController.text = "note";
  }

  void deleteAlertDialog({context, isServiceRequest = false}) => showAlertDialog(
        context: context,
        child: CustomAlertDialog(
          title: ksConfirmation,
          onClose: () => Get.back(),
          addContent: Padding(
            padding: const EdgeInsets.symmetric(vertical: kSmallPaddingUnit * 2),
            child: Text(
              isServiceRequest ? ksWouldYouLikeToDeleteThisServiceRequest.tr : ksWouldYouLikeToDeleteThisLeasedDetails.tr,
              textAlign: TextAlign.center,
              style: bodyTextStyle(cGrey1Color),
            ),
          ),
          actions: [
            CustomButton(
                label: ksDelete,
                buttonColor: cWarningColor,
                buttonWidth: width / 2.5,
                onPressed: () {
                  if (isServiceRequest) {
                    //todo:: service request delete action
                  } else {
                    //todo:: leased details delete action
                  }
                })
          ],
        ),
      );
}
