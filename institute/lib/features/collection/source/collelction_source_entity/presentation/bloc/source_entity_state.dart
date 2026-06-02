import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/models/SourceEntityDataItems.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/models/createSourceEntity/Create_source_entity_response.dart';

sealed class SourceEntityState {}

final class SourceEntityInitial extends SourceEntityState {}

final class SourceEntityListLoading extends SourceEntityState {}

final class SourceEntityListSuccess extends SourceEntityState {
  final List<SourceEntityDataItems> response;
  SourceEntityListSuccess(this.response);
}

final class CreateSourceEntitySuccess extends SourceEntityState {
  //final SourceEntityDataItems createdData;
  final CreateSourceEntityResponse response;
  CreateSourceEntitySuccess(this.response);
}

final class UpdateSourceEntitySuccess extends SourceEntityState {
  //final SourceEntityDataItems createdData;
  final SourceEntityDataItems? reponse;
  final int updateId;
  UpdateSourceEntitySuccess(this.reponse, this.updateId);
}

final class DeleteSourceEntitySuccess extends SourceEntityState {
  //final SourceEntityDataItems createdData;

  final int deleteId;
  DeleteSourceEntitySuccess(this.deleteId);
}

final class SourceEntityFail extends SourceEntityState {
  final Failure failure;
  SourceEntityFail(this.failure);
  @override
  List<Object> get props => [failure];
}
