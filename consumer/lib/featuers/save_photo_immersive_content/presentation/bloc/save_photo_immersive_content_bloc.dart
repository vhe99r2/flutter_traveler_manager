import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../saved_item/data/models/SavePhotoItems.dart';

part 'save_photo_immersive_content_event.dart';
part 'save_photo_immersive_content_state.dart';

class SavePhotoImmersiveContentBloc extends Bloc<SavePhotoImmersiveContentEvent, SavePhotoImmersiveContentState> {
  SavePhotoItems? savePhotoItems;
  SavePhotoImmersiveContentBloc() : super(SavePhotoImmersiveContentInitial()) {
    on<SavePhotoImmersiveContentEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
