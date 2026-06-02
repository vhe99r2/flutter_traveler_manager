part of 'source_bloc.dart';

@immutable
sealed class SourceState {}

final class SourceInitial extends SourceState {}

final class SourceListLoading extends SourceState {}

final class SourceListSuccess extends SourceState {
  final List<SourceDataItems> response;
  SourceListSuccess(this.response);
}

final class CreateSourceSuccess extends SourceState {
  //final SourceDataItems createdData;
  final CreateSourceResponse response;
  CreateSourceSuccess(this.response);
}

final class UpdateSourceSuccess extends SourceState {
  //final SourceDataItems createdData;
  final SourceDataItems? reponse;
  final int updateId;
  UpdateSourceSuccess(this.reponse, this.updateId);
}

final class DeleteSourceSuccess extends SourceState {
  //final SourceDataItems createdData;

  final int deleteId;
  DeleteSourceSuccess(this.deleteId);
}

final class SourceFail extends SourceState {
  final Failure failure;
  SourceFail(this.failure);
  @override
  List<Object> get props => [failure];
}
