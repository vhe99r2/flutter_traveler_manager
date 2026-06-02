import 'package:tmo_institution/features/collection/source/collelction_source_entity/domain/use_cases/create_source_entity_usecase.dart';

sealed class SourceEntityEvent {}

class GetSourceEntityListDataEvent extends SourceEntityEvent {
  GetSourceEntityListDataEvent();
}

class UpdateSourceEntityEvent extends SourceEntityEvent {
  final CreateSourceEntityParams params;
  final int updateId;
  UpdateSourceEntityEvent(this.params, this.updateId);
}

class DeleteSourceEntityEvent extends SourceEntityEvent {
  final int deleteId;
  DeleteSourceEntityEvent(this.deleteId);
}

class CreateSourceEntityEvent extends SourceEntityEvent {
  final CreateSourceEntityParams params;
  CreateSourceEntityEvent(this.params);
}
