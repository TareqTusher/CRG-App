import 'dart:ffi';

import 'package:crg_flutter_app/utils/constants/imports.dart';

class CircularLeading extends StatelessWidget {
  const CircularLeading({
    this.image,
    this.icon = CRGIcons.user,
    this.diameter = kCircleLeadingDiameter,
    Key? key,
  }) : super(key: key);

  final String? image;
  final IconData? icon;
  final double diameter;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: Container(
        height: diameter,
        width: diameter,
        color: cPrimaryColor,
        child: (image == null)
            ? Icon(
                icon,
                color: cWhiteColor,
                size: height > kSmallDeviceSizeLimit ? kIconSize24 : kIconSize20,
              )
            : CircleAvatar(
                backgroundImage: NetworkImage(image!),
                backgroundColor: cPrimaryColor,
              ),
      ),
    );
  }
}
