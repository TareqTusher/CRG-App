import 'package:crg_flutter_app/common/widgets/app_bar/custom_appbar.dart';
import 'package:crg_flutter_app/common/widgets/rich_text/custom_required_text.dart';
import 'package:crg_flutter_app/rent/controller/rent_controller.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';

class EditRentDetails extends StatelessWidget {
  EditRentDetails({Key? key}) : super(key: key);

  final RentController _rentController = Get.find<RentController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cGrey2Color,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kAppBarHeight),
        child: CustomAppBar(
          title: ksEditDetails,
          onBack: () => Get.back(),
        ),
      ),
      body: Container(
        padding: const EdgeInsets.only(top: kHorizontalPadding),
        height: height - kAppBarHeight,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: kHorizontalPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CustomRequiredText(text: ksUser),
                kH8sizedBox,
                CustomTextField(
                  label: ksUser,
                  textEditingController: _rentController.userTextEditingController,
                ),
                kH16sizedBox,
                const CustomRequiredText(text: ksProperty),
                kH8sizedBox,
                CustomTextField(
                  label: ksProperty,
                  textEditingController: _rentController.propertyTextEditingController,
                ),
                kH16sizedBox,
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const CustomRequiredText(text: ksPaidAmount),
                          kH8sizedBox,
                          CustomTextField(
                            label: ksPaidAmount,
                            textEditingController: _rentController.paidAmountTextEditingController,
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
                            textEditingController: _rentController.dueAmountTextEditingController,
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
                          const CustomRequiredText(text: ksMonth),
                          kH8sizedBox,
                          CustomTextField(
                            label: ksMonth,
                            textEditingController: _rentController.monthTextEditingController,
                          ),
                        ],
                      ),
                    ),
                    kW20sizedBox,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const CustomRequiredText(text: ksPaymentDate),
                          kH8sizedBox,
                          CustomTextField(
                            label: ksPaymentDate,
                            textEditingController: _rentController.paymentDateTextEditingController,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                kH16sizedBox,
                const CustomRequiredText(text: ksDuePaymentConsider),
                kH8sizedBox,
                CustomTextField(
                  label: ksDuePaymentConsider,
                  textEditingController: _rentController.duePaymentConsiderTextEditingController,
                ),
                kH16sizedBox,
                const CustomRequiredText(text: ksPaymentNote),
                kH8sizedBox,
                CustomTextField(
                  label: ksWriteHere,
                  maxLines: 5,
                  maxLength: k5LinesInputLength,
                  textEditingController: _rentController.paymentNoteTextEditingController,
                ),
                kH12sizedBox,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
