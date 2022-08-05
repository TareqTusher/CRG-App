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
      shape: RoundedRectangleBorder(borderRadius: k10BorderRadius),
      elevation: 0,
      titlePadding: EdgeInsets.zero,
      title: SizedBox(
        height: kDialogTitleContainerHeight,
        child: Row(
          // alignment: Alignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            kEmptySizedBox,
            if (title != null)
              Center(
                child: Text(
                  title!,
                  textAlign: TextAlign.center,
                  style: smallSubTitleTextStyle(cMainBlackColor),
                ),
              ),
            CustomButton(label: Icons.close, onPressed: onClose),
          ],
        ),
      ),
      contentPadding: const EdgeInsets.all(kSmallPaddingUnit * 4),
      insetPadding: const EdgeInsets.all(kSmallPaddingUnit * 5),
      content: addContent,
      actions: actions,
    );
  }
}
