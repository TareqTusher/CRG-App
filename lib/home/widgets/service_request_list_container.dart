import 'package:crg_flutter_app/utils/constants/imports.dart';

class ServiceRequestItemContainer extends StatelessWidget {
  const ServiceRequestItemContainer({
    Key? key,
    required this.item,
    required this.onPressed,
  }) : super(key: key);

  final dynamic item;
  final Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: cWhiteColor,
        borderRadius: k10BorderRadius,
      ),
      width: height > kSmallDeviceSizeLimit ? kServiceRequestListItemWidth : (kServiceRequestListItemWidth - 10),
      child: ClipRRect(
        borderRadius: k10BorderRadius,
        child: TextButton(
          style: kTextButtonStyle,
          onPressed: onPressed,
          child: Padding(
            padding: const EdgeInsets.all(kSmallPaddingUnit * 3),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              // crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircularLeading(
                  diameter: kBigCircleLeadingDiameter,
                  image: (item["image"] != null) ? item["image"] : null,
                  icon: (item["image"] == null) ? CRGIcons.property : null,
                ),
                kH8sizedBox,
                Text(
                  item["name"],
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: subTitleTextStyle(cMainBlackColor),
                ),
                kH8sizedBox,
                Text("${item["date"]}", style: bodyTextStyle(cMainBlackColor)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
