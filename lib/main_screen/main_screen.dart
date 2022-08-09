import 'package:crg_flutter_app/home/controller/home_controller.dart';
import 'package:crg_flutter_app/rent/controller/rent_controller.dart';
import 'package:crg_flutter_app/rent/screen/rent_page.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';

class MainScreen extends StatelessWidget {
  MainScreen({Key? key}) : super(key: key);

  final RxInt _selectedBottomIndex = RxInt(0);

  final List _bodyList = [HomeWidget(), RentWidget(), RentWidget(), RentWidget(), RentWidget()];

  @override
  Widget build(BuildContext context) {
    heightWidthKeyboardValue(context);
    return Obx(
      () => Scaffold(
        backgroundColor: cGrey2Color,
        body: _bodyList[_selectedBottomIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          iconSize: height > kSmallDeviceSizeLimit ? kIconSize20 : kIconSize16,
          selectedIconTheme: const IconThemeData(color: cPrimaryColor),
          unselectedIconTheme: const IconThemeData(color: cGrey1Color),
          selectedLabelStyle: smallBodyTextStyle(cPrimaryColor),
          unselectedLabelStyle: smallBodyTextStyle(cGrey1Color),
          type: BottomNavigationBarType.fixed,
          backgroundColor: cWhiteColor,
          items: <BottomNavigationBarItem>[
            BottomNavigationBarItem(icon: Icon(_selectedBottomIndex.value != 0 ? CRGIcons.homeOutline : CRGIcons.homeFilled), label: ksHome),
            BottomNavigationBarItem(icon: Icon(_selectedBottomIndex.value != 1 ? CRGIcons.rentOutlined : CRGIcons.rentFilled), label: ksRent),
            BottomNavigationBarItem(icon: Icon(_selectedBottomIndex.value != 2 ? CRGIcons.applicationManageOutlined : CRGIcons.applicationManageFilled), label: ksApplication),
            BottomNavigationBarItem(icon: Icon(_selectedBottomIndex.value != 3 ? CRGIcons.notificationOutlined : CRGIcons.notificationFilled), label: ksNotification),
            BottomNavigationBarItem(icon: Icon(_selectedBottomIndex.value != 4 ? CRGIcons.moreOutlined : CRGIcons.moreFilled), label: ksMore)
          ],
          currentIndex: _selectedBottomIndex.value,
          onTap: (int i) {
            if (_selectedBottomIndex.value == 0) {
              Get.delete<HomeController>();
            } else if (_selectedBottomIndex.value == 1) {
              Get.delete<RentController>();
            }
            _selectedBottomIndex.value = i;

            if (_selectedBottomIndex.value == 0) {
              Get.find<HomeController>();
            } else if (_selectedBottomIndex.value == 1) {
              Get.find<RentController>();
            }
          },
          fixedColor: cPrimaryColor,
        ),
      ),
    );
  }
}
