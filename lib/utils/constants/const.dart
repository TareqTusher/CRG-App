import 'package:crg_flutter_app/common/common_imports.dart';

//* device height and width

double height = 0.0;
double width = 0.0;
double keyboardValue = 0.0;
double statusBarHeight = 0.0;

const double kBigCircleLeadingDiameter = 64.0;
const double kCircleLeadingDiameter = 46.0;
const double kTextFieldHeight = 48.0;
const double kLoginLogoContainerRadius = 50.0;

const double kListItemHeight = 70.0;
const double kSmallListItemHeight = 56.0;
const double kInfoButtonHeight = 56.0;

const double kButtonHeight = 48.0;
const double kSmallButtonHeight = 32.0;
const double kButtonMaxWidth = 200.0;
const double kCommonElevation = 5.0;

const double kAlertDialogMinHeight = 340.0;

const double kAppBarHeight = 56.0;
const double kCommonBackSpace = 60.0;
const double kAppBottomNavigationBarHeight = 80.0;

const double kPropertyListItemHeight = 236.0;
const double kPropertyListItemWidth = 256.0;

const double kServiceRequestListItemHeight = 152.0;
const double kServiceRequestListItemWidth = 156.0;

const int kMinPasswordLength = 8;
const int kMinNameLength = 4;
const int kMaxListItemInHome = 5;

BorderRadius k10BorderRadius = BorderRadius.circular(10);
BorderRadius k8BorderRadius = BorderRadius.circular(8);
BorderRadius kCircularHeadedButtonBorderRadius = BorderRadius.circular(100);

//* info:: box border
BoxBorder? kMainBoxBorder = Border.all(color: cGrey3Color, width: 1);

//* begin:: font sizes
const double kFontSize32 = 32;
const double kFontSize28 = 28;
const double kFontSize24 = 24;
const double kFontSize20 = 20;
const double kFontSize16 = 16;
const double kFontSize14 = 14;
const double kFontSize12 = 12;
//* end:: font sizes

//* main icon size
const double kIconSize20 = 20;
const double kIconSize24 = 24;

//* upload icon size
const double kIconSize32 = 32;
const double kIconSize28 = 28;

const double kUploadingImageDiameter = 44;
const double kMoreProfileItemHeight = 136;
const double kProfileInfoUpperContainerHeight = 180;
const double kUserProfileUpperContainerHeight = 188;
const double kProfileImageDiameter = 112;
const double kRelatedImageDiameter = 156;
const double kUploadImageContainerHeight = 128;

//* size limit comparison constant
const double kSmallDeviceSizeLimit = 750;

//* padding for different component
const double k8Padding = 8.0;
const double kHorizontalPadding = 20.0;
const double kSmallPaddingUnit = 4.0;

//* empty sized box with only width
const kEmptySizedBox = SizedBox();
const kW8sizedBox = SizedBox(width: k8Padding);
const kW12sizedBox = SizedBox(width: kSmallPaddingUnit * 3);
const kW16sizedBox = SizedBox(width: kSmallPaddingUnit * 4);
const kW20sizedBox = SizedBox(width: kSmallPaddingUnit * 5);
const kW40sizedBox = SizedBox(width: kSmallPaddingUnit * 10);
const kW60sizedBox = SizedBox(width: kSmallPaddingUnit * 15);

//* empty sized box with only height
const kH4sizedBox = SizedBox(height: kSmallPaddingUnit);
const kH8sizedBox = SizedBox(height: kSmallPaddingUnit * 2);
const kH12sizedBox = SizedBox(height: kSmallPaddingUnit * 3);
const kH16sizedBox = SizedBox(height: kSmallPaddingUnit * 4);
const kH20sizedBox = SizedBox(height: kSmallPaddingUnit * 5);
const kH24sizedBox = SizedBox(height: kSmallPaddingUnit * 6);
const kH28sizedBox = SizedBox(height: kSmallPaddingUnit * 7);
const kH40sizedBox = SizedBox(height: kSmallPaddingUnit * 10);

const int k1LineInputLength = 160;
const int kNumberInputLength = 13;
const int k5LinesInputLength = 250;

const double kDialogTitleContainerHeight = 35;

const double kDotIndicatorDiameter = 8;

const double h10 = 10;
const double w10 = 10;
