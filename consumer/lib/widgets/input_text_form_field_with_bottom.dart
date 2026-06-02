import 'package:flutter/material.dart';

class InputTextFormFieldWithBottom extends StatefulWidget {
  final TextEditingController controller;
  final bool isSecureField;
  final bool autoCorrect;
  final String? hint;
  final EdgeInsets? contentPadding;
  final String? Function(String?)? validation;
  final double hintTextSize;
  final bool readOnly;
  final TextInputAction? textInputAction;
  final Function(String)? onFieldSubmitted;
  final Widget? suffixWidget;
  final VoidCallback? onSuffixTap;
  final Widget? prefixIcon;

  const InputTextFormFieldWithBottom({
    Key? key,
    required this.controller,
    this.isSecureField = false,
    this.autoCorrect = false,
    this.readOnly = false,
    this.hint,
    this.validation,
    this.contentPadding,
    this.textInputAction,
    this.hintTextSize = 14,
    this.onFieldSubmitted,
    this.suffixWidget,
    this.onSuffixTap,
    this.prefixIcon,
  }) : super(key: key);

  @override
  State<InputTextFormFieldWithBottom> createState() =>
      _InputTextFormFieldWithBottomState();
}

class _InputTextFormFieldWithBottomState extends State<InputTextFormFieldWithBottom> {
  bool _passwordVisible = false;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      cursorColor: Theme.of(context).textTheme.bodySmall?.color, // <-- Add this
      controller: widget.controller,
      obscureText: widget.isSecureField && !_passwordVisible,
      enableSuggestions: !widget.isSecureField,
      autocorrect: widget.autoCorrect,
      validator: widget.validation,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      readOnly: widget.readOnly,
      textInputAction: widget.textInputAction,
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
            fontSize: 20,
          ),
      onFieldSubmitted: widget.onFieldSubmitted,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.transparent,
        hintText: widget.hint,
        hintStyle: TextStyle(fontSize: widget.hintTextSize),
        prefixIcon: widget.prefixIcon != null ? widget.prefixIcon : null,
        border: UnderlineInputBorder(
          borderSide: BorderSide(color: Theme.of(context).colorScheme.tertiary),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Theme.of(context).colorScheme.tertiary),
        ),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Theme.of(context).colorScheme.tertiary),
        ),
        suffixIcon: widget.suffixWidget != null
            ? TextButton(
                onPressed: () {
                  print("onclick at text button");
                  widget.onSuffixTap!();
                },
                child: widget.suffixWidget!,
              )
            : null,
      ),
    );
  }
}
