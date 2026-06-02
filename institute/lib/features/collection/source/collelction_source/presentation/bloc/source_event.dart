part of 'source_bloc.dart';

@immutable
sealed class SourceEvent {}

class GetSourceListDataEvent extends SourceEvent {
  GetSourceListDataEvent();
}

class UpdateSourceEvent extends SourceEvent {
  final CreateSourceParams params;
  final int updateId;
  UpdateSourceEvent(this.params, this.updateId);
}

class DeleteSourceEvent extends SourceEvent {
  final int deleteId;
  DeleteSourceEvent(this.deleteId);
}

class CreateSourceEvent extends SourceEvent {
  final CreateSourceParams params;
  CreateSourceEvent(this.params);
}
