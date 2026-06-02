import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/data/models/SourceContactEntityDataItems.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/data/models/createContactEntity/Create_source_contact_entity_response.dart';

sealed class SourceContactEntityState {}

final class SourceContactEntityInitial extends SourceContactEntityState {}

final class SourceContactEntityListLoading extends SourceContactEntityState {}

final class SourceContactEntityListSuccess extends SourceContactEntityState {
  final List<SourceContactEntityDataItems> response;
  SourceContactEntityListSuccess(this.response);
}

final class CreateSourceContactEntitySuccess extends SourceContactEntityState {
  //final SourceContactEntityDataItems createdData;
  final CreateSourceContactEntityResponse response;
  CreateSourceContactEntitySuccess(this.response);
}

final class UpdateSourceContactEntitySuccess extends SourceContactEntityState {
  //final SourceContactEntityDataItems createdData;
  final SourceContactEntityDataItems? reponse;
  final int updateId;
  UpdateSourceContactEntitySuccess(this.reponse, this.updateId);
}

final class DeleteSourceContactEntitySuccess extends SourceContactEntityState {
  //final SourceContactEntityDataItems createdData;

  final int deleteId;
  DeleteSourceContactEntitySuccess(this.deleteId);
}

final class SourceContactEntityFail extends SourceContactEntityState {
  final Failure failure;
  SourceContactEntityFail(this.failure);
  @override
  List<Object> get props => [failure];
}
