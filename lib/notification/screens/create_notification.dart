import 'package:crg_flutter_app/common/widgets/app_bar/custom_appbar.dart';
import 'package:crg_flutter_app/common/widgets/custom_drop_down.dart';
import 'package:crg_flutter_app/common/widgets/rich_text/custom_required_text.dart';
import 'package:crg_flutter_app/notification/controller/notification_controller.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';

class CreateNewNotification extends StatelessWidget {
  CreateNewNotification({Key? key}) : super(key: key);

  final NotificationController _notificationController = Get.find<NotificationController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cGrey2Color,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kAppBarHeight),
        child: CustomAppBar(
          title: ksCreateNewNotification.tr,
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
                      CustomRequiredText(text: ksLeasedUser.tr),
                      kH8sizedBox,
                      CustomDropdown(
                        list: const ["Houston", "Noor", "Shohag"],
                        selected: _notificationController.createSelectedLeasedUser,
                        onChange: (v) => _notificationController.createSelectedLeasedUser.value = v.toString(),
                      ),
                      kH16sizedBox,
                      Text(ksTitle.tr, style: subTitleTextStyle(cMainBlackColor)),
                      kH8sizedBox,
                      CustomTextField(
                        label: ksWriteTitle.tr,
                        textEditingController: _notificationController.createTitleTextEditingController,
                      ),
                      kH8sizedBox,
                      const CustomRequiredText(text: ksDescription),
                      kH8sizedBox,
                      CustomTextField(
                        label: ksWriteHere,
                        maxLines: 5,
                        maxLength: k5LinesInputLength,
                        textEditingController: _notificationController.createDescriptionTextEditingController,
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
                  CustomButton(label: ksSubmit, onPressed: () => Get.back()),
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
