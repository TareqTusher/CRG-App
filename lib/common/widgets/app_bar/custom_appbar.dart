import 'package:crg_flutter_app/utils/constants/imports.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({
    Key? key,
    this.title,
    this.action,
    this.hasBackButton = true,
    this.onBack,
  }) : super(key: key);

  final dynamic title;
  final List<Widget>? action;
  final Function()? onBack;
  final bool hasBackButton;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
      automaticallyImplyLeading: false,
      elevation: 0,
      backgroundColor: cTransparentColor,
      leadingWidth: kCommonBackSpace,
      // centerTitle: true,
      titleSpacing: hasBackButton ? 0 : (kSmallPaddingUnit * 5),
      title: title == null
          ? null
          : (title is String)
              ? Text(
                  title,
                  style: titleTextStyle(cMainBlackColor),
                )
              : title,
      leading: hasBackButton ? CustomButton(onPressed: onBack, label: CRGIcons.leftArrow) : null,
      actions: action != null ? [for (var v in action!) v, kW8sizedBox] : null,
    );
  }
}
