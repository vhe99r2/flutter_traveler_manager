import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../profile/data/models/ProfileData.dart';
import '../../../profile/domian/use_case/get_curator_profile_detail_usecase.dart';
import '../../../verifyOtp/data/models/newResponse/OrganizationDetails.dart';

part 'organization_event.dart';
part 'organization_state.dart';

class OrganizationBloc extends Bloc<OrganizationEvent, OrganizationState> {
  final GetCuratorProfileDetailUsecase _curatorProfileDetailUsecase;
  OrganizationBloc(this._curatorProfileDetailUsecase)
      : super(OrganizationInitialState()) {
    on<OrganizationEvent>((event, emit) {});

    on<GetOrganizationDataEvent>((event, emit) async {
      try {
        final result = await _curatorProfileDetailUsecase(NoParams());
        result.fold(
          (failure) => emit(OrganizationDataFail(failure)),
          (user) => emit(GetProfileDataState(user.data!)),
        );
      } catch (e) {
        emit(OrganizationDataFail(CacheFailure()));
      }
    });
  }
}
