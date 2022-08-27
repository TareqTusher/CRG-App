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
              Positioned(
                bottom: 0,
                child: Text(
                  title!,
                  textAlign: TextAlign.center,
                  style: smallSubTitleTextStyle(cMainBlackColor),
                ),
              ),
            Positioned(
              right: -5,
              top: 0,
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
      contentPadding: const EdgeInsets.fromLTRB(kSmallPaddingUnit * 4, kSmallPaddingUnit * 4, kSmallPaddingUnit * 4, 0),
      insetPadding: const EdgeInsets.all(kSmallPaddingUnit * 5),
      buttonPadding: EdgeInsets.zero,
      actionsPadding: const EdgeInsets.symmetric(vertical: kSmallPaddingUnit * 4, horizontal: kSmallPaddingUnit * 5),
      content: Container(
        constraints: BoxConstraints(maxHeight: height / 3),
        child: addContent,
      ),
      actions: actions != null
          ? [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [for (int i = 0; i < actions!.length; i++) actions![i]],
              )
            ]
          : null,
    );
  }
}
