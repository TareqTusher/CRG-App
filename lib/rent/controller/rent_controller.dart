import 'package:crg_flutter_app/common/controllers/global_controller.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';

class RentController extends GetxController {
  final GlobalController _globalController = Get.find<GlobalController>();
  /*
  |--------------------------------------------------------------------------
  | //! info:: edit rent details
  |--------------------------------------------------------------------------
  */
  // final RxBool isPaymentHistoryDetails = RxBool(false);
  final TextEditingController editUserTextEditingController = TextEditingController();
  final RxString editSelectedPayment = RxString('');
  final TextEditingController editPaidAmountTextEditingController = TextEditingController();
  final TextEditingController editDueAmountTextEditingController = TextEditingController();
  final TextEditingController editPaymentNoteTextEditingController = TextEditingController();
  final RxString editSelectedDuePaymentConsider = RxString('');
  final RxString editSelectedPaymentMonth = RxString('');
  final Rx<String?> editSelectedPaymentDate = Rx<String?>(null);

  void setupEditRentDetails() {
    editUserTextEditingController.text = "Shohag Noor";
    editSelectedPayment.value = "Heaven Home Forever";
    editPaidAmountTextEditingController.text = "1000";
    editDueAmountTextEditingController.text = "0";
    editSelectedPaymentMonth.value = ksJanuary;
    editSelectedPaymentDate.value = null;
    editSelectedDuePaymentConsider.value = ksSelect + ' ' + ksDuePaymentConsider;
    editPaymentNoteTextEditingController.text = "abc";
  }

  //* pick date
  final RxList<dynamic> allDate = RxList<dynamic>([]);
  final Rx<DateTime> firstDate = Rx<DateTime>(DateTime.now());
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

  /*
  |--------------------------------------------------------------------------
  | //! info:: add rent details
  |--------------------------------------------------------------------------
  */
  final TextEditingController addPaymentAmountTextEditingController = TextEditingController();
  final TextEditingController addDueAmountTextEditingController = TextEditingController();
  final TextEditingController addPaymentNoteTextEditingController = TextEditingController();
  final RxString addSelectedPaymentFor = RxString('');

  void setupAddRentDetails() {
    addPaymentAmountTextEditingController.clear();
    addDueAmountTextEditingController.clear();
    addPaymentNoteTextEditingController.clear();
    addSelectedPaymentFor.value = ksSelectProperty;
  }
}
