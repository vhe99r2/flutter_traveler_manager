import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../profile/data/models/ProfileData.dart';
import '../../../profile/domian/use_case/get_curator_profile_detail_usecase.dart';
import '../../../verifyOtp/data/models/newResponse/OrganizationDetails.dart';

part 'me_profile_event.dart';
part 'me_profile_state.dart';

class MeProfileBloc extends Bloc<MeProfileEvent, MeProfileState> {
  final GetCuratorProfileDetailUsecase _curatorProfileDetailUsecase;
  MeProfileBloc(this._curatorProfileDetailUsecase) : super(MeProfileInitial()) {
    on<GetOrganizationDataEvent>((event, emit) async {
      try {
        //   emit(MeProfileLoading());
        final result = await _curatorProfileDetailUsecase(NoParams());
        result.fold(
          (failure) => emit(MeProfileFail(failure)),
          (user) => emit(GetProfileDataState(user.data!)),
        );
      } catch (e) {
        emit(MeProfileFail(CacheFailure()));
      }
    });
  }
}
