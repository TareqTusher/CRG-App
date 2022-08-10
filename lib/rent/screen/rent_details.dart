import 'package:crg_flutter_app/common/widgets/app_bar/custom_appbar.dart';
import 'package:crg_flutter_app/rent/controller/rent_controller.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';

class RentDetails extends StatelessWidget {
  RentDetails({Key? key}) : super(key: key);

  final RentController _rentController = Get.find<RentController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cGrey2Color,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kAppBarHeight),
        child: CustomAppBar(
          title: ksRentDetails,
          onBack: () => Get.back(),
          action: [
            CustomButton(
              label: CRGIcons.edit,
              onPressed: () {
                _rentController.setupEditRentDetails();
                Get.toNamed(krEditRentDetails);
              },
            )
          ],
        ),
      ),
      body: Container(
        padding: const EdgeInsets.only(top: kHorizontalPadding),
        height: height - kAppBarHeight,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: kHorizontalPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomListTile(
                  onPressed: (){
                    //todo:: linkup to property profile
                  },
                  leading: const CircularLeading(icon: CRGIcons.property),
                  title: "Heaven Villa Houston",
                  trailing: Icon(
                    CRGIcons.rightArrow,
                    color: cGrey1Color,
                    size: height > kSmallDeviceSizeLimit ? kIconSize20 : kIconSize16,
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
                      children: [
                        DetailsRowContent(
                          leftText: ksUserName + ':',
                          rightText: "Hasnain Nisann",
                          rightTextStyle: captionTextStyle(cPrimaryColor, isUnderLine: true),
                        ),
                        kH12sizedBox,
                        const DetailsRowContent(leftText: ksLeasedID + ':', rightText: "4"),
                        kH12sizedBox,
                        const DetailsRowContent(leftText: ksTotalAmount + ':', rightText: "\$12000"),
                        kH12sizedBox,
                        const DetailsRowContent(leftText: ksTotalPaid + ':', rightText: "\$12000"),
                        kH12sizedBox,
                        const DetailsRowContent(leftText: ksDueAmount + ':', rightText: "\$8000"),
                        kH12sizedBox,
                        const DetailsRowContent(leftText: ksLate + ':', rightText: "No"),
                        kH12sizedBox,
                        const DetailsRowContent(leftText: ksStatus + ':', rightText: "Paid"),
                        kH12sizedBox,
                        const DetailsRowContent(leftText: ksPaymentConsideration + ':', rightText: "No"),
                        kH12sizedBox,
                        const DetailsRowContent(leftText: ksPaymentDate + ':', rightText: "01-10-2022"),
                        kH12sizedBox,
                        const DetailsRowContent(leftText: ksPaymentMonth + ':', rightText: "October"),
                        kH12sizedBox,
                        const DetailsRowContent(leftText: ksPaymentFor + ':', rightText: "Rent Payment"),
                        kH12sizedBox,
                        const DetailsRowContent(leftText: ksCreatingTime + ':', rightText: "06:14 | 13/07/2021"),
                        kH12sizedBox,
                        const DetailsRowContent(leftText: ksUpdatingTime + ':', rightText: "06:14 | 13/07/2021"),
                      ],
                    ),
                  ),
                ),
                kH16sizedBox,
                Text(ksPaymentNote + ':', style: smallSubTitleTextStyle(cMainBlackColor)),
                kH12sizedBox,
                Container(
                  decoration: BoxDecoration(
                    color: cWhiteColor,
                    borderRadius: k10BorderRadius,
                  ),
                  width: width,
                  child: Padding(
                    padding: const EdgeInsets.all(kSmallPaddingUnit * 4),
                    child: Text(
                      "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Erat lorem aliquam quis mattis eget eu. Eget magna tempus, massa interdum elit convallis aliquet sollicitudin ut. Pharetra ut massa tincidunt elit quisque eget eget mauris. Feugiat duis non amet volutpat. Commodo interdum sapien gravida in odio.",
                      textAlign: TextAlign.justify,
                      style: smallBodyTextStyle(cGrey1Color),
                    ),
                  ),
                ),
                kH20sizedBox,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
