import 'package:equatable/equatable.dart';
import 'package:tmo_institution/core/error/failures.dart';
import '../../data/models/create_duplicate_tmo_site_response.dart';
import '../../data/models/language/language_data_items.dart';

abstract class SiteDuplicateState extends Equatable {
  @override
  List<Object?> get props => [];
}

class SiteDuplicatePopupInitial extends SiteDuplicateState {}

class SiteDuplicatePopupLoading extends SiteDuplicateState {}

class SiteDuplicatePopupSuccess extends SiteDuplicateState {}

class SiteDuplicatePopupFailure extends SiteDuplicateState {
  final Failure failure;

  SiteDuplicatePopupFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}

class CreatedSiteDataSuccess extends SiteDuplicateState {
  final CreateDuplicateTmoSiteResponse? createdSiteDataItems;
  CreatedSiteDataSuccess(this.createdSiteDataItems);
  @override
  List<Object?> get props => [createdSiteDataItems];
}

class SiteDuplicateUpdateDataSuccess extends SiteDuplicateState {
  final CreateDuplicateTmoSiteResponse? createdSiteDataItems;
  SiteDuplicateUpdateDataSuccess(this.createdSiteDataItems);
  @override
  List<Object?> get props => [createdSiteDataItems];
}

class SiteDuplicateDeletePhotoDataSuccess extends SiteDuplicateState {}

class GetSiteCreateLanguagesDetailDataSuccess extends SiteDuplicateState {
  final List<LanguageDataItems> languageDatas;
  GetSiteCreateLanguagesDetailDataSuccess(this.languageDatas);
  @override
  List<Object?> get props => [languageDatas];
}
