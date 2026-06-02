import 'package:dartz/dartz.dart';
import 'package:tmo/featuers/me_profile/data/models/ProfileResponse.dart';
import '../../../../core/error/failures.dart';
import '../../../verifyOtp/data/models/ConsumerVerifyData.dart';
import '../../data/model/Notification_list_response.dart';


abstract class NotificationListRepository {
  Future<Either<Failure,NotificationListResponse>> getNotificationList();

}
