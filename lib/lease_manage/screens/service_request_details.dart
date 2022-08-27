import 'package:crg_flutter_app/common/widgets/app_bar/custom_appbar.dart';
import 'package:crg_flutter_app/lease_manage/controller/leased_agreement_controller.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';

class ServiceRequestDetails extends StatelessWidget {
  ServiceRequestDetails({Key? key}) : super(key: key);

  final LeaseManageController _leaseManageController = Get.find<LeaseManageController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cGrey2Color,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kAppBarHeight),
        child: CustomAppBar(
          title: ksServiceRequestDetails.tr,
          onBack: () => Get.back(),
          action: [
            CustomButton(
              label: CRGIcons.edit,
              onPressed: () {
                _leaseManageController.setupEditServiceDetails();
                Get.toNamed(krEditServiceDetails);
              },
            ),
          ],
        ),
      ),
      body: SizedBox(
        height: height - kAppBarHeight,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: kHorizontalPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(ksServiceInfo.tr.tr, style: smallSubTitleTextStyle(cMainBlackColor)),
                kH8sizedBox,
                Container(
                  decoration: BoxDecoration(color: cWhiteColor, borderRadius: k10BorderRadius),
                  width: width,
                  child: Padding(
                    padding: const EdgeInsets.all(kSmallPaddingUnit * 4),
                    child: Column(
                      children: [
                        DetailsRowContent(leftText: ksUserName.tr, rightText: "Hasnain Nisann"),
                        kH12sizedBox,
                        DetailsRowContent(leftText: ksPropertyName.tr, rightText: "4"),
                        kH12sizedBox,
                        DetailsRowContent(leftText: ksCreatingTime.tr, rightText: "\$12000"),
                        kH12sizedBox,
                        DetailsRowContent(leftText: ksUpdatingTime.tr, rightText: "\$12000"),
                        kH12sizedBox,
                        DetailsRowContent(leftText: ksLeasedID.tr, rightText: "\$8000"),
                        kH12sizedBox,
                        DetailsRowContent(leftText: ksActive.tr, rightText: "No"),
                        kH12sizedBox,
                        DetailsRowContent(leftText: ksStatus.tr, rightText: "Paid"),
                        kH12sizedBox,
                        DetailsRowContent(leftText: ksCost.tr, rightText: "No"),
                        kH12sizedBox,
                        DetailsRowContent(leftText: ksUserPay.tr, rightText: "01-10-2022"),
                      ],
                    ),
                  ),
                ),
                kH16sizedBox,
                Container(
                  decoration: BoxDecoration(color: cWhiteColor, borderRadius: k10BorderRadius),
                  width: width,
                  child: Padding(
                    padding: const EdgeInsets.all(kSmallPaddingUnit * 4),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(ksTitle.tr, style: smallSubTitleTextStyle(cMainBlackColor)),
                        kH8sizedBox,
                        Text(
                          "Lorem ipsum dolor sit amet.",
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
                        kH12sizedBox,
                        Text(ksNote.tr, style: smallSubTitleTextStyle(cMainBlackColor)),
                        kH8sizedBox,
                        Text(
                          "Lorem ipsum dolor sit amet.",
                          textAlign: TextAlign.justify,
                          style: smallBodyTextStyle(cGrey1Color),
                        ),
                      ],
                    ),
                  ),
                ),
                kH40sizedBox,
                CustomButton(
                  label: ksDelete.tr,
                  buttonColor: cWarningColor,
                  onPressed: () => _leaseManageController.deleteAlertDialog(context: context, isServiceRequest: true),
                ),
                kH40sizedBox,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
