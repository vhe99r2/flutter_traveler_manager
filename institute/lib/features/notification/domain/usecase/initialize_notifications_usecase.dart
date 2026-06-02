// import '../../data/repository/notification_repository_impl.dart';
// import '../repository/notification_repository.dart';
//
// class InitializeNotificationsUseCase {
//   final NotificationRepository _repository;
//
//   InitializeNotificationsUseCase(this._repository);
//
//   Future<void> call() async {
//     return await _repository.initialize();
//   }
// }

import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../repository/notification_repository.dart';

class InitializeNotifications {
  final NotificationRepository repository;

  InitializeNotifications(this.repository);

  Future<Either<Failure, void>> call(Function(String?, Map<String, dynamic>?) onNotificationTap) async {
    try {
      await repository.initializeNotifications(onNotificationTap);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure("error"));
    }
  }
}
