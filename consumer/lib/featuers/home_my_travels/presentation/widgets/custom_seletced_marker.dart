import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tmo/core/constant/images.dart';
import 'dart:ui' as ui;
import 'dart:typed_data';

class CustomSelectedMarker extends StatelessWidget {
  final Uint8List? imagePath;

  const CustomSelectedMarker({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        const Image(
          image: AssetImage(
            kLocationCircleIcon,
          ),
          height: 65,
          width: 65,
        ),
        Align(
            alignment: Alignment.center,
            child: Container(
              alignment: Alignment.center,
              margin: EdgeInsets.only(bottom: 13),
              padding: EdgeInsets.symmetric(horizontal: 2, vertical: 4),
              constraints: BoxConstraints(maxHeight: 40, maxWidth: 50),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: imagePath != null
                    ? Image.memory(
                        imagePath!,
                        fit: BoxFit.fill,
                        height: 40,
                        width: 50,
                      )
                    : null,
              ),
            ))
      ],
    );
  }
}
