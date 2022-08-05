import 'package:crg_flutter_app/common/widgets/buttons/custom_icon_button.dart';
import 'package:crg_flutter_app/common/widgets/buttons/custom_text_button.dart';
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
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomTextButton(onPressed: () {}, text: 'See all'),
            CustomIconButton(onPressed: () {}, icon: Icons.search),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
