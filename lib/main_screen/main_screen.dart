import 'package:crg_flutter_app/application_manage/controller/application_manage_controller.dart';
import 'package:crg_flutter_app/application_manage/screens/application_manage.dart';
import 'package:crg_flutter_app/common/common_imports.dart';
import 'package:crg_flutter_app/home/controller/home_controller.dart';
import 'package:crg_flutter_app/home/screen/home_page.dart';
import 'package:crg_flutter_app/notification/controller/notification_controller.dart';
import 'package:crg_flutter_app/notification/screens/notification_manage.dart';
import 'package:crg_flutter_app/notification/test.dart';
import 'package:crg_flutter_app/lease_manage/screens/leased_property.dart';
import 'package:crg_flutter_app/rent/controller/rent_controller.dart';
import 'package:crg_flutter_app/rent/screen/rent_list.dart';

class MainScreen extends StatelessWidget {
  MainScreen({Key? key}) : super(key: key);

  final GlobalController _globalController = Get.find<GlobalController>();
  final List _bodyList = [HomeWidget(), SampleAnimation(), RentList(), NotificationManage(), LeasedProperty()];
  //todo:: need to add more page after implementation

  @override
  Widget build(BuildContext context) {
    heightWidthKeyboardValue(context);
    return Obx(
      () => Scaffold(
        backgroundColor: cGrey2Color,
        body: _bodyList[_globalController.selectedBottomIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          iconSize: height > kSmallDeviceSizeLimit ? kIconSize24 : kIconSize20,
          selectedIconTheme: const IconThemeData(color: cPrimaryColor),
          unselectedIconTheme: const IconThemeData(color: cGrey1Color),
          selectedLabelStyle: smallBodyTextStyle(cPrimaryColor),
          unselectedLabelStyle: smallBodyTextStyle(cGrey1Color),
          type: BottomNavigationBarType.fixed,
          backgroundColor: cWhiteColor,
          items: <BottomNavigationBarItem>[
            BottomNavigationBarItem(icon: Icon(_globalController.selectedBottomIndex.value != 0 ? CRGIcons.homeOutline : CRGIcons.homeOutline), label: ksHome.tr),
            BottomNavigationBarItem(icon: Icon(_globalController.selectedBottomIndex.value != 1 ? CRGIcons.rentOutlined : CRGIcons.rentOutlined), label: ksRent.tr),
            BottomNavigationBarItem(
                icon: Icon(_globalController.selectedBottomIndex.value != 2 ? CRGIcons.applicationManageOutlined : CRGIcons.applicationManageOutlined), label: ksApplication.tr),
            BottomNavigationBarItem(
                icon: Icon(_globalController.selectedBottomIndex.value != 3 ? CRGIcons.notificationOutlined : CRGIcons.notificationOutlined), label: ksNotification.tr),
            BottomNavigationBarItem(icon: Icon(_globalController.selectedBottomIndex.value != 4 ? CRGIcons.moreOutlined : CRGIcons.moreOutlined), label: ksMore.tr)
          ],
          currentIndex: _globalController.selectedBottomIndex.value,
          onTap: (int i) {
            if (_globalController.selectedBottomIndex.value == 0) {
              Get.delete<HomeController>();
            } else if (_globalController.selectedBottomIndex.value == 1) {
              Get.delete<RentController>();
            } else if (_globalController.selectedBottomIndex.value == 3) {
              Get.delete<NotificationController>();
            }
            _globalController.selectedBottomIndex.value = i;

            if (_globalController.selectedBottomIndex.value == 0) {
              Get.find<HomeController>();
            } else if (_globalController.selectedBottomIndex.value == 1) {
              Get.find<RentController>();
            } else if (_globalController.selectedBottomIndex.value == 3) {
              Get.find<NotificationController>();
            }
          },
          fixedColor: cPrimaryColor,
        ),
      ),
    );
  }
}
