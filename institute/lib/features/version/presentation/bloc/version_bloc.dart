import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';

import '../../../../core/error/failures.dart';
import '../../domain/use_cases/get_version_usecase.dart';

part 'version_event.dart';
part 'version_state.dart';

class VersionBloc extends Bloc<VersionEvent, VersionState> {
  final GetVersionUsecase _getVersionUsecase;

  VersionBloc( this._getVersionUsecase) : super(VersionInitial()) {
    on<VersionEvent>((event, emit) {

    });
    on<CheckVersion>((event, emit) async{
      print("line----20");
      try {
        emit(VersionLoading());
        final result = await _getVersionUsecase(NoParams());
        result.fold(
              (failure) => emit(VersionFail(failure)),
              (user) => emit(GetAppVersionSuccess(user!)),
        );
      } catch (e) {
        print("line----29");
        emit(VersionFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
  }
}
