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
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomButton(
                  onPressed: () {},
                  label: 'See all',
                  isTextButton: true,
                  textStyle: captionTextStyle(cPrimaryColor),
                ),
              ],
            ),
            CustomButton(
              label: Icons.search,
              buttonColor: cTransparentColor,
              onPressed: () {},
            ),
            kH16sizedBox,
            const CustomButton(label: 'label'),
            kH16sizedBox,
            Row(
              children: [
                CustomButton(
                  label: 'label',
                  isTextButton: true,
                  onPressed: () {},
                  textStyle: subTitleTextStyle(cPrimaryColor),
                ),
              ],
            ),
            kH16sizedBox,
            CustomButton(
              label: 'label',
              buttonColor: cWhiteColor,
              borderColor: cPrimaryColor,
              onPressed: () {},
              textStyle: subTitleTextStyle(cPrimaryColor),
            ),
            kH16sizedBox,
            CustomButton(label: 'label', onPressed: () {}),
            kH16sizedBox,
            Row(
              children: [
                CustomButton(
                  label: 'label',
                  onPressed: () {},
                  buttonColor: cWarningColor,
                  isSmall: true,
                  textStyle: bodyTextStyle(cWhiteColor),
                  buttonWidth: w10 * 10,
                ),
              ],
            ),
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
