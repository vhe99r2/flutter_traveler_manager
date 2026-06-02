import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../sitePreview/data/models/OrganizationTmoSitePhoto.dart';
import 'outdoor_immersive_content_event.dart';
import 'outdoor_immersive_content_state.dart';

class OutdoorImmersiveContentBloc extends Bloc<OutdoorImmersiveContentEvent, OutdoorImmersiveContentState> {
  OrganizationTmoSitePhoto? photoData;
  String? photoAlbumName;
  OutdoorImmersiveContentBloc()
      : super(OutdoorImmersiveContentInitial()) {
    on<LoadOutdoorContentEvent>(_onLoadContent);
  }

  void _onLoadContent(
      LoadOutdoorContentEvent event,
      Emitter<OutdoorImmersiveContentState> emit,
      ) async {
    emit(OutdoorImmersiveContentLoading());

    await Future.delayed(const Duration(seconds: 1));

    emit(OutdoorImmersiveContentLoaded(annotations: event.annotations));
  }

}
