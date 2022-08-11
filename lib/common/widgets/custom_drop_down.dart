import 'package:crg_flutter_app/utils/constants/imports.dart';

class CustomDropdownWithName extends StatelessWidget {
  const CustomDropdownWithName({
    required this.list,
    required this.selected,
    required this.onChange,
    Key? key,
  }) : super(key: key);

  final List list;
  final RxString selected;
  final Function(String?)? onChange;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        height: kSmallListItemHeight,
        width: width,
        decoration: BoxDecoration(
          color: cGrey3Color,
          borderRadius: k10BorderRadius,
        ),
        child: ButtonTheme(
          padding: const EdgeInsets.symmetric(vertical: kSmallPaddingUnit * 3),
          alignedDropdown: true,
          child: DropdownButtonHideUnderline(
            child: DropdownButton(
              isDense: true,
              borderRadius: k10BorderRadius,
              hint: Text(
                selected.value,
                overflow: TextOverflow.ellipsis,
                style: bodyTextStyle(cMainBlackColor),
              ),
              underline: const SizedBox(),
              isExpanded: true,
              icon: Padding(
                padding: const EdgeInsets.symmetric(horizontal: kSmallPaddingUnit * 3),
                child: Icon(
                  CRGIcons.downArrow,
                  size: height > kSmallDeviceSizeLimit ? kIconSize24 : kIconSize20,
                ),
              ),
              items: list.map<DropdownMenuItem<String>>((item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          item,
                          overflow: TextOverflow.ellipsis,
                          style: bodyTextStyle(cMainBlackColor),
                        ),
                      ),
                      Visibility(
                        visible: selected.value == item,
                        child: Icon(
                          Icons.check,
                          color: cGrey1Color,
                          size: height > kSmallDeviceSizeLimit ? kIconSize24 : kIconSize20,
                        ),
                      )
                    ],
                  ),
                );
              }).toList(),
              onChanged: onChange,
            ),
          ),
        ),
      ),
    );
  }
}
