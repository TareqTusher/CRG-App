import 'package:crg_flutter_app/utils/constants/imports.dart';

class CustomTextField extends StatelessWidget {
  final String? label;
  final bool autoFocus, obscureText, readOnly;
  final TextEditingController controller;
  final TextInputType inputType;
  final TextInputAction inputAction;
  final ValueChanged<String>? onSubmit;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxLength, maxLines;
  final Function(String)? onChanged;
  final FocusNode? focusNode;
  final Function()? onSuffixPress;
  final IconData? suffixIcon;

  const CustomTextField({
    this.label,
    this.suffixIcon,
    this.onSuffixPress,
    this.autoFocus = false,
    this.obscureText = false,
    this.readOnly = false,
    this.focusNode,
    this.maxLength = k1LineInputLength,
    this.maxLines = 1,
    this.inputFormatters = const [],
    required this.controller,
    this.inputType = TextInputType.text,
    this.inputAction = TextInputAction.next,
    this.onSubmit,
    this.onChanged,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obscureText,
      textAlign: TextAlign.start,
      textCapitalization: TextCapitalization.sentences,
      style: bodyTextStyle(cMainBlackColor),
      readOnly: readOnly,
      focusNode: focusNode,
      autofocus: autoFocus,
      maxLength: maxLength,
      maxLines: maxLines,
      controller: controller,
      cursorColor: cMainBlackColor,
      decoration: InputDecoration(
        filled: true,
        suffixIcon: suffixIcon != null
            ? Transform.scale(
                scale: .85,
                child: CustomIconButton(
                  onPress: onSuffixPress,
                  icon: suffixIcon,
                ),
              )
            : null,
        fillColor: cGrey3Color,
        alignLabelWithHint: true, // This is necessary if the maxLines is greater than line 1.
        labelText: label,
        labelStyle: bodyTextStyle(cGrey1Color),
        hintStyle: bodyTextStyle(cGrey1Color),
        counter: const SizedBox.shrink(),
        contentPadding: const EdgeInsets.symmetric(horizontal: k8Padding + 4, vertical: k8Padding * 2),
        floatingLabelBehavior: FloatingLabelBehavior.never,
        border: OutlineInputBorder(
          borderRadius: k10BorderRadius,
          borderSide: const BorderSide(width: 0, style: BorderStyle.none),
        ),
      ),
      autocorrect: false,
      keyboardType: inputType,
      textInputAction: inputAction,
      onFieldSubmitted: onSubmit,
      onChanged: onChanged,
      inputFormatters: inputFormatters,
    );
  }
}
