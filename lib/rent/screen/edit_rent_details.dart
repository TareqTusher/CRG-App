import 'package:crg_flutter_app/common/controllers/global_controller.dart';
import 'package:crg_flutter_app/common/widgets/app_bar/custom_appbar.dart';
import 'package:crg_flutter_app/common/widgets/custom_drop_down.dart';
import 'package:crg_flutter_app/common/widgets/rich_text/custom_required_text.dart';
import 'package:crg_flutter_app/rent/controller/rent_controller.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';

class EditRentDetails extends StatelessWidget {
  EditRentDetails({Key? key}) : super(key: key);

  final RentController _rentController = Get.find<RentController>();
  final GlobalController _globalController = Get.find<GlobalController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cGrey2Color,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kAppBarHeight),
        child: CustomAppBar(
          title: ksEditDetails.tr,
          onBack: () => Get.back(),
        ),
      ),
      body: Container(
        padding: const EdgeInsets.only(top: kHorizontalPadding),
        height: height - kAppBarHeight,
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: kHorizontalPadding),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate((c, i) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomRequiredText(text: ksUser.tr),
                      kH8sizedBox,
                      CustomTextField(
                        label: ksUser.tr,
                        textEditingController: _rentController.editUserTextEditingController,
                      ),
                      kH8sizedBox,
                      CustomRequiredText(text: ksProperty.tr),
                      kH8sizedBox,
                      CustomDropdown(
                        list: const ["Heaven Home Forever", "Heaven Forever"],
                        selected: _rentController.editSelectedPayment,
                        onChange: (v) => _rentController.editSelectedPayment.value = v.toString(),
                      ),
                      kH8sizedBox,
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomRequiredText(text: ksPaidAmount.tr),
                                kH8sizedBox,
                                CustomTextField(
                                  label: ksPaidAmount.tr,
                                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                  inputType: TextInputType.number,
                                  maxLength: kNumberInputLength,
                                  textEditingController: _rentController.editPaidAmountTextEditingController,
                                ),
                              ],
                            ),
                          ),
                          kW20sizedBox,
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomRequiredText(text: ksDueAmount.tr),
                                kH8sizedBox,
                                CustomTextField(
                                  label: ksDueAmount.tr,
                                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                  inputType: TextInputType.number,
                                  maxLength: kNumberInputLength,
                                  textEditingController: _rentController.editDueAmountTextEditingController,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      kH8sizedBox,
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomRequiredText(text: ksPaymentMonth.tr),
                                kH8sizedBox,
                                CustomDropdown(
                                  list: _globalController.monthList,
                                  selected: _rentController.editSelectedPaymentMonth,
                                  onChange: (v) => _rentController.editSelectedPaymentMonth.value = v.toString(),
                                ),
                              ],
                            ),
                          ),
                          kW20sizedBox,
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomRequiredText(text: ksPaymentDate.tr),
                                kH8sizedBox,
                                Obx(
                                  () => CustomListTile(
                                    title: Text(
                                      (_rentController.editSelectedPaymentDate.value ?? ksPaymentDate.tr).toString(),
                                      style: bodyTextStyle(cMainBlackColor),
                                    ),
                                    itemColor: cGrey3Color,
                                    onPressed: () {
                                      _rentController.pickDate(
                                        context: context,
                                        initDate: _rentController.firstDate,
                                        selectedDate: _rentController.editSelectedPaymentDate,
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      kH12sizedBox,
                      CustomRequiredText(text: ksDuePaymentConsider.tr),
                      kH8sizedBox,
                      CustomDropdown(
                        list: const ["Yes", "No"],
                        selected: _rentController.editSelectedDuePaymentConsider,
                        onChange: (v) => _rentController.editSelectedDuePaymentConsider.value = v.toString(),
                      ),
                      kH16sizedBox,
                      CustomRequiredText(text: ksPaymentNote.tr),
                      kH8sizedBox,
                      CustomTextField(
                        label: ksWriteHere.tr,
                        maxLines: 5,
                        maxLength: k5LinesInputLength,
                        textEditingController: _rentController.editPaymentNoteTextEditingController,
                      ),
                      kH12sizedBox,
                    ],
                  );
                }, childCount: 1),
              ),
            ),
            SliverFillRemaining(
              hasScrollBody: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Expanded(child: kH12sizedBox),
                  CustomButton(label: ksSaveChanges.tr, onPressed: () => Get.back()),
                  kH40sizedBox,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
