import 'package:crg_flutter_app/application_manage/application_manage_imports.dart';
import 'package:crg_flutter_app/common/common_imports.dart';

class ApplicantMoreDetails extends StatelessWidget {
  ApplicantMoreDetails({Key? key, required this.title}) : super(key: key);

  final ApplicationManageController _applicationManageController = Get.find<ApplicationManageController>();
  final String title;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cGrey2Color,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kAppBarHeight),
        child: CustomAppBar(
          title: title,
          onBack: () => Get.back(),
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
                CustomListTile(
                  leading: const CircularLeading(icon: CRGIcons.user),
                  title: title,
                ),
                kH16sizedBox,
                Obx(
                  () => ListView.builder(
                    itemCount: 5,
                    key: Key('builder ${_applicationManageController.selectedMoreDetailsExpansionTile.toString()}'),
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    padding: const EdgeInsets.all(0.0),
                    itemBuilder: (BuildContext context, int index) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: kSmallPaddingUnit * 4),
                        child: CustomExpansionTile(
                          title: _applicationManageController.extensionTileTitle[index],
                          selected: _applicationManageController.selectedMoreDetailsExpansionTile,
                          index: index,
                          expansionTileChildren: _extensionTileContent()[index],
                        ),
                      );
                    },
                  ),
                ),
                kH4sizedBox,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
List _extensionTileContent() {
  return [
    Column(
      children: [
        DetailsRowContent(leftText: ksStreetAddress.tr + ':', rightText: "Hasnain"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksCity.tr + ':', rightText: "Nisann"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksState.tr + ':', rightText: "hasnain@gmail.com"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksZIPCode.tr + ':', rightText: "01232904832"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksLandlord.tr + ':', rightText: "01232904832"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksLandlordPhoneNumber.tr + ':', rightText: "1321908321"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksLandlordCity.tr + ':', rightText: "32432049"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksLandlordState.tr + ':', rightText: "1997-03-03"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksLandlordsAreaZipCode.tr + ':', rightText: "2022-08-12"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksReasonForVacating.tr + ':', rightText: "Heaven Home Forever"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksHaveYouGiveLegalNoticeToVacate.tr, rightText: "Yes"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksStatusOfCurrentResidence.tr + ':', rightText: "Heaven Home Forever"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksMoveInDate.tr + ':', rightText: "2022-08-12"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksMoveOutDate.tr + ':', rightText: "2022-08-12"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksMonthlyRent.tr + ':', rightText: "Heaven Home Forever"),
      ],
    ),
    Column(
      children: [
        DetailsRowContent(leftText: ksCurrentEmployer.tr + ':', rightText: "Hasnain"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksPosition.tr + ':', rightText: "Nisann"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksPhoneNumber.tr + ':', rightText: "hasnain@gmail.com"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksSupervisorsName.tr + ':', rightText: "01232904832"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksSalaryPerMonth.tr + ':', rightText: "01232904832"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksDateOfHire.tr + ':', rightText: "1321908321"),
      ],
    ),
    Column(
      children: [
        DetailsRowContent(leftText: ksPreviousEmployer.tr + ':', rightText: "Hasnain"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksPosition.tr + ':', rightText: "Nisann"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksPhoneNumber.tr + ':', rightText: "hasnain@gmail.com"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksSupervisorsName.tr + ':', rightText: "01232904832"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksSalaryPerMonth.tr + ':', rightText: "01232904832"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksStartingDate.tr + ':', rightText: "1321908321"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksEndingDate.tr + ':', rightText: "32432049"),
      ],
    ),
    Column(
      children: [
        DetailsRowContent(leftText: ksName.tr + ':', rightText: "Hasnain"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksRelation.tr + ':', rightText: "Nisann"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksAddress.tr + ':', rightText: "hasnain@gmail.com"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksPhoneNumber.tr + ':', rightText: "01232904832"),
      ],
    ),
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(ksApplicationRemarks, style: bodyTextStyle(cMainBlackColor)),
        kH12sizedBox,
        Text(
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Erat lorem aliquam quis mattis eget eu. Eget magna tempus, massa interdum elit convallis aliquet sollicitudin ut. Pharetra ut massa tincidunt elit quisque eget eget mauris. Feugiat duis non amet volutpat. Commodo interdum sapien gravida in odio.",
          textAlign: TextAlign.justify,
          style: smallBodyTextStyle(cGrey1Color),
        ),
        kH20sizedBox,
        Row(
          children: [
            Expanded(
              child: CustomButton(
                label: Text(ksReject, style: subTitleTextStyle(cWarningColor)),
                borderColor: cWarningColor,
                buttonColor: cWhiteColor,
                onPressed: () {},
              ),
            ),
            kW60sizedBox,
            Expanded(child: CustomButton(label: ksAccept, onPressed: () {})),
          ],
        )
      ],
    ),
  ];
}
