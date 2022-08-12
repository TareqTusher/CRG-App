import 'package:crg_flutter_app/common/controllers/global_controller.dart';
import 'package:crg_flutter_app/common/widgets/app_bar/custom_appbar.dart';
import 'package:crg_flutter_app/lease_manage/controller/leased_agreement_controller.dart';
import 'package:crg_flutter_app/rent/controller/rent_controller.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';

class LeasedAgreementDetails extends StatelessWidget {
  LeasedAgreementDetails({Key? key}) : super(key: key);

  final LeaseManageController _leaseManageController = Get.find<LeaseManageController>();
  final GlobalController _globalController = Get.find<GlobalController>();
  final List popupMenuList = [ksRent.tr, ksServiceHistory.tr, ksNotificationHistory.tr];
  final PageController _pageController = PageController(initialPage: 1, viewportFraction: .6);
  final List images = [
    "assets/image/Screenshot.png",
    "assets/image/Screenshot.png",
    "assets/image/Screenshot.png",
  ];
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
              label: CRGIcons.edit,
              onPressed: () {
                _leaseManageController.setupEditLeasedAgreement();
                Get.toNamed(krAddLeasedAgreement);
              },
            ),
            ClipOval(
              child: PopupMenuButton(
                offset: const Offset(0, kAppBarHeight - 15),
                elevation: kCommonElevation,
                padding: EdgeInsets.zero,
                color: cWhiteColor,
                shape: RoundedRectangleBorder(borderRadius: k8BorderRadius),
                child: ClipOval(child: CustomButton(label: CRGIcons.menuIcon)),
                itemBuilder: (context) => [
                  for (int i = 0; i < 3; i++)
                    PopupMenuItem<int>(
                      padding: EdgeInsets.zero,
                      height: 10,
                      value: i,
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: kSmallPaddingUnit * 2),
                            child: Text(popupMenuList[i], textAlign: TextAlign.center, style: bodyTextStyle(cMainBlackColor)),
                          ),
                          CustomDivider(color: (i < 2) ? cGrey3Color : cTransparentColor),
                        ],
                      ),
                    ),
                ],
                onSelected: (item) {
                  if (item == 0) {
                    _globalController.selectedBottomIndex.value = 1;
                    Get.toNamed(krMainScreen);
                  } else if (item == 1) {
                    Get.toNamed(krServiceRequestList);
                  } else {
                    _globalController.selectedBottomIndex.value = 3;
                    Get.toNamed(krMainScreen);
                  }
                },
              ),
            ),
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
                //todo:: need to improve requirement of image slider
                SizedBox(
                  height: 200,
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: images.length,
                    itemBuilder: (pageViewContext, position) {
                      return imageSlider(position);
                    },
                  ),
                ),
                Text(ksLeaseAgreementInfo.tr.tr, style: smallSubTitleTextStyle(cMainBlackColor)),
                kH8sizedBox,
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
                          leftText: ksUserName.tr,
                          rightText: "Hasnain Nisann",
                          rightTextStyle: captionTextStyle(cPrimaryColor, isUnderLine: true),
                        ),
                        kH12sizedBox,
                        DetailsRowContent(
                          leftText: ksPropertyName.tr,
                          rightText: "4",
                          rightTextStyle: captionTextStyle(cPrimaryColor, isUnderLine: true),
                        ),
                        kH12sizedBox,
                        DetailsRowContent(leftText: ksCreatingTime.tr, rightText: "\$12000"),
                        kH12sizedBox,
                        DetailsRowContent(leftText: ksUpdatingTime.tr, rightText: "\$12000"),
                        kH12sizedBox,
                        DetailsRowContent(leftText: ksApplicationID.tr, rightText: "\$8000"),
                        kH12sizedBox,
                        DetailsRowContent(leftText: ksActive.tr, rightText: "No"),
                        kH12sizedBox,
                        DetailsRowContent(leftText: ksRentFrom.tr, rightText: "Paid"),
                        kH12sizedBox,
                        DetailsRowContent(leftText: ksRentTo.tr, rightText: "No"),
                        kH12sizedBox,
                        DetailsRowContent(leftText: ksPaymentDeadline.tr, rightText: "01-10-2022"),
                        kH12sizedBox,
                        DetailsRowContent(leftText: ksRentAmount.tr, rightText: "October"),
                        kH12sizedBox,
                        DetailsRowContent(leftText: ksDepositAmount.tr, rightText: "Rent Payment"),
                        kH12sizedBox,
                        DetailsRowContent(leftText: ksLateFeeAmount.tr, rightText: "06:14 | 13/07/2021"),
                      ],
                    ),
                  ),
                ),
                kH16sizedBox,
                Text(ksPaymentNote.tr, style: smallSubTitleTextStyle(cMainBlackColor)),
                kH8sizedBox,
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
                kH16sizedBox,
                Text(ksApplicationDetails.tr, style: smallSubTitleTextStyle(cMainBlackColor)),
                kH8sizedBox,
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
                        DetailsRowContent(leftText: ksFirstName.tr, rightText: "Hasnain Nisann"),
                        kH12sizedBox,
                        DetailsRowContent(leftText: ksLastName.tr, rightText: "4"),
                        kH12sizedBox,
                        DetailsRowContent(leftText: ksEmail.tr, rightText: "\$12000"),
                        kH12sizedBox,
                        DetailsRowContent(leftText: ksPhoneNumber.tr, rightText: "\$12000"),
                        kH12sizedBox,
                        DetailsRowContent(leftText: ksSocialSecurityNumber.tr, rightText: "\$8000"),
                        kH12sizedBox,
                        DetailsRowContent(leftText: ksDrivingLicense.tr, rightText: "No"),
                        kH12sizedBox,
                        DetailsRowContent(leftText: ksDateOfBirth.tr, rightText: "Paid"),
                        kH12sizedBox,
                        DetailsRowContent(leftText: ksExpectedMovingDate.tr, rightText: "No"),
                        kH12sizedBox,
                        DetailsRowContent(leftText: ksPropertyName.tr, rightText: "01-10-2022"),
                      ],
                    ),
                  ),
                ),
                kH40sizedBox,
                CustomButton(label: ksDelete.tr, buttonColor: cWarningColor, onPressed: () {}),
                kH40sizedBox,
              ],
            ),
          ),
        ),
      ),
    );
  }

  imageSlider(int index) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: AnimatedBuilder(
        animation: _pageController,
        builder: (animatedBuilderContext, widget) {
          double value = 1;
          if (_pageController.position.hasContentDimensions) {
            value = _pageController.page! - index;
            value = (1 - (value.abs() * 0.3)).clamp(0.0, 1.0);
          }
          return SizedBox(
            height: Curves.easeInOut.transform(value) * 200,
            width: Curves.easeInOut.transform(value) * width,
            child: Center(child: widget),
          );
        },
        child: Image.asset(
          images[index],
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
