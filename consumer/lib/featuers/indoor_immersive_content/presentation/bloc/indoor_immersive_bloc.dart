import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo/featuers/sitePreview/data/models/SiteDetailData.dart';

import '../../../sitePreview/data/models/OrganizationTmoSitePhoto.dart';

part 'indoor_immersive_event.dart';
part 'indoor_immersive_state.dart';

class IndoorImmersiveBloc extends Bloc<IndoorImmersiveEvent, IndoorImmersiveState> {

  OrganizationTmoSitePhoto? photoData;
  SiteDetailData? siteDetailData;
  String? photoAlbumName;

  IndoorImmersiveBloc() : super(IndoorImmersiveInitial()) {
    on<IndoorImmersiveEvent>((event, emit) {

    });
  }
}
