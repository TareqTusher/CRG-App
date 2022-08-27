import 'package:crg_flutter_app/common/widgets/app_bar/custom_appbar.dart';
import 'package:crg_flutter_app/common/widgets/custom_drop_down.dart';
import 'package:crg_flutter_app/common/widgets/rich_text/custom_required_text.dart';
import 'package:crg_flutter_app/rent/controller/rent_controller.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';

class AddRent extends StatelessWidget {
  AddRent({Key? key}) : super(key: key);

  final RentController _rentController = Get.find<RentController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cGrey2Color,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kAppBarHeight),
        child: CustomAppBar(
          title: ksAddNewPayment.tr,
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
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomRequiredText(text: ksPaymentAmount.tr),
                                kH8sizedBox,
                                CustomTextField(
                                  label: ksPaymentAmount.tr,
                                  maxLength: kNumberInputLength,
                                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                  inputType: TextInputType.number,
                                  textEditingController: _rentController.addPaymentAmountTextEditingController,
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
                                  textEditingController: _rentController.addDueAmountTextEditingController,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      kH8sizedBox,
                      CustomRequiredText(text: ksPaymentFor.tr),
                      kH8sizedBox,
                      CustomDropdown(
                        list: const ["Heaven Home Forever", "Heaven Forever"],
                        selected: _rentController.addSelectedPaymentFor,
                        onChange: (v) => _rentController.addSelectedPaymentFor.value = v.toString(),
                      ),
                      kH16sizedBox,
                      CustomRequiredText(text: ksPaymentNote.tr),
                      kH8sizedBox,
                      CustomTextField(
                        label: ksWriteHere.tr,
                        maxLines: 5,
                        maxLength: k5LinesInputLength,
                        textEditingController: _rentController.addPaymentNoteTextEditingController,
                      ),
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
                  CustomButton(label: ksSave.tr, onPressed: () => Get.back()),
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
