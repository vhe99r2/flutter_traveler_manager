part of 'collection_attachment_bloc.dart';

abstract class CollectionAttachmentState {}

class CollectionAttachmentInitial extends CollectionAttachmentState {}

class CollectionAttachmentUpdated extends CollectionAttachmentState {
  final bool isGrid;
  final List<File> selectedFiles;

  CollectionAttachmentUpdated(
      {required this.isGrid, required this.selectedFiles});
}

class CollectionAddPhotoMediaSuccess extends CollectionAttachmentState {
  //
  final AddPhotoResponse addPhotoResponse;
  CollectionAddPhotoMediaSuccess({required this.addPhotoResponse});
}

class CollectionAttachmentFailure extends CollectionAttachmentState {
  final Failure failure;

  CollectionAttachmentFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}

class CollectionAttachmentLoading extends CollectionAttachmentState {}

class CollectionAttachmenSuccess extends CollectionAttachmentState {}

class CollectionAddAttachmentSuccess extends CollectionAttachmentState {
  //
  final AddAttachmentResponse addAttachmentResponse;
  CollectionAddAttachmentSuccess({required this.addAttachmentResponse});
}

class CollectionMediaFailure extends CollectionAttachmentState {
  final Failure failure;

  CollectionMediaFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}
