import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../siteMapPreview/data/models/site_preview_response.dart';
import '../../../siteMapPreview/domain/repository/site_preview_repository.dart';

class GetSitePreviewEncriptedIdUsecase {
  final SitePreviewRepo repository;

  GetSitePreviewEncriptedIdUsecase(this.repository);

  Future<Either<Failure, SitePreviewResponse>> call(SitePreviewEncriptedParams param) async {
    if(param.siteId.length>5){
      print("surce ---${param.source}");
      return await repository.getSitePreviewEncripted(param);
    }else{
      return await repository.getSitePreview(int.tryParse(param.siteId)??0);
    }
  }
}


class SitePreviewEncriptedParams  extends Equatable{
  final String siteId;
  final String ticketId;
  final String source;
  final String userType;
  const SitePreviewEncriptedParams({
    required this.siteId,
    required this.ticketId,
    required this.source,
    required this.userType,
  });

  Map<String, dynamic> toJson() => {
    "site_id": siteId,
    "ticket_id": ticketId,
    "source_type": source,
    "ticketType": userType,
  };

  @override
  // TODO: implement props
  List<Object?> get props => [siteId,source,userType,ticketId];
}