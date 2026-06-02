import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tmo/core/constant/images.dart';
import 'dart:ui' as ui;
import 'dart:typed_data';

class CustomMarker extends StatelessWidget {
  final Uint8List? imagePath;
  const CustomMarker({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Image(
          image: const AssetImage(
            kLocationCircleIcon,
          ),
          height: 50,
          width: 50,
        ),
        Align(
            alignment: Alignment.center,
            child: Container(
               alignment: Alignment.center,
              padding: EdgeInsets.symmetric(horizontal: 2, vertical: 2),
              constraints: BoxConstraints(maxHeight: 30, maxWidth: 40),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: imagePath != null
                    ? Image.memory(
                        imagePath!,
                        fit: BoxFit.fill,
                        height: 30,
                        width:40,
                      )
                    : null,
              ),
            ))
      ],
    );
  }
}
