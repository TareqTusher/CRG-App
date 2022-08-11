import 'package:crg_flutter_app/utils/constants/imports.dart';

class LeaseManageController extends GetxController {
  /*
  |--------------------------------------------------------------------------
  | //! info:: add leased agreement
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
  }
}
