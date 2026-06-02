import 'package:tmo_institution/core/constant/images.dart';
import 'package:flutter/material.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';

class InputFormButton extends StatelessWidget {
  final Function() onClick;
  final String? titleText;
  final Icon? icon;
  final Color? color;
  final double? cornerRadius;
  final EdgeInsets padding;

  const InputFormButton(
      {super.key,
      required this.onClick,
      this.titleText,
      this.icon,
      this.color,
      this.cornerRadius,
      this.padding = const EdgeInsets.symmetric(horizontal: 16)});

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: const EdgeInsets.symmetric(horizontal: 50),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              HexColor.fromHex("#69A8FF"),
              HexColor.fromHex("#005BFF"),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          borderRadius: BorderRadius.circular(cornerRadius ?? 8.0),
        ),
        child: ElevatedButton(
          onPressed: onClick,
          style: ButtonStyle(
            padding: WidgetStateProperty.all<EdgeInsets>(padding),
            maximumSize:
                WidgetStateProperty.all<Size>(const Size(double.maxFinite, 50)),
            minimumSize:
                WidgetStateProperty.all<Size>(const Size(double.maxFinite, 50)),
            backgroundColor: WidgetStateProperty.all<Color>(Colors.transparent),
            shape: WidgetStateProperty.all<RoundedRectangleBorder>(
              RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(cornerRadius ?? 4.0)),
            ),
          ),
          child: titleText != null
              ? Text(
                  titleText!,
                  style: const TextStyle(color: Colors.white),
                )
              : Image.asset(
                  kFilterIcon,
                  color: Colors.white,
                ),
        ));
  }
}
