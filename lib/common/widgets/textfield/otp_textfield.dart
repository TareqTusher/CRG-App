import 'package:crg_flutter_app/utils/constants/imports.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class OtpTextField extends StatelessWidget {
  final TextEditingController controller;
  final TextInputType inputType;
  final TextInputAction inputAction;
  final ValueChanged<String>? onSubmit;
  final ValueChanged<String> onChange;
  final ValueChanged<String>? onCompleted;

  const OtpTextField({
    required this.controller,
    this.inputType = TextInputType.text,
    this.inputAction = TextInputAction.done,
    this.onSubmit,
    required this.onChange,
    this.onCompleted,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PinCodeTextField(
      autoDismissKeyboard: false,
      textStyle: bodyTextStyle(cMainBlackColor),
      autoFocus: true,
      autoDisposeControllers: false,
      controller: controller,
      useHapticFeedback: true,
      animationDuration: const Duration(milliseconds: 100),
      showCursor: false,
      enableActiveFill: true,
      keyboardType: TextInputType.number,
      textInputAction: TextInputAction.done,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      appContext: context,
      length: 4,
      onSubmitted: onSubmit,
      onChanged: onChange,
      onCompleted: onCompleted,
      pinTheme: PinTheme(
        borderRadius:  k8BorderRadius,
        activeFillColor: cGrey3Color,
        inactiveFillColor: cGrey3Color,
        shape: PinCodeFieldShape.box,
        fieldHeight: 50,
        fieldWidth: 65,
        inactiveColor: cGrey3Color,
        activeColor: cGrey3Color,
        selectedColor: cGrey3Color,
        selectedFillColor: cGrey3Color,
      ),
    );
  }
}
