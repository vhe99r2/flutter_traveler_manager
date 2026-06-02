import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/collection/collection_barcode/domain/repositories/collection_barcode_repository.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';
import '../../data/models/CreateBarcodeResponse.dart';

class CreateCollectionBarcodeUseCase
    implements UseCase<CreateBarcodeResponse, NoParams> {
  final CollectionBarcodeRepository repository;
  CreateCollectionBarcodeUseCase(this.repository);

  @override
  Future<Either<Failure, CreateBarcodeResponse>> call(NoParams params) async {
    return await repository.createCollectionBarcode();
  }
}

class CreateCollectionBarcodeParams extends Equatable {
  final String barcode;
  const CreateCollectionBarcodeParams({required this.barcode});

  Map<String, dynamic> toJson() => {
        "name": barcode,
      };

  @override
  List<Object?> get props => [barcode];
}
