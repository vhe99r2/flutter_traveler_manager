import 'package:flutter/material.dart';
import 'package:tmo_institution/core/constant/colors.dart';

import '../core/extension/color_code_extension.dart';

class InputCollectionFormField extends StatefulWidget {
  final TextEditingController controller;
  final bool autoCorrect;
  final String? title;
  final TextInputType? keyboardType;
  final EdgeInsets? contentPadding;
  final String? Function(String?)? validation;
  final double hintTextSize;
  final bool enable;
  final TextInputAction? textInputAction;
  final Function(String)? onFieldSubmitted;

  const InputCollectionFormField({
    super.key,
    required this.controller,
    this.autoCorrect = false,
    this.enable = true,
    this.keyboardType = TextInputType.text,
    this.title,
    this.validation,
    this.contentPadding,
    this.textInputAction,
    this.hintTextSize = 14,
    this.onFieldSubmitted,
  });

  @override
  State<InputCollectionFormField> createState() => _InputTextFormFieldState();
}

class _InputTextFormFieldState extends State<InputCollectionFormField> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Divider(height: 1),
        Padding(
          padding: const EdgeInsets.fromLTRB(25, 14, 25, 14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 100,
                child: Text(
                  widget.title!,
                  style: TextStyle(
                      color: HexColor.fromHex("#8E8E93"),
                      fontSize: 15,
                      fontFamily: "SF Ui Text"),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: TextFormField(
                  controller: widget.controller,
                  keyboardType: widget.keyboardType,
                  textInputAction: TextInputAction.next,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  decoration: const InputDecoration(
                    contentPadding: EdgeInsets.all(0.0),
                    isDense: true,
                    fillColor: Colors
                        .transparent, // Set the background color to transparent
                    filled:
                        true, // Ensure the field is filled to apply the background color
                    border: InputBorder.none, // Removes the border
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    errorBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,
                  ),
                  validator: widget.validation,
                  onFieldSubmitted: widget.onFieldSubmitted,
                ),
                // style: TextStyle(fontSize: 15),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
