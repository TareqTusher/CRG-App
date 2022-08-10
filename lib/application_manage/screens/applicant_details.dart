import 'package:crg_flutter_app/application_manage/application_manage_imports.dart';
import 'package:crg_flutter_app/common/common_imports.dart';

class ApplicantDetails extends StatelessWidget {
  ApplicantDetails({Key? key}) : super(key: key);

  final ApplicationManageController _applicationManageController = Get.find<ApplicationManageController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cGrey2Color,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kAppBarHeight),
        child: CustomAppBar(
          title: ksApplicantInformation,
          onBack: () => Get.back(),
          action: [
            CustomButton(
              label: CRGIcons.remarks,
              onPressed: () => _applicationManageController.addRemarkAlertDialog(context),
            )
          ],
        ),
      ),
      body: Container(
        padding: const EdgeInsets.only(top: kHorizontalPadding),
        height: height - kAppBarHeight,
        child: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: kHorizontalPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomListTile(
                      onPressed: () {
                        _applicationManageController.setupMoreApplicationDetails();
                        Get.to(() => ApplicantMoreDetails(title: "Shohag Noor"));
                      },
                      leading: const CircularLeading(icon: CRGIcons.user),
                      title: "Shohag Noor",
                      trailing: Icon(
                        CRGIcons.rightArrow,
                        color: cGrey1Color,
                        size: height > kSmallDeviceSizeLimit ? kIconSize20 : kIconSize16,
                      ),
                    ),
                    kH16sizedBox,
                    Text(ksApplicantInformation, style: smallSubTitleTextStyle(cMainBlackColor)),
                    kH12sizedBox,
                    Container(
                      decoration: BoxDecoration(
                        color: cWhiteColor,
                        borderRadius: k10BorderRadius,
                      ),
                      width: width,
                      child: Padding(
                        padding: const EdgeInsets.all(kSmallPaddingUnit * 4),
                        child: Column(
                          children: const [
                            DetailsRowContent(leftText: ksFirstName + ':', rightText: "Hasnain"),
                            kH12sizedBox,
                            DetailsRowContent(leftText: ksLastName + ':', rightText: "Nisann"),
                            kH12sizedBox,
                            DetailsRowContent(leftText: ksEmail + ':', rightText: "hasnain@gmail.com"),
                            kH12sizedBox,
                            DetailsRowContent(leftText: ksPhoneNumber + ':', rightText: "01232904832"),
                            kH12sizedBox,
                            DetailsRowContent(leftText: ksSocialSecurityNumber + ':', rightText: "1321908321"),
                            kH12sizedBox,
                            DetailsRowContent(leftText: ksDrivingLicense + ':', rightText: "32432049"),
                            kH12sizedBox,
                            DetailsRowContent(leftText: ksDateOfBirth + ':', rightText: "1997-03-03"),
                            kH12sizedBox,
                            DetailsRowContent(leftText: ksExpectedMovingDate + ':', rightText: "2022-08-12"),
                            kH12sizedBox,
                            DetailsRowContent(leftText: ksPropertyName + ':', rightText: "Heaven Home Forever"),
                          ],
                        ),
                      ),
                    ),
                    const Expanded(child: kH20sizedBox),
                    CustomButton(
                      label: ksDelete,
                      buttonColor: cWarningColor,
                      onPressed: () => _applicationManageController.deleteApplicationAlertDialog(context),
                    ),
                    kH40sizedBox,
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
