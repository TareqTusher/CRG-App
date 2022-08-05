import 'package:crg_flutter_app/utils/constants/imports.dart';

class CustomIconButton extends StatelessWidget {
  const CustomIconButton({
    Key? key,
    required this.onPressed,
    required this.icon,
    this.iconColor = cGrey1Color,
    this.size,
  }) : super(key: key);

  final Function()? onPressed;
  final IconData? icon;
  final Color iconColor;
  final double? size;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: TextButton(
        style: kTextButtonStyle,
        onPressed: onPressed,
        child: Padding(
          padding: const EdgeInsets.all(k8Padding),
          child: Icon(
            icon,
            size: (size != null)
                ? size
                : height > kSmallDeviceSizeLimit
                    ? kIconSize24
                    : kIconSize20,
            color: iconColor,
          ),
        ),
      ),
    );
  }
}
