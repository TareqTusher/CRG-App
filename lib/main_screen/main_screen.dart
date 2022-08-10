import 'package:crg_flutter_app/application_manage/controller/application_manage_controller.dart';
import 'package:crg_flutter_app/application_manage/screens/application_manage.dart';
import 'package:crg_flutter_app/common/controllers/global_controller.dart';
import 'package:crg_flutter_app/home/controller/home_controller.dart';
import 'package:crg_flutter_app/rent/controller/rent_controller.dart';
import 'package:crg_flutter_app/rent/screen/rent_list.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';

class MainScreen extends StatelessWidget {
  MainScreen({Key? key}) : super(key: key);

  final GlobalController _globalController = Get.find<GlobalController>();
  final List _bodyList = [HomeWidget(), RentList(), ApplicationManage(), RentList(), RentList()];

  @override
  Widget build(BuildContext context) {
    heightWidthKeyboardValue(context);
    return Obx(
      () => Scaffold(
        backgroundColor: cGrey2Color,
        body: _bodyList[_globalController.selectedBottomIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          iconSize: height > kSmallDeviceSizeLimit ? kIconSize20 : kIconSize16,
          selectedIconTheme: const IconThemeData(color: cPrimaryColor),
          unselectedIconTheme: const IconThemeData(color: cGrey1Color),
          selectedLabelStyle: smallBodyTextStyle(cPrimaryColor),
          unselectedLabelStyle: smallBodyTextStyle(cGrey1Color),
          type: BottomNavigationBarType.fixed,
          backgroundColor: cWhiteColor,
          items: <BottomNavigationBarItem>[
            BottomNavigationBarItem(icon: Icon(_globalController.selectedBottomIndex.value != 0 ? CRGIcons.homeOutline : CRGIcons.homeFilled), label: ksHome),
            BottomNavigationBarItem(icon: Icon(_globalController.selectedBottomIndex.value != 1 ? CRGIcons.rentOutlined : CRGIcons.rentFilled), label: ksRent),
            BottomNavigationBarItem(
                icon: Icon(_globalController.selectedBottomIndex.value != 2 ? CRGIcons.applicationManageOutlined : CRGIcons.applicationManageFilled), label: ksApplication),
            BottomNavigationBarItem(
                icon: Icon(_globalController.selectedBottomIndex.value != 3 ? CRGIcons.notificationOutlined : CRGIcons.notificationFilled), label: ksNotification),
            BottomNavigationBarItem(icon: Icon(_globalController.selectedBottomIndex.value != 4 ? CRGIcons.moreOutlined : CRGIcons.moreFilled), label: ksMore)
          ],
          currentIndex: _globalController.selectedBottomIndex.value,
          onTap: (int i) {
            if (_globalController.selectedBottomIndex.value == 0) {
              Get.delete<HomeController>();
            } else if (_globalController.selectedBottomIndex.value == 1) {
              Get.delete<RentController>();
            } else if (_globalController.selectedBottomIndex.value == 2) {
              Get.delete<ApplicationManageController>();
            }
            _globalController.selectedBottomIndex.value = i;

            if (_globalController.selectedBottomIndex.value == 0) {
              Get.find<HomeController>();
            } else if (_globalController.selectedBottomIndex.value == 1) {
              Get.find<RentController>();
            } else if (_globalController.selectedBottomIndex.value == 2) {
              Get.find<ApplicationManageController>();
            }
          },
          fixedColor: cPrimaryColor,
        ),
      ),
    );
  }
}
