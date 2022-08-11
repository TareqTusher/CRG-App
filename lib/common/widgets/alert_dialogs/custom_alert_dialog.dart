import 'package:crg_flutter_app/utils/constants/imports.dart';

class CustomAlertDialog extends StatelessWidget {
  const CustomAlertDialog({
    this.title,
    required this.addContent,
    this.actions,
    this.onClose,
    Key? key,
  }) : super(key: key);

  final String? title;
  final Widget? addContent;
  final List<Widget>? actions;
  final Function()? onClose;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      alignment: Alignment.center,
      shape: RoundedRectangleBorder(
        borderRadius: k10BorderRadius,
      ),
      elevation: 0,
      titlePadding: EdgeInsets.zero,
      title: SizedBox(
        height: kDialogTitleContainerHeight,
        width: width,
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (title != null)
              Center(
                child: Text(
                  title!,
                  textAlign: TextAlign.center,
                  style: smallSubTitleTextStyle(cMainBlackColor),
                ),
              ),
            Positioned(
              right: -10,
              top: -5,
              child: SizedBox(
                height: kDialogTitleContainerHeight,
                child: CustomButton(
                  onPressed: onClose,
                  label: CRGIcons.cross,
                ),
              ),
            ),
          ],
        ),
      ),
      contentPadding: const EdgeInsets.all(kSmallPaddingUnit * 3),
      insetPadding: const EdgeInsets.all(kSmallPaddingUnit * 5),
      buttonPadding: EdgeInsets.zero,
      actionsPadding: const EdgeInsets.symmetric(vertical: kSmallPaddingUnit * 3, horizontal: kSmallPaddingUnit * 5),
      content: addContent,
      actions: [
        Row(
          children: [for (int i = 0; i < actions!.length; i++) actions![i]],
        )
      ],
    );
  }
}
