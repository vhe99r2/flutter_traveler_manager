import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/profile/data/models/member/TeamMemberResponse.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/profile_repository.dart';

class GetTeamMemberUsecase
    implements UseCase<TeamMemberResponse, TeamMemberListParams> {
  final ProfileRepository repository;
  GetTeamMemberUsecase(this.repository);

  @override
  Future<Either<Failure, TeamMemberResponse>> call(
      TeamMemberListParams params) async {
    return await repository.getTeamMember(params);
  }
}

class TeamMemberListParams extends Equatable {
  final int page;
  final int pageSize;
  final String search;
  final String startDate;
  final String endData;
  const TeamMemberListParams(
      {required this.page,
      required this.pageSize,
      required this.search,
      required this.startDate,
      required this.endData});

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};

    map['page'] = page;
    map['limit'] = pageSize;
    if (search.isNotEmpty) {
      map['search'] = search;
    }
    if (startDate.isNotEmpty) {
      map['startDate'] = startDate;
    }
    if (endData.isNotEmpty) {
      map['endDate'] = endData;
    }

    return map;
  }

  @override
  List<Object?> get props => [page, pageSize, search, startDate, endData];
}
