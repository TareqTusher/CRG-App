import 'package:crg_flutter_app/utils/constants/imports.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({
    Key? key,
    this.title,
    this.action,
    this.hasBackButton = true,
    required this.onBack,
  }) : super(key: key);

  final dynamic title;
  final List<Widget>? action;
  final Function()? onBack;
  final bool hasBackButton;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      elevation: 0,
      backgroundColor: cTransparentColor,
      leadingWidth: kCommonBackSpace,
      // centerTitle: true,
      titleSpacing: 0,
      title: title == null
          ? null
          : (title is String)
              ? Text(
                  title,
                  style: titleTextStyle(cMainBlackColor),
                )
              : title,
      leading: CustomButton(onPressed: onBack, label: Icons.arrow_back_ios),
      actions: [for (var v in action!) v, kW8sizedBox],
    );
  }
}
