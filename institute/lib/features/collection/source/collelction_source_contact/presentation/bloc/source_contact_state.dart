import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/data/models/SourceContactDataItems.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/data/models/createContactEntity/Create_source_contact_response.dart';

sealed class SourceContactState {}

final class SourceContactInitial extends SourceContactState {}

final class SourceContactListLoading extends SourceContactState {}

final class SourceContactListSuccess extends SourceContactState {
  final List<SourceContactDataItems> response;
  SourceContactListSuccess(this.response);
}

final class CreateSourceContactSuccess extends SourceContactState {
  //final SourceContactDataItems createdData;
  final CreateSourceContactResponse response;
  CreateSourceContactSuccess(this.response);
}

final class UpdateSourceContactSuccess extends SourceContactState {
  //final SourceContactDataItems createdData;
  final SourceContactDataItems? reponse;
  final int updateId;
  UpdateSourceContactSuccess(this.reponse, this.updateId);
}

final class DeleteSourceContactSuccess extends SourceContactState {
  //final SourceContactDataItems createdData;

  final int deleteId;
  DeleteSourceContactSuccess(this.deleteId);
}

final class SourceContactFail extends SourceContactState {
  final Failure failure;
  SourceContactFail(this.failure);
  @override
  List<Object> get props => [failure];
}
