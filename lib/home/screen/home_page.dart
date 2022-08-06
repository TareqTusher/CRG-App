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

  @override
  Widget build(BuildContext context) {
    heightWidthKeyboardValue(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('title'),
      ),
      body: Column(
        children: [
          CustomButton(
            label: Icons.search,
            buttonColor: cTransparentColor,
            onPressed: () {
              showAlertDialog(
                context: context,
                child: CustomAlertDialog(
                  title: 'Title',
                  addContent: Text(
                    'kfjsfk',
                    textAlign: TextAlign.center,
                  ),
                  onClose: () => Get.back(),
                  actions: [
                    Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            label: 'label',
                            onPressed: () {},
                          ),
                        ),
                        kW20sizedBox,
                        Expanded(
                          child: CustomButton(
                            label: 'label',
                            onPressed: () {},
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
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
