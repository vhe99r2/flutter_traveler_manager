// import '../../data/repository/notification_repository_impl.dart';
// import '../repository/notification_repository.dart';
//
// class GetFcmTokenUseCase {
//   final NotificationRepository _repository;
//
//   GetFcmTokenUseCase(this._repository);
//
//   Future<String?> call() async {
//     return await _repository.getFcmToken();
//   }
// }
import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../repository/notification_repository.dart';

class GetToken {
  final NotificationRepository repository;

  GetToken(this.repository);

  Future<Either<Failure, String?>> call() async {
    try {
      final token = await repository.getToken();
      return Right(token);
    } catch (e) {
      return Left(ServerFailure("error"));
    }
  }
}
