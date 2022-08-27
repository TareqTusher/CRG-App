import 'package:crg_flutter_app/common/controllers/global_controller.dart';
import 'package:crg_flutter_app/common/widgets/app_bar/custom_appbar.dart';
import 'package:crg_flutter_app/common/widgets/custom_drop_down.dart';
import 'package:crg_flutter_app/common/widgets/rich_text/custom_required_text.dart';
import 'package:crg_flutter_app/lease_manage/controller/leased_agreement_controller.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';

class AddLeasedAgreement extends StatelessWidget {
  AddLeasedAgreement({Key? key}) : super(key: key);

  final LeaseManageController _leaseManageController = Get.find<LeaseManageController>();
  final GlobalController _globalController = Get.find<GlobalController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kAppBarHeight),
        child: CustomAppBar(
          title: _leaseManageController.isEdit.value ? ksEditDetails.tr : ksAddLeasedAgreement.tr,
          onBack: () => Get.back(),
        ),
      ),
      body: SizedBox(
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
                      CustomDropdown(
                        list: const ["Heaven Home Forever", "Heaven Forever"],
                        selected: _leaseManageController.addSelectedUser,
                        onChange: (v) => _leaseManageController.addSelectedUser.value = v.toString(),
                      ),
                      kH16sizedBox,
                      CustomRequiredText(text: ksPaymentFor.tr),
                      kH8sizedBox,
                      CustomDropdown(
                        list: const ["Heaven Home Forever", "Heaven Forever"],
                        selected: _leaseManageController.addSelectedProperty,
                        onChange: (v) => _leaseManageController.addSelectedProperty.value = v.toString(),
                      ),
                      kH16sizedBox,
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomRequiredText(text: ksRentFrom.tr),
                                kH8sizedBox,
                                CustomDropdown(
                                  list: _globalController.monthList,
                                  selected: _leaseManageController.addRentFrom,
                                  onChange: (v) => _leaseManageController.addRentFrom.value = v.toString(),
                                ),
                              ],
                            ),
                          ),
                          kW20sizedBox,
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomRequiredText(text: ksRentTo.tr),
                                kH8sizedBox,
                                CustomDropdown(
                                  list: _globalController.monthList,
                                  selected: _leaseManageController.addRentTo,
                                  onChange: (v) => _leaseManageController.addRentTo.value = v.toString(),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      kH16sizedBox,
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomRequiredText(text: ksRentAmount.tr),
                                kH8sizedBox,
                                CustomTextField(
                                  label: ksRentAmount.tr,
                                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                  inputType: TextInputType.number,
                                  maxLength: kNumberInputLength,
                                  textEditingController: _leaseManageController.addRentAmountTextEditingController,
                                ),
                              ],
                            ),
                          ),
                          kW20sizedBox,
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomRequiredText(text: ksDepositAmount.tr),
                                kH8sizedBox,
                                CustomTextField(
                                  label: ksDepositAmount.tr,
                                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                  inputType: TextInputType.number,
                                  maxLength: kNumberInputLength,
                                  textEditingController: _leaseManageController.addDepositTextEditingController,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      kH8sizedBox,
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomRequiredText(text: ksLateFee.tr),
                                kH8sizedBox,
                                CustomTextField(
                                  label: ksLateFee.tr,
                                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                  inputType: TextInputType.number,
                                  maxLength: kNumberInputLength,
                                  textEditingController: _leaseManageController.addLateFeeTextEditingController,
                                ),
                              ],
                            ),
                          ),
                          kW20sizedBox,
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomRequiredText(text: ksPaymentDeadline.tr),
                                kH8sizedBox,
                                Obx(
                                  () => CustomListTile(
                                    title: Text(
                                      (_leaseManageController.addDeadlineDate.value ?? ksPaymentDate).toString(),
                                      style: bodyTextStyle(cMainBlackColor),
                                    ),
                                    itemColor: cGrey3Color,
                                    onPressed: () {
                                      _leaseManageController.pickDate(
                                        context: context,
                                        initDate: _leaseManageController.addDeadlineDateFirstDate,
                                        selectedDate: _leaseManageController.addDeadlineDate,
                                      );
                                    },
                                  ),
                                ),
                                // CustomTextField(
                                //   label: ksPaymentDeadline.tr,
                                //   inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                //   inputType: TextInputType.number,
                                //   maxLength: kNumberInputLength,
                                //   textEditingController: _leaseManageController.addDeadlineTextEditingController,
                                // ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      kH8sizedBox,
                      CustomRequiredText(text: ksPaymentNote.tr),
                      kH8sizedBox,
                      CustomTextField(
                        label: ksWriteHere.tr,
                        maxLines: 5,
                        maxLength: k5LinesInputLength,
                        textEditingController: _leaseManageController.addPaymentNoteTextEditingController,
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
                  _leaseManageController.isEdit.value
                      ? CustomButton(
                          label: ksSaveChanges.tr,
                          onPressed: () => Get.back(),
                        )
                      : CustomButton(
                          label: ksAdd.tr,
                          onPressed: () => Get.back(),
                        ),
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
