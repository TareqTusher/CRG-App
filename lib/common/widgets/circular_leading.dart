import 'package:crg_flutter_app/utils/constants/imports.dart';

class CircularLeading extends StatelessWidget {
  const CircularLeading({
    this.image,
    this.icon = Icons.person,
    Key? key,
  }) : super(key: key);

  final String? image;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: Container(
        height: kCircleLeadingDiameter,
        width: kCircleLeadingDiameter,
        color: cPrimaryColor.withOpacity(.2),
        child: (image == null)
            ? Icon(
                icon,
                color: cGrey1Color,
                size: height > kSmallDeviceSizeLimit ? kIconSize24 : kIconSize20,
              )
            : CircleAvatar(
                backgroundImage: NetworkImage(image!),
              ),
      ),
    );
  }
}
