import 'package:crg_flutter_app/common/common_imports.dart';

class ApplicationManageController extends GetxController {
  /*
  |--------------------------------------------------------------------------
  | //! info:: more application details
  |--------------------------------------------------------------------------
  */
  final TextEditingController remarkTextEditingController = TextEditingController();
  void addRemarkAlertDialog(context) {
    remarkTextEditingController.clear();
    showAlertDialog(
      context: context,
      child: CustomAlertDialog(
        title: ksAddRemarks,
        onClose: () => Get.back(),
        addContent: CustomTextField(
          label: ksWriteHere,
          maxLength: k5LinesInputLength,
          maxLines: 5,
          textEditingController: remarkTextEditingController,
        ),
        actions: [CustomButton(label: ksSave, buttonWidth: width / 2.5, onPressed: () {})],
      ),
    );
  }

  void deleteApplicationAlertDialog(context) => showAlertDialog(
        context: context,
        child: CustomAlertDialog(
          title: ksConfirmation,
          onClose: () => Get.back(),
          addContent: Padding(
            padding: const EdgeInsets.symmetric(vertical: kSmallPaddingUnit * 2),
            child: Text(
              ksWouldYouLikeToDeleteTheApplication,
              textAlign: TextAlign.center,
              style: bodyTextStyle(cGrey1Color),
            ),
          ),
          actions: [CustomButton(label: ksDelete, buttonColor: cWarningColor, buttonWidth: width / 2.5, onPressed: () {})],
        ),
      );

  final RxInt selectedMoreDetailsExpansionTile = RxInt(0);
  void setupMoreApplicationDetails() => selectedMoreDetailsExpansionTile.value = 0;
  List extensionTileTitle = [ksCurrentResidence.tr, ksCurrentEmploymentInformation.tr, ksPreviousEmploymentInformation.tr, ksEmergencyContact.tr, ksAction.tr];
  List extensionTileContent() {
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
}
