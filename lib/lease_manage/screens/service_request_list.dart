import 'package:crg_flutter_app/common/widgets/app_bar/custom_appbar.dart';
import 'package:crg_flutter_app/lease_manage/controller/leased_agreement_controller.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';

class ServiceRequestList extends StatelessWidget {
  ServiceRequestList({Key? key}) : super(key: key);

  final LeaseManageController _leasedManageController = Get.find<LeaseManageController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cGrey2Color,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kAppBarHeight),
        child: CustomAppBar(
          title: ksServiceRequestList.tr,
          onBack: () => Get.back(),
          action: [
            CustomButton(
              label: CRGIcons.edit,
              onPressed: () {},
            )
          ],
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: kHorizontalPadding),
        itemCount: 5,
        itemBuilder: (BuildContext listContext, int index) {
          return Padding(
            padding: EdgeInsets.only(bottom: (index == 14) ? kSmallPaddingUnit * 5 : k8Padding),
            child: CustomListTile(
              onPressed: () => Get.toNamed(krLeasedAgreementDetails),
              leading: const CircularLeading(icon: CRGIcons.property),
              title: "Electricity Problem",
              subtitle: "20/20/2022",
              trailing: Icon(
                CRGIcons.rightArrow,
                color: cGrey1Color,
                size: height > kSmallDeviceSizeLimit ? kIconSize24 : kIconSize20,
              ),
            ),
          );
        },
      ),
    );
  }
}
