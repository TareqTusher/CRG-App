import 'package:crg_flutter_app/common/widgets/custom_expansion_tile.dart';
import 'package:crg_flutter_app/utils/utility_functions.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  final RxInt selected = RxInt(0);

  @override
  Widget build(BuildContext context) {
    heightWidthKeyboardValue(context);
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kAppBarHeight),
        child: AppBar(
          title: Text('title'),
        ),
      ),
      body: SizedBox(
        height: height - kAppBarHeight,
        child: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: Obx(
            () => ListView.builder(
              padding: EdgeInsets.zero,
              key: Key('builder ${selected.toString()}'), //attention
              itemCount: 10,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, i) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Container(
                    decoration: BoxDecoration(
                      border: kMainBoxBorder,
                      borderRadius: k10BorderRadius,
                    ),
                    child: Theme(
                      data: Theme.of(context).copyWith(dividerColor: cTransparentColor),
                      child: ExpansionTile(
                          childrenPadding: EdgeInsets.zero,
                          // tilePadding: EdgeInsets.zero,
                          key: Key(i.toString()), //attention
                          initiallyExpanded: i == selected.value, //attention
                          title: Text(
                            'Should I ask the question?',
                            style: smallSubTitleTextStyle(cMainBlackColor),
                          ),
                          trailing: CustomButton(
                            onPressed: null,
                            label: i == selected.value ? Icons.arrow_back : Icons.arrow_drop_down,
                          ),
                          children: _productExpandableListBuilder(i),
                          onExpansionChanged: ((newState) {
                            if (newState) {
                              selected.value = i;
                            } else {
                              selected.value = -1;
                            }
                          })),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }

  dynamic _productExpandableListBuilder(int tileId) {
    return [
      Text('kfljslkfsd'),
    ];
  }
}
