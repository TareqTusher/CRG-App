import 'package:crg_flutter_app/common/widgets/app_bar/custom_appbar.dart';
import 'package:crg_flutter_app/common/widgets/custom_drop_down.dart';
import 'package:crg_flutter_app/common/widgets/rich_text/custom_required_text.dart';
import 'package:crg_flutter_app/lease_manage/controller/leased_agreement_controller.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';

class EditServiceDetails extends StatelessWidget {
  EditServiceDetails({Key? key}) : super(key: key);

  final LeaseManageController _leaseManageController = Get.find<LeaseManageController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kAppBarHeight),
        child: CustomAppBar(
          title: ksEditDetails.tr,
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
                      CustomRequiredText(text: ksServiceRequestStatus.tr),
                      kH8sizedBox,
                      CustomDropdown(
                        list: const ["Complete", "Deleted"],
                        selected: _leaseManageController.serviceRequestSelectedStatus,
                        onChange: (v) => _leaseManageController.serviceRequestSelectedStatus.value = v.toString(),
                      ),
                      kH12sizedBox,
                      CustomRequiredText(text: ksServiceNote.tr),
                      kH8sizedBox,
                      CustomTextField(
                        label: ksWriteHere.tr,
                        maxLines: 5,
                        maxLength: k5LinesInputLength,
                        textEditingController: _leaseManageController.serviceNoteTextEditingController,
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
                  CustomButton(
                    label: ksSubmit.tr,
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
