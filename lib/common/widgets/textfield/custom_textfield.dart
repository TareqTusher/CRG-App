import 'package:crg_flutter_app/utils/constants/imports.dart';

class CustomTextField extends StatelessWidget {
  final String? label;
  final bool autoFocus, obscureText, readOnly, isSearch, enabled;
  final TextEditingController textEditingController;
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
    required this.label,
    this.suffixIcon,
    this.onSuffixPress,
    this.autoFocus = false,
    this.enabled = true,
    this.isSearch = false,
    this.obscureText = false,
    this.readOnly = false,
    this.focusNode,
    this.maxLength = k1LineInputLength,
    this.maxLines = 1,
    this.inputFormatters = const [],
    required this.textEditingController,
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
      controller: textEditingController,
      cursorColor: cMainBlackColor,
      decoration: InputDecoration(
        enabled: enabled,
        filled: true,
        suffixIcon: (isSearch || suffixIcon != null)
            ? IntrinsicWidth(
                //*info:: text button is cauterized, thats why without intrinsic height it goes to center on text field
                child: CustomButton(
                  onPressed: onSuffixPress,
                  label: isSearch ? CRGIcons.search : suffixIcon,
                  iconSize: height > kSmallDeviceSizeLimit ? kIconSize24 : kIconSize20,
                ),
              )
            : null,
        fillColor: isSearch ? cTransparentColor : cGrey3Color,
        alignLabelWithHint: true, // This is necessary if the maxLines is greater than line 1.
        // labelText: label,
        // labelStyle: bodyTextStyle(cGrey1Color),
        hintText: label,
        hintStyle: bodyTextStyle(cGrey1Color),
        counter: const SizedBox.shrink(),
        contentPadding: const EdgeInsets.symmetric(horizontal: kSmallPaddingUnit * 4, vertical: k8Padding * 2),
        floatingLabelBehavior: FloatingLabelBehavior.never,
        border: OutlineInputBorder(
          borderRadius: k10BorderRadius,
          borderSide: const BorderSide(width: 0, style: BorderStyle.none),
        ),
        enabledBorder: isSearch
            ? OutlineInputBorder(
                borderRadius: k10BorderRadius,
                borderSide: BorderSide(width: 1, color: cGrey1Color.withOpacity(.2)),
              )
            : null,
        focusedBorder: isSearch
            ? OutlineInputBorder(
                borderRadius: k10BorderRadius,
                borderSide: BorderSide(width: 1, color: cGrey1Color.withOpacity(.2)),
              )
            : null,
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
