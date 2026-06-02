import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/collection/collection_create_new_item/domain/usecases/update_usecases.dart';
import 'package:tmo_institution/features/collection/collection_create_new_item/domain/usecases/usecases.dart';

abstract class CollectionCreateNewItemEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

// Add more events as needed
class CreateCollectionEvent extends CollectionCreateNewItemEvent {
  CreateCollectionEvent(this.param);

  final CreateNewCollectionParams param;
  @override
  List<Object?> get props => [param];
}

class UpdateCollectionDataEvent extends CollectionCreateNewItemEvent {
  final UpdateNewCollectionParams params;
  UpdateCollectionDataEvent(this.params);
  @override
  List<Object?> get props => [params];
}

class GetCollectionDetailEvent extends CollectionCreateNewItemEvent {}
