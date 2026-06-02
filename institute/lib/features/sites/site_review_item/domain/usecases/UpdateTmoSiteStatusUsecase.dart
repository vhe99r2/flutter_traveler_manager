import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../../../../signup/data/models/user/signup_response.dart';
import '../../data/models/site_publish_request.dart';
import '../repositories/site_item_repository.dart';

class UpdateTmoSiteStatusUseCase implements UseCase<SignupResponse, SiteStatusUpdateParams> {
  final SiteReviewItemRepository repository;
  UpdateTmoSiteStatusUseCase(this.repository);

  @override
  Future<Either<Failure, SignupResponse>> call(SiteStatusUpdateParams params) async {
    return await repository.updateStatus(params.id, params.request);
  }
}

class SiteStatusUpdateParams extends Equatable {
  final String id;
  final SitePublishRequest request;
  const SiteStatusUpdateParams(
      {required this.id,
        required this.request});


  // Map<String, dynamic> toJson() {
  //   final map = <String, dynamic>{};
  //   map['id'] = id;
  //   map['status'] = request;
  //   return map;
  // }


  @override
  List<Object?> get props => [id,request];
}
