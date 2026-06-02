part of 'save_photo_bloc.dart';

@immutable
sealed class SavePhotoEvent {}

class LoadSavePhotoEvent extends SavePhotoEvent {
  LoadSavePhotoEvent();
}