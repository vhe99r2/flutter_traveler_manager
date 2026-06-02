import 'package:bloc/bloc.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/domain/use_cases/create_source_contact_entity_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/domain/use_cases/delete_source_contact_entity_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/domain/use_cases/get_source_contact_entity_list_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/domain/use_cases/update_source_contact_entity_usecase%20copy.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/presentation/bloc/source_contact_entity_event.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/presentation/bloc/source_contact_entity_state.dart';
import '../../../../../../core/error/failures.dart';

class SourceContactEntityBloc
    extends Bloc<SourceContactEntityEvent, SourceContactEntityState> {
  final GetSourceContactEntityListUsecase _getSourceContactEntityListUsecase;
  final CreateSourceContactEntityUsecase _createSourceContactEntityUsecase;
  final UpdateSourceContactEntityUsecase _updateSourceContactEntityUsecase;
  final DeleteSourceContactEntityUsecase _deleteSourceContactEntityUsecase;

  var title = "";
  bool isContact = true;
  int pageSize = 10;
  String search = "";
  int totalPage = 1;
  int currentPage = 1;
  String? selectedItem;

  SourceContactEntityBloc(
      this._getSourceContactEntityListUsecase,
      this._createSourceContactEntityUsecase,
      this._updateSourceContactEntityUsecase,
      this._deleteSourceContactEntityUsecase)
      : super(SourceContactEntityInitial()) {
    on<GetSourceContactEntityListDataEvent>((event, emit) async {
      try {
        emit(SourceContactEntityListLoading());
        final result = await _getSourceContactEntityListUsecase(
            SourceContactEntityListParams(
                page: currentPage,
                pageSize: pageSize,
                search: search,
                isContact: isContact));
        result.fold(
          (failure) => emit(SourceContactEntityFail(failure)),
          (user) {
            emit(SourceContactEntityListSuccess(user.data!.items!));
            totalPage = user.data!.meta?.totalPages ?? 0;
            currentPage = user.data!.meta?.currentPage ?? 0;
          },
        );
      } catch (e) {
        emit(SourceContactEntityFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });

    on<CreateSourceContactEntityEvent>((event, emit) async {
      try {
        emit(SourceContactEntityListLoading());
        final result = await _createSourceContactEntityUsecase(event.params);
        result.fold(
          (failure) => emit(SourceContactEntityFail(failure)),
          (user) {
            emit(CreateSourceContactEntitySuccess(user));
          },
        );
      } catch (e) {
        emit(SourceContactEntityFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<UpdateSourceContactEntityEvent>((event, emit) async {
      try {
        emit(SourceContactEntityListLoading());
        final result = await _updateSourceContactEntityUsecase(
            UpdateSourceContactEntityParams(
                updateId: event.updateId, updatedData: event.params));
        result.fold(
          (failure) => emit(SourceContactEntityFail(failure)),
          (user) {
            emit(UpdateSourceContactEntitySuccess(user.data, event.updateId));
          },
        );
      } catch (e) {
        emit(SourceContactEntityFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<DeleteSourceContactEntityEvent>((event, emit) async {
      try {
        emit(SourceContactEntityListLoading());
        final result = await _deleteSourceContactEntityUsecase(event.deleteId);
        result.fold(
          (failure) => emit(SourceContactEntityFail(failure)),
          (user) {
            emit(DeleteSourceContactEntitySuccess(event.deleteId.deleteId));
          },
        );
      } catch (e) {
        emit(SourceContactEntityFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
  }
}
