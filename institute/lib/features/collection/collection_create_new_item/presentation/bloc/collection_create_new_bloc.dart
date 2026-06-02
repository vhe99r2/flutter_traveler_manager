import 'package:bloc/bloc.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_create_new_item/domain/usecases/get_collection_detail_create_new_item_usecases.dart';
import 'package:tmo_institution/features/collection/collection_create_new_item/domain/usecases/usecases.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/CollectionDataItems.dart';
import 'package:tmo_institution/features/collection/collection_parent_set/data/models/CollectionParentSetListDataItem.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/SubCollectionListDataItems.dart';
import '../../domain/usecases/update_usecases.dart';
import 'collection_create_new_event.dart';
import 'collection_create_new_state.dart';

class CollectionCreateNewItemBloc
    extends Bloc<CollectionCreateNewItemEvent, CollectionCreateNewItemState> {
  final CollectionCreateNewItemUsecase collectionCreateNewItemUseCase;
  final UpdateCollectionCreateNewItemUsecase
      updateCollectionCreateNewItemUsecase;
  final GetCollectionCreateNewItemDetailUsecases
      getCollectionCreateNewItemDetailUsecases;
  CollectionDataItems? editItem;
  ParentSetListDataItem? parentSetListDataItem;
  SubCollectionListDataItems? organizationSubcollection;

  CollectionCreateNewItemBloc(
      {required this.collectionCreateNewItemUseCase,
      required this.updateCollectionCreateNewItemUsecase,
      required this.getCollectionCreateNewItemDetailUsecases})
      : super(CollectionCreateNewItemPopupInitial()) {
    on<CreateCollectionEvent>(onSubmit);
    on<UpdateCollectionDataEvent>(onUpdateCollectionData);
  }

  void onGetCollectionDetail(GetCollectionDetailEvent event,
      Emitter<CollectionCreateNewItemState> emit) async {
    try {
      emit(CollectionCreateNewItemPopupLoading());
      final result =
          await getCollectionCreateNewItemDetailUsecases(editItem!.id!);
      result.fold(
        (failure) => emit(CollectionCreateNewItemPopupFailure(
          failure,
        )),
        (user) {
          editItem = user.data;
          emit(GetCollectionDataSuccess(user.data!));
        },
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(CollectionCreateNewItemPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void onSubmit(CreateCollectionEvent event,
      Emitter<CollectionCreateNewItemState> emit) async {
    try {
      emit(CollectionCreateNewItemPopupLoading());
      final result = await collectionCreateNewItemUseCase(event.param);
      result.fold(
        (failure) => emit(CollectionCreateNewItemPopupFailure(
          failure,
        )),
        (user) => emit(CollectionCreateNewItemPopupSuccess(user.data)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(CollectionCreateNewItemPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  onUpdateCollectionData(UpdateCollectionDataEvent event,
      Emitter<CollectionCreateNewItemState> emit) async {
    try {
      emit(CollectionCreateNewItemPopupLoading());
      final result = await updateCollectionCreateNewItemUsecase(event.params);
      result.fold(
        (failure) => emit(CollectionCreateNewItemPopupFailure(
          failure,
        )),
        (user) => emit(CollectionUpdateDataSuccess()),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(CollectionCreateNewItemPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }
}
