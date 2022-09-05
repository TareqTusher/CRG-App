import 'dart:math';

import 'package:crg_flutter_app/common/common_imports.dart';

class CustomExpansionTile extends StatelessWidget {
  const CustomExpansionTile({
    Key? key,
    required this.index,
    required this.selected,
    required this.title,
    this.borderColor = cWhiteColor,
    required this.expansionTileChildren,
  }) : super(key: key);

  final int index;
  final RxInt selected;
  final String title;
  final Color borderColor;
  final Widget expansionTileChildren;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      decoration: BoxDecoration(
        border: Border.all(color: borderColor, width: 1),
        borderRadius: BorderRadius.circular(8.0),
        color: cWhiteColor,
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: cTransparentColor),
        child: ExpansionTile(
          initiallyExpanded: index == selected.value,
          key: Key(index.toString()),
          onExpansionChanged: ((newState) {
            //todo:: if necessary to add more action, then keep it into common controller
            if (newState) {
              selected.value = index;
            } else {
              selected.value = -1;
            }
          }),
          childrenPadding: const EdgeInsets.only(bottom: kSmallPaddingUnit * 4),
          children: [
            const CustomDivider(),
            kH12sizedBox,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: kSmallPaddingUnit * 4),
              child: expansionTileChildren,
            )
          ],
          trailing: Transform.rotate(
            angle: index == selected.value ? pi : 0,
            child: Icon(
              CRGIcons.downArrow,
              color: cGrey1Color,
              size: height > kSmallDeviceSizeLimit ? kIconSize24 : kIconSize20,
            ),
          ),
          title: Text(
            title,
            style: smallSubTitleTextStyle(cMainBlackColor),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }
}

/* add on main widget
final RxInt selected = RxInt(0);

add indexn list view
key: Key('builder ${selected.toString()}'),*/
