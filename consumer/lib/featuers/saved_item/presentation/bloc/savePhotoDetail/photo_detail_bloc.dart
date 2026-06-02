import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../data/models/SavePhotoItems.dart';

part 'photo_detail_event.dart';
part 'photo_detail_state.dart';

class PhotoDetailBloc extends Bloc<PhotoDetailEvent, PhotoDetailState> {

  SavePhotoItems? itemData;

  PhotoDetailBloc() : super(PhotoDetailInitial()) {
    on<PhotoDetailEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
