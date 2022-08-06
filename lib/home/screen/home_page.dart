import 'package:crg_flutter_app/utils/constants/imports.dart';

class HomePage extends StatelessWidget {
  HomePage({
    Key? key,
  }) : super(key: key);

  final RxInt selected = RxInt(0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(
        () => Padding(
          padding: const EdgeInsets.symmetric(vertical: kSmallPaddingUnit * 10),
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: kHorizontalPadding),
            itemCount: 3,
            key: Key('builder ${selected.toString()}'),
            itemBuilder: (context, i) {
              return Padding(
                padding: const EdgeInsets.only(bottom: kSmallPaddingUnit * 4),
                child: CustomExpansionTile(
                  title: 'title',
                  selected: selected,
                  index: i,
                  borderColor: cGrey3Color,
                  expansionTileChildren: extensionTileContent(),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget extensionTileContent() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('data'),
            Text('data'),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('data'),
            Text('data'),
          ],
        )
      ],
    );
  }
}
