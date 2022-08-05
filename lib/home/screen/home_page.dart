import 'package:crg_flutter_app/common/widgets/cards/circular_leading.dart';
import 'package:crg_flutter_app/common/widgets/cards/custom_list_tile.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';
import 'package:crg_flutter_app/utils/utility_functions.dart';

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

  @override
  Widget build(BuildContext context) {
    heightWidthKeyboardValue(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('title'),
      ),
      body: Column(
        children: [
          CommonItemContainer(
            leading: CircularLeading(),
            title: 'title',
            subtitle: 'subtitle',
            trailing: ClipOval(
              child: TextButton(
                style: kTextButtonStyle,
                onPressed: () {},
                child: Padding(
                  padding: const EdgeInsets.all(k8Padding),
                  child: Icon(
                    Icons.arrow_back,
                    size: height > kSmallDeviceSizeLimit ? kIconSize24 : kIconSize20,
                    color: cGrey1Color,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
