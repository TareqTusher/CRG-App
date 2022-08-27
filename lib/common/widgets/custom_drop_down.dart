import 'package:crg_flutter_app/utils/constants/imports.dart';

class CustomDropdown extends StatelessWidget {
  const CustomDropdown({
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
        height:height>kSmallDeviceSizeLimit? kSmallListItemHeight:(kSmallListItemHeight-kSmallPaddingUnit),
        width: width,
        decoration: BoxDecoration(
          color: cGrey3Color,
          borderRadius: k10BorderRadius,
        ),
        child: ButtonTheme(
          alignedDropdown: true,
          child: DropdownButtonHideUnderline(
            child: DropdownButton(
              isDense: true,
              borderRadius: k10BorderRadius,
              hint: Text(
                selected.value,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.left,
                style: bodyTextStyle((list.contains(selected.value)) ? cMainBlackColor : cGrey1Color),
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
