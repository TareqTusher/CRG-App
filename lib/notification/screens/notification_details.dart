import 'package:crg_flutter_app/common/widgets/app_bar/custom_appbar.dart';
import 'package:crg_flutter_app/notification/controller/notification_controller.dart';
import 'package:crg_flutter_app/rent/controller/rent_controller.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';

class NotificationDetails extends StatelessWidget {
  NotificationDetails({Key? key}) : super(key: key);

  final NotificationController _notificationController = Get.find<NotificationController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cGrey2Color,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kAppBarHeight),
        child: CustomAppBar(
          title: ksDetails.tr,
          onBack: () => Get.back(),
          action: [
            CustomButton(
              label: CRGIcons.share,
              onPressed: () => _notificationController.showShareDetailsAlertDialog(context),
            )
          ],
        ),
      ),
      body: Container(
        padding: const EdgeInsets.only(top: kHorizontalPadding),
        height: height - kAppBarHeight,
        child: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: kHorizontalPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(ksNotificationInfo.tr, style: smallSubTitleTextStyle(cMainBlackColor)),
                    kH12sizedBox,
                    Container(
                      decoration: BoxDecoration(
                        color: cWhiteColor,
                        borderRadius: k10BorderRadius,
                      ),
                      width: width,
                      child: Padding(
                        padding: const EdgeInsets.all(kSmallPaddingUnit * 4),
                        child: Column(
                          children: [
                            DetailsRowContent(leftText: ksLeasedID.tr + ':', rightText: "4"),
                            kH12sizedBox,
                            DetailsRowContent(leftText: ksPropertyID.tr + ':', rightText: "\$12000"),
                            kH12sizedBox,
                            DetailsRowContent(leftText: ksCreatingDate.tr + ':', rightText: "\$12000"),
                            kH12sizedBox,
                            DetailsRowContent(leftText: ksCreatingTime.tr + ':', rightText: "\$8000"),
                            kH12sizedBox,
                            DetailsRowContent(leftText: ksUserName.tr + ':', rightText: "No"),
                            kH12sizedBox,
                            DetailsRowContent(leftText: ksActive.tr + ':', rightText: "Paid"),
                            kH12sizedBox,
                            DetailsRowContent(leftText: ksStatus.tr + ':', rightText: "No"),
                          ],
                        ),
                      ),
                    ),
                    kH16sizedBox,
                    Container(
                      decoration: BoxDecoration(
                        color: cWhiteColor,
                        borderRadius: k10BorderRadius,
                      ),
                      width: width,
                      child: Padding(
                        padding: const EdgeInsets.all(kSmallPaddingUnit * 4),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(ksTitle.tr, style: smallSubTitleTextStyle(cMainBlackColor)),
                            kH8sizedBox,
                            Text(
                              "Lorem ipsum dolor sit amet, consectetur adipiscing elit.",
                              textAlign: TextAlign.justify,
                              style: smallBodyTextStyle(cGrey1Color),
                            ),
                            kH12sizedBox,
                            Text(ksDescription.tr, style: smallSubTitleTextStyle(cMainBlackColor)),
                            kH8sizedBox,
                            Text(
                              "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Erat lorem aliquam quis mattis eget eu. Eget magna tempus, massa interdum elit convallis aliquet sollicitudin ut. Pharetra ut massa tincidunt elit quisque eget eget mauris. Feugiat duis non amet volutpat. Commodo interdum sapien gravida in odio.",
                              textAlign: TextAlign.justify,
                              style: smallBodyTextStyle(cGrey1Color),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Expanded(child: kH40sizedBox),
                    CustomButton(
                      label: ksDelete,
                      buttonColor: cWarningColor,
                      onPressed: () => _notificationController.deleteNotificationAlertDialog(context),
                    ),
                    kH40sizedBox,
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
