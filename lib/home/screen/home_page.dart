import 'package:crg_flutter_app/common/widgets/details_row_content.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';
import 'package:crg_flutter_app/utils/utility_functions.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';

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
          CommonItemContainer(
            isNew: true,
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
