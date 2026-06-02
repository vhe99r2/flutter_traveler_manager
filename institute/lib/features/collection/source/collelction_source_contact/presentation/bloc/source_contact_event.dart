import 'package:tmo_institution/features/collection/source/collelction_source_contact/domain/use_cases/create_source_contact_usecase.dart';

sealed class SourceContactEvent {}

class GetSourceContactListDataEvent extends SourceContactEvent {
  GetSourceContactListDataEvent();
}

class UpdateSourceContactEvent extends SourceContactEvent {
  final CreateSourceContactParams params;
  final int updateId;
  UpdateSourceContactEvent(this.params, this.updateId);
}

class DeleteSourceContactEvent extends SourceContactEvent {
  final int deleteId;
  DeleteSourceContactEvent(this.deleteId);
}

class CreateSourceContactEvent extends SourceContactEvent {
  final CreateSourceContactParams params;
  CreateSourceContactEvent(this.params);
}
