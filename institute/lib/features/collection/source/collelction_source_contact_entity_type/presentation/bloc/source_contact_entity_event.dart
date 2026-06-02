import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/domain/use_cases/create_source_contact_entity_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/domain/use_cases/delete_source_contact_entity_usecase.dart';

sealed class SourceContactEntityEvent {}

class GetSourceContactEntityListDataEvent extends SourceContactEntityEvent {
  GetSourceContactEntityListDataEvent();
}

class UpdateSourceContactEntityEvent extends SourceContactEntityEvent {
  final CreateSourceContactEntityParams params;
  final int updateId;
  UpdateSourceContactEntityEvent(this.params, this.updateId);
}

class DeleteSourceContactEntityEvent extends SourceContactEntityEvent {
  final DeleteSourceContactEntityParams deleteId;
  DeleteSourceContactEntityEvent(this.deleteId);
}

class CreateSourceContactEntityEvent extends SourceContactEntityEvent {
  final CreateSourceContactEntityParams params;
  CreateSourceContactEntityEvent(this.params);
}
