import 'package:flutter/cupertino.dart';

class OverlappedCarouselCardModel {
  final int id;
  double zIndex;
  final Widget? child;

  OverlappedCarouselCardModel({
    required this.id,
    this.zIndex = 0.0,
    this.child,
  });
}
