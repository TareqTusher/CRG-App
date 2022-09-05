import 'package:crg_flutter_app/common/common_imports.dart';
import 'package:crg_flutter_app/rent/controller/rent_controller.dart';

class RentList extends StatelessWidget {
  RentList({Key? key, this.isHistory = false}) : super(key: key);

  final bool isHistory;
  final RentController _rentController = Get.find<RentController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cGrey2Color,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kAppBarHeight),
        child: CustomAppBar(
          onBack: isHistory ? () => Get.back() : null,
          // title: isHistory ? ksRentPaymentHistory.tr : ksRentList.tr,
          title: ksRentList.tr,
          action: [
            CustomButton(
              label: CRGIcons.plus,
              onPressed: () {
                _rentController.setupAddRentDetails();
                Get.toNamed(krAddRent);
              },
            )
          ],
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: kHorizontalPadding),
        itemCount: 15,
        itemBuilder: (BuildContext listContext, int index) {
          return Padding(
            padding: EdgeInsets.only(bottom: (index == 14) ? kSmallPaddingUnit * 5 : k8Padding),
            child: CustomListTile(
              onPressed: () => Get.toNamed(krRentDetails),
              leading: const CircularLeading(icon: CRGIcons.property),
              title: "Heaven Villa Houston",
              subtitle: "21/07/2022",
              trailing: Row(
                children: [
                  Text('Due', style: captionTextStyle(cGrey1Color)),
                  kW16sizedBox,
                  Icon(
                    CRGIcons.rightArrow,
                    color: cGrey1Color,
                    size: height > kSmallDeviceSizeLimit ? kIconSize24 : kIconSize20,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
