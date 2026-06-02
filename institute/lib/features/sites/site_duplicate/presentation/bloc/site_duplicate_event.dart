import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/CreateSiteParams.dart';
import 'package:tmo_institution/features/sites/site_duplicate/data/models/CreateSiteParams.dart';

abstract class SiteDuplicateEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

// Add more events as needed
class CreateSiteEvent extends SiteDuplicateEvent {
  CreateSiteEvent(this.param);

  final CreateDuplicateSiteParams param;
  @override
  List<Object?> get props => [param];
}

class UpdateSiteDuplicateEvent extends SiteDuplicateEvent {
  UpdateSiteDuplicateEvent(this.param);

  final CreateDuplicateSiteParams param;

  @override
  List<Object?> get props => [param];
}

class GetSiteDuplicateLanguagesDetailEvent extends SiteDuplicateEvent {
  GetSiteDuplicateLanguagesDetailEvent();
}
