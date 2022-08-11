import 'dart:ui';

import 'package:crg_flutter_app/common/widgets/app_bar/custom_appbar.dart';
import 'package:crg_flutter_app/notification/controller/notification_controller.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';

class NotificationManage extends StatelessWidget {
  NotificationManage({Key? key}) : super(key: key);

  final NotificationController _notificationController = Get.find<NotificationController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cGrey2Color,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kAppBarHeight),
        child: CustomAppBar(
          hasBackButton: false,
          title: ksNotificationManage.tr,
          action: [
            CustomButton(
              label: CRGIcons.plus,
              onPressed: () {
                _notificationController.setupCreateNewNotification();
                Get.toNamed(krCreateNewNotification);
              },
            )
          ],
        ),
      ),
      body: SizedBox(
        height: height - kAppBarHeight,
        child: Obx(
          () => Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: kHorizontalPadding),
                child: Row(
                  children: [
                    Expanded(
                      child: CustomButton(
                        label: ksToMe.tr,
                        isTextButton: true,
                        onPressed: () => _notificationController.selectedNotificationIndex.value = 0,
                        labelTextStyle: smallSubTitleTextStyle(_notificationController.selectedNotificationIndex.value == 0 ? cPrimaryColor : cGrey1Color),
                      ),
                    ),
                    Expanded(
                      child: CustomButton(
                        label: ksFromMe.tr,
                        isTextButton: true,
                        onPressed: () => _notificationController.selectedNotificationIndex.value = 1,
                        labelTextStyle: smallSubTitleTextStyle(_notificationController.selectedNotificationIndex.value == 1 ? cPrimaryColor : cGrey1Color),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: kHorizontalPadding),
                child: Stack(
                  children: [
                    AnimatedPositioned(
                      width: (width / 2) - 20,
                      height: 1,
                      left: _notificationController.selectedNotificationIndex.value == 0 ? 0 : (width / 2) - 20,
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.fastOutSlowIn,
                      child: Container(width: width / 2, color: cPrimaryColor),
                    ),
                    const CustomDivider(),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: NotificationList(selectedNotificationIndex: _notificationController.selectedNotificationIndex.value),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class NotificationList extends StatelessWidget {
  const NotificationList({
    Key? key,
    required this.selectedNotificationIndex,
  }) : super(key: key);

  final int selectedNotificationIndex;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(kHorizontalPadding, kSmallPaddingUnit * 4, kHorizontalPadding, 0),
      itemCount: selectedNotificationIndex == 0 ? 5 : 4,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (BuildContext listContext, int index) {
        dynamic _item = selectedNotificationIndex == 0
            ? {
                "name": "Electricity Problem",
                "property_name": "Property House of Huston",
                "is_new": true,
              }
            : {
                "name": "Electricity Problem",
                "property_name": "Property House of Huston",
                "is_new": false,
              };
        return Padding(
          padding: EdgeInsets.only(bottom: (index == 4) ? kSmallPaddingUnit * 5 : k8Padding),
          child: CustomListTile(
            onPressed: () => Get.toNamed(krNotificationDetails),
            leading: const CircularLeading(icon: CRGIcons.user),
            isNew: _item["is_new"],
            title: _item["name"],
            subtitle: _item["property_name"],
            trailing: Icon(
              CRGIcons.rightArrow,
              color: cGrey1Color,
              size: height > kSmallDeviceSizeLimit ? kIconSize24 : kIconSize20,
            ),
          ),
        );
      },
    );
  }
}
