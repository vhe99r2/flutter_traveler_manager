import 'package:dartz/dartz.dart';
import 'package:tmo/featuers/me_profile/data/models/ProfileResponse.dart';
import 'package:tmo/featuers/me_profile/domain/repositories/me_profile_repository.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/model/Notification_list_response.dart';
import '../repository/notification_list_repository.dart';


class GetNotificationListUsecase implements UseCase<NotificationListResponse, NoParams> {
  final NotificationListRepository repository;
  GetNotificationListUsecase(this.repository);

  @override
  Future<Either<Failure, NotificationListResponse>> call(NoParams params) async {
    return await repository.getNotificationList();
  }
}

