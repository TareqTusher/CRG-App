import 'package:crg_flutter_app/utils/constants/imports.dart';

class PropertyItemContainer extends StatelessWidget {
  const PropertyItemContainer({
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
      width: height > kSmallDeviceSizeLimit ? kPropertyListItemWidth : (kPropertyListItemWidth - 10),
      child: ClipRRect(
        borderRadius: k10BorderRadius,
        child: TextButton(
          style: kTextButtonStyle,
          onPressed: onPressed,
          child: Padding(
            padding: const EdgeInsets.all(kSmallPaddingUnit * 3),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ClipRRect(
                        borderRadius: k10BorderRadius,
                        child: item["image"] == null
                            ? Icon(
                                CRGIcons.property,
                                color: cGrey3Color,
                                size: height > kSmallDeviceSizeLimit ? kIconSize20 * 5 : kIconSize20 * 4,
                              )
                            : Image.network(item["image"], fit: BoxFit.cover),
                      ),
                      // if (item["status"] != null)
                      if (item["status"] != null)
                        Positioned(
                          right: k8Padding,
                          bottom: k8Padding,
                          child: Container(
                              decoration: BoxDecoration(borderRadius: kCircularHeadedButtonBorderRadius, color: cPrimaryColor),
                              padding: const EdgeInsets.symmetric(horizontal: kSmallPaddingUnit * 3, vertical: kSmallPaddingUnit * 2),
                              child: Text(item["status"], style: bodyTextStyle(cWhiteColor))),
                        )
                    ],
                  ),
                ),
                kH8sizedBox,
                Text(
                  item["name"],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: subTitleTextStyle(cMainBlackColor),
                ),
                kH8sizedBox,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("${item["area"]} $ksSQFt", style: bodyTextStyle(cMainBlackColor)),
                    kW8sizedBox,
                    Text(
                      "${item["beds"]} ${(item["beds"] == 1) ? ksBed : ksBeds}",
                      style: bodyTextStyle(cMainBlackColor),
                    ),
                    kW8sizedBox,
                    Text("\$${item["rent"]}", style: bodyTextStyle(cMainBlackColor)),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
