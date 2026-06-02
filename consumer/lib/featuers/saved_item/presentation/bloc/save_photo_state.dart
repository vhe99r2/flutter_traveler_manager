part of 'save_photo_bloc.dart';

@immutable
sealed class SavePhotoState {}

final class SavePhotoInitial extends SavePhotoState {}

class SavePhotoLoading extends SavePhotoState {}

class SavePhotoLoaded extends SavePhotoState {
  final List<SavePhotoItems> responseData;
  SavePhotoLoaded(this.responseData);
}

class SavePhotoError extends SavePhotoState {
  final String message;
  SavePhotoError(this.message);
}