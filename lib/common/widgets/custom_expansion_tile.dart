import 'package:crg_flutter_app/utils/constants/imports.dart';

class CustomExpansionTile extends StatelessWidget {
  const CustomExpansionTile({
    Key? key,
    required this.index,
  }) : super(key: key);

  final int index;
  final RxInt selected;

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
            key: Key(index.toString()), //attention
            initiallyExpanded: index == selected.value, //attention
            title: Text(
              'Should I ask the question?',
              style: height > kSmallDeviceSizeLimit ? sH14MediumTextPrimary : sH12MediumTextPrimary,
            ),
            trailing: CustomButton(
              onPress: null,
              icon: index == selected.value ? PriceBondIcons.arrowLeft : PriceBondIcons.arrowDown,
              //todo:: add arrow up icon
              size: height > kSmallDeviceSizeLimit ? kIconSize24 : kIconSize20,
              hasBorder: false,
            ),
            children: _productExpandableListBuilder(index),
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
