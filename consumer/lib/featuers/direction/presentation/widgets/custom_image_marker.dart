import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:typed_data';

class CustomMarkerImage extends StatelessWidget {
  final Uint8List? imagePath;
  final bool? isDissable;

  const CustomMarkerImage({super.key, required this.imagePath,required this.isDissable});

  @override
  Widget build(BuildContext context) {
    double opacity = 1.0;

    if (isDissable == true) {
      opacity = 0.5;
    } else {
      opacity = 1.0;
    }

    return Align(
        alignment: Alignment.center,
        child: Opacity(
          opacity: opacity,
          child: Container(
            margin: const EdgeInsets.only(bottom: 13),
            color: Colors.white,
            padding: const EdgeInsets.all(2.0),
            child: imagePath != null
                ? Image.memory(
              imagePath!,
              fit: BoxFit.fitWidth,
            )
                : null,
          ),
        ));
  }
}