import 'package:crg_flutter_app/utils/constants/imports.dart';

class CustomExpansionTile extends StatelessWidget {
  const CustomExpansionTile({
    Key? key,
    required this.index,
    required this.selected,
    required this.title,
    required this.expansionTileChildren,
  }) : super(key: key);

  final int index;
  final RxInt selected;
  final String title;
  final dynamic expansionTileChildren;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: kMainBoxBorder,
        borderRadius: k10BorderRadius,
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: cTransparentColor),
        child: ExpansionTile(
            childrenPadding: EdgeInsets.zero,
            key: Key(index.toString()),
            initiallyExpanded: index == selected.value,
            title: Text(
              title,
              style: smallSubTitleTextStyle(cMainBlackColor),
            ),
            trailing: CustomButton(onPressed: null, label: index == selected.value ? Icons.arrow_right : Icons.arrow_drop_down),
            children: expansionTileChildren,
            onExpansionChanged: ((newState) {
              if (newState) {
                selected.value = index;
              } else {
                selected.value = -1;
              }
            })),
      ),
    );
  }
}

/* add on main widget
final RxInt selected = RxInt(0);

add in list view
key: Key('builder ${selected.toString()}'),*/
