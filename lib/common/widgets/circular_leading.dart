import 'package:crg_flutter_app/utils/constants/imports.dart';

class CircularLeading extends StatelessWidget {
  const CircularLeading({
    this.image,
    this.icon = CRGIcons.user,
    Key? key,
  }) : super(key: key);

  final String? image;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: Container(
        height: kCircleLeadingDiameter,
        width: kCircleLeadingDiameter,
        color: cPrimaryColor,
        child: (image == null)
            ? Icon(
                icon,
                color: cWhiteColor,
                size: height > kSmallDeviceSizeLimit ? kIconSize20 : kIconSize16,
              )
            : CircleAvatar(
                backgroundImage: NetworkImage(image!),
                backgroundColor: cPrimaryColor,
              ),
      ),
    );
  }
}
