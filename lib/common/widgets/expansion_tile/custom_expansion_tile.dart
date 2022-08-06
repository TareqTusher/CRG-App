import 'package:crg_flutter_app/utils/constants/imports.dart';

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
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: cTransparentColor),
        child: ExpansionTile(
          initiallyExpanded: index == selected.value,
          key: Key(index.toString()),
          onExpansionChanged: ((newState) {
            if (newState) {
              selected.value = index;
            } else {
              selected.value = -1;
            }
          }),
          childrenPadding: EdgeInsets.fromLTRB(kSmallPaddingUnit * 4, 0, kSmallPaddingUnit * 4, kSmallPaddingUnit * 4),
          children: [CustomDivider(), kH12sizedBox, expansionTileChildren],
          trailing: Icon(
            index == selected.value ? Icons.arrow_right : Icons.arrow_drop_down,
            color: cGrey1Color,
            size: height > kSmallDeviceSizeLimit ? kIconSize24 : kIconSize20,
          ),
          title: Text(
            'title titletitle title titletitle titletitle titletitle title titletitle titletitle titletitle title titletitle title',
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
