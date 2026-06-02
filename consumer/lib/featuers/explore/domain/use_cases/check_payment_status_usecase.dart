import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/models/ticket_invite_response.dart';
import '../repositories/location_repository.dart';

class CheckPaymentStatusUseCase
    implements UseCase<TicketInviteResponse, CheckPaymentStatusParams> {
  final LocationRepository repository;

  CheckPaymentStatusUseCase(this.repository);

  @override
  Future<Either<Failure, TicketInviteResponse>> call(
      CheckPaymentStatusParams params) async {
    return await repository.checkPaymentStatus(params);
  }
}

class CheckPaymentStatusParams extends Equatable {
  final int siteId;

  const CheckPaymentStatusParams({
    required this.siteId,
  });

  Map<String, dynamic> toJson() => {
    'site_id': siteId,
  };

  @override
  List<Object?> get props => [siteId];
}