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
          title: ksAddNewPayment,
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
                                const CustomRequiredText(text: ksPaymentAmount),
                                kH8sizedBox,
                                CustomTextField(
                                  label: ksPaymentAmount,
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
                                const CustomRequiredText(text: ksDueAmount),
                                kH8sizedBox,
                                CustomTextField(
                                  label: ksDueAmount,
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
                      const CustomRequiredText(text: ksDuePaymentConsider),
                      kH8sizedBox,
                      CustomDropdown(
                        list: const ["Heaven Home Forever", "Heaven Forever"],
                        selected: _rentController.addSelectedPaymentFor,
                        onChange: (v) => _rentController.addSelectedPaymentFor.value = v.toString(),
                      ),
                      kH16sizedBox,
                      const CustomRequiredText(text: ksPaymentNote),
                      kH8sizedBox,
                      CustomTextField(
                        label: ksWriteHere,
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
                  CustomButton(label: ksSave, onPressed: () => Get.back()),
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
