import 'package:equatable/equatable.dart';

import '../widget/image_annotation.dart';


abstract class OutdoorImmersiveContentEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadOutdoorContentEvent extends OutdoorImmersiveContentEvent {
  final List<ImageAnnotation> annotations;

  LoadOutdoorContentEvent(this.annotations);

  @override
  List<Object?> get props => [annotations];
}
