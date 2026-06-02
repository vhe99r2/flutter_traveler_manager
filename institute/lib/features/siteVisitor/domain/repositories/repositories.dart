import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/siteVisitor/data/models/site_visitor_response.dart';

import '../use_cases/get_site_visitor_usecases.dart';


abstract class SiteVisitorRepository {
  Future<Either<Failure, SiteVisitorResponse>> getSiteVisitors(SiteVisitorParams params);
}
