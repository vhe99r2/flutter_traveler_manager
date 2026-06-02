import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/organization_data/data/models/Add_in_out_method_response.dart';
import 'package:tmo_institution/features/organization_data/data/models/ExportDataResponse.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../repositories/export_file_repository.dart';

class AddInOutMethodUsecase
    implements UseCase<AddInOutMethodResponse, AddInOutMethodParams> {
  final ExportFileRepository repository;
  AddInOutMethodUsecase(this.repository);

  @override
  Future<Either<Failure, AddInOutMethodResponse>> call(
      AddInOutMethodParams params) async {
      if(params.id!=null){
        return await repository.editINOutMethod(params);
      }else{
        return await repository.addINOutMethod(params);
      }


  }
}

class AddInOutMethodParams extends Equatable {
  final int ? id;
  final String? itemStatus;
  final String? itemStatusType;
  const AddInOutMethodParams({this.id,required this.itemStatus, required this.itemStatusType});

  Map<String, dynamic> toJson() => {"name": itemStatus, "status_type": itemStatusType};

  @override
  List<Object?> get props => [id,itemStatusType, itemStatusType];
}
