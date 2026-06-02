import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tmo_institution/core/constant/images.dart';
import 'dart:ui' as ui;
import 'dart:typed_data';

class CustomMarker extends StatelessWidget {
  final Uint8List? imagePath;

  const CustomMarker({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Image(
          image: AssetImage(
            kLocationIcon,
          ),
          height: 80,
          width: 80,
        ),
        Align(
            alignment: Alignment.center,
            child: Container(
              margin: const EdgeInsets.only(bottom: 13),
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
              constraints: const BoxConstraints(maxHeight: 30, maxWidth: 37),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: imagePath != null
                    ? Image.memory(
                        imagePath!,
                        fit: BoxFit.fill,
                        height: 20,
                        width: 30,
                      )
                    : null,
              ),
            ))
      ],
    );
  }
}
