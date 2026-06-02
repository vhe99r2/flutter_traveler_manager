import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../repositories/collection_item_repository.dart';

class DeleteCollectionListItemUsecase
    implements UseCase<SignupResponse, String> {
  final CollectionItemRepository repository;
  DeleteCollectionListItemUsecase(this.repository);

  @override
  Future<Either<Failure, SignupResponse>> call(String id) async {
    return await repository.deleteCollectionItem(id);
  }
}
