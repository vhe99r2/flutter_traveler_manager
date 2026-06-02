import 'package:equatable/equatable.dart';

import '../widget/image_annotation.dart';


abstract class OutdoorImmersiveContentState extends Equatable {
  @override
  List<Object?> get props => [];
}

class OutdoorImmersiveContentInitial extends OutdoorImmersiveContentState {}

class OutdoorImmersiveContentLoading extends OutdoorImmersiveContentState {}

class OutdoorImmersiveContentLoaded extends OutdoorImmersiveContentState {
  final List<ImageAnnotation> annotations;

  OutdoorImmersiveContentLoaded({required this.annotations});

  @override
  List<Object?> get props => [annotations];
}

class OutdoorImmersiveContentError extends OutdoorImmersiveContentState {
  final String message;

  OutdoorImmersiveContentError(this.message);

  @override
  List<Object?> get props => [message];
}
