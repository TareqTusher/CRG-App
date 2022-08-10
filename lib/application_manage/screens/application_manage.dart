import 'package:crg_flutter_app/application_manage/controller/application_manage_controller.dart';
import 'package:crg_flutter_app/common/widgets/app_bar/custom_appbar.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';

class ApplicationManage extends StatelessWidget {
  ApplicationManage({Key? key}) : super(key: key);

  final ApplicationManageController _applicationManageController = Get.find<ApplicationManageController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cGrey2Color,
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(kAppBarHeight),
        child: CustomAppBar(hasBackButton: false, title: ksApplicationManage),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: kSmallPaddingUnit * 5),
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: kHorizontalPadding),
          itemCount: 5,
          itemBuilder: (BuildContext listContext, int index) {
            return Padding(
              padding: EdgeInsets.only(bottom: (index == 14) ? kSmallPaddingUnit * 5 : k8Padding),
              child: CustomListTile(
                onPressed: () => Get.toNamed(krApplicationDetails),
                leading: const CircularLeading(icon: CRGIcons.user),
                isNew: true,
                title: "Shohag Noor",
                subtitle: "Property House of Huston",
                trailing: Icon(
                  CRGIcons.rightArrow,
                  color: cGrey1Color,
                  size: height > kSmallDeviceSizeLimit ? kIconSize20 : kIconSize16,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
