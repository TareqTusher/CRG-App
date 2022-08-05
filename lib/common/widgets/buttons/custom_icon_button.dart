import 'package:crg_flutter_app/utils/constants/imports.dart';

class CustomIconButton extends StatelessWidget {
  const CustomIconButton({
    Key? key,
    required this.onPress,
    required this.icon,
    this.iconColor = cGrey1Color,
    this.size,
  }) : super(key: key);

  final Function()? onPress;
  final IconData? icon;
  final Color iconColor;
  final double? size;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: TextButton(
        onPressed: onPress,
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
