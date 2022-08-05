import 'package:crg_flutter_app/utils/constants/imports.dart';

TextStyle h1TextStyle(Color color) {
  return TextStyle(fontFamily: ksPoppins, fontWeight: FontWeight.w600, fontSize: height > kSmallDeviceSizeLimit ? kFontSize24 : (kFontSize24 - 2), color: color);
}

TextStyle titleTextStyle(Color color) {
  return TextStyle(fontFamily: ksPoppins, fontWeight: FontWeight.w600, fontSize: height > kSmallDeviceSizeLimit ? kFontSize20 : (kFontSize20 - 2), color: color);
}

TextStyle subTitleTextStyle(Color color) {
  return TextStyle(
      fontFamily: ksPoppins, fontWeight: FontWeight.w500, fontSize: kFontSize16, height: height > kSmallDeviceSizeLimit ? kFontSize24 : (kFontSize24 - 2), color: color);
}

TextStyle bodyTextStyle(Color color) {
  return TextStyle(
      fontFamily: ksPoppins, fontWeight: FontWeight.w400, fontSize: kFontSize14, height: height > kSmallDeviceSizeLimit ? kFontSize20 : (kFontSize20 - 2), color: color);
}

TextStyle smallSubTitleTextStyle(Color color) {
  return TextStyle(
      fontFamily: ksPoppins, fontWeight: FontWeight.w600, fontSize: kFontSize14, height: height > kSmallDeviceSizeLimit ? kFontSize20 : (kFontSize20 - 2), color: color);
}

TextStyle smallBodyTextStyle(Color color) {
  return TextStyle(
      fontFamily: ksPoppins, fontWeight: FontWeight.w400, fontSize: kFontSize12, height: height > kSmallDeviceSizeLimit ? kFontSize16 : (kFontSize16 - 2), color: color);
}

TextStyle captionTextStyle(Color color) {
  return TextStyle(
      fontFamily: ksPoppins, fontWeight: FontWeight.w400, fontSize: kFontSize12, height: height > kSmallDeviceSizeLimit ? kFontSize16 : (kFontSize16 - 2), color: color);
}

//* info: remove extra padding from TextButton
ButtonStyle? kTextButtonStyle = TextButton.styleFrom(
  padding: EdgeInsets.zero,
  minimumSize: Size.zero,
  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
  splashFactory: InkSplash.splashFactory,
);
