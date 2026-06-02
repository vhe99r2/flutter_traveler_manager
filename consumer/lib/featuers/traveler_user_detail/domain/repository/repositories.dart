import 'package:dartz/dartz.dart';
import 'package:tmo/core/error/failures.dart';
import '../../data/model/Traveler_user_detail_response.dart';



abstract class TravelerUserDetailRepository {
  Future<Either<Failure, TravelerUserDetailResponse>>
      onGetTravelerDetail( int userId);
}
