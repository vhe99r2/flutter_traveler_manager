import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:tmo_institution/core/constant/colors.dart';

class InputPasswordTextFormField extends StatefulWidget {
  final TextEditingController controller;
  final bool isSecureField;
  final bool autoCorrect;
  final String? hint;
  final EdgeInsets? contentPadding;
  final String? Function(String?)? validation;
  final double hintTextSize;
  final bool enable;
  final TextInputAction? textInputAction;
  final Function(String)? onFieldSubmitted;
  final bool onValidation;

  const InputPasswordTextFormField(
      {super.key,
      required this.controller,
      this.isSecureField = false,
      this.autoCorrect = false,
      this.enable = true,
      this.hint,
      this.validation,
      this.contentPadding,
      this.textInputAction,
      this.hintTextSize = 14,
      this.onFieldSubmitted,
      this.onValidation = false});

  @override
  State<InputPasswordTextFormField> createState() => _InputTextFormFieldState();
}

class _InputTextFormFieldState extends State<InputPasswordTextFormField> {
  bool _passwordVisible = false;
  bool _isLengthValid = false;
  bool _hasUpperCase = false;
  bool _hasNumber = false;
  bool _hasSpecialCharacter = false;
  bool _isEditing = false;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(_handleFocusChange);
    widget.controller.addListener(_validatePassword);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_handleFocusChange);
    widget.controller.removeListener(_validatePassword);
    _focusNode.dispose();
    super.dispose();
  }

  void _handleFocusChange() {
    setState(() {
      _isEditing = _focusNode.hasFocus;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          focusNode: _focusNode,
          controller: widget.controller,
          obscureText: widget.isSecureField && !_passwordVisible,
          enableSuggestions: !widget.isSecureField,
          autocorrect: widget.autoCorrect,
          validator: _isEditing ? null : widget.validation,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          enabled: widget.enable,
          maxLength: 20,
          textInputAction: widget.textInputAction,
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(fontWeight: FontWeight.w500, fontSize: 20),
          onFieldSubmitted: widget.onFieldSubmitted,
          decoration: InputDecoration(
            filled: true,
            hintText: widget.hint,
            contentPadding: widget.contentPadding,
            errorMaxLines: 3,
            // errorStyle: TextStyle(
            //   fontSize: 14, // Set the font size for the error message
            //   color: Colors.red, // Customize the error color
            // ),
            suffixIcon: widget.isSecureField
                ? IconButton(
                    icon: Icon(
                      _passwordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                      color: kLightCommonInputHintText,
                    ),
                    onPressed: () {
                      setState(() {
                        _passwordVisible = !_passwordVisible;
                      });
                    },
                  )
                : null,
          ),
          onTap: () {
            setState(() {
              _isEditing = true;
            });
          },
          onEditingComplete: () {
            setState(() {
              _isEditing = false;
            });
          },
        ),
        if (_isEditing && widget.onValidation) ...[
          const SizedBox(height: 10),
          _buildValidationIndicator(
              'input_password_validation_at_least_min_characters'.tr(),
              _isLengthValid),
          _buildValidationIndicator(
              'input_password_validation_contains_uppercase_letter'.tr(),
              _hasUpperCase),
          _buildValidationIndicator(
              'input_password_validation_contains_a_number'.tr(), _hasNumber),
          _buildValidationIndicator(
              'input_password_validation_contains_special_letter'.tr(),
              _hasSpecialCharacter),
        ],
      ],
    );
  }

  Widget _buildValidationIndicator(String text, bool isValid) {
    return Row(
      children: [
        Icon(
          isValid ? Icons.check_circle : Icons.radio_button_unchecked,
          color: isValid ? Colors.green : Colors.grey,
          size: 20,
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
                fontSize: 16,
              ),
        ),
      ],
    );
  }

  void _validatePassword() {
    final password = widget.controller.text;
    setState(() {
      _isEditing = password.isNotEmpty;
      _isLengthValid = password.length >= 8;
      _hasUpperCase = password.contains(RegExp(r'[A-Z]'));
      _hasNumber = password.contains(RegExp(r'[0-9]'));
      _hasSpecialCharacter = password.contains(RegExp(r'[.@$!%*#?&]'));
    });
  }
}
