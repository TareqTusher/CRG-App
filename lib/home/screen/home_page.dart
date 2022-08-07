import 'package:crg_flutter_app/common/widgets/textfield/custom_textfield.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';
import 'package:crg_flutter_app/utils/utility_functions.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  void _incrementCounter() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    heightWidthKeyboardValue(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('title'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CustomTextField(
              label: ksPassword.tr,
              textEditingController: TextEditingController(),
              inputAction: TextInputAction.go,
              onChanged: (v) {},
              // enabled: false,
              isSearch: true,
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
