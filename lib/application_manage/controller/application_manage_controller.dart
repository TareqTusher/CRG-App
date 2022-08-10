import 'package:crg_flutter_app/utils/constants/imports.dart';

class ApplicationManageController extends GetxController {
  final RxInt selectedMoreDetailsExpansionTile = RxInt(0);
  Widget extensionTileContent() {
    return Column(
      children: const [
        DetailsRowContent(leftText: ksStreetAddress + ':', rightText: "Hasnain"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksCity + ':', rightText: "Nisann"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksState + ':', rightText: "hasnain@gmail.com"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksZIPCode + ':', rightText: "01232904832"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksLandlordPhoneNumber + ':', rightText: "1321908321"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksLandlordCity + ':', rightText: "32432049"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksLandlordState + ':', rightText: "1997-03-03"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksLandlordsAreaZipCode + ':', rightText: "2022-08-12"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksReasonForVacating + ':', rightText: "Heaven Home Forever"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksHaveYouGiveLegalNoticeToVacate + ':', rightText: "Heaven Home Forever"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksStatusOfCurrentResidence + ':', rightText: "Heaven Home Forever"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksMoveInDate + ':', rightText: "Heaven Home Forever"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksMoveOutDate + ':', rightText: "Heaven Home Forever"),
        kH12sizedBox,
        DetailsRowContent(leftText: ksMonthlyRent + ':', rightText: "Heaven Home Forever"),
      ],
    );
  }
}
