import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/CollectionItemData.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/data/models/SourceDataItems.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/data/models/CollectionAcquisitionDataItems.dart';
import 'package:tmo_institution/features/collection/collection_category/data/models/createCategory/CreateCategoryData.dart';
import 'package:tmo_institution/features/collection/collection_condition/data/models/ConditionListDataItem.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/CollectionDataItems.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/OrganizationCollectionImages.dart';
import '../../../collection_item/data/models/OrganizationCollectionDocuments.dart';
import 'package:tmo_institution/features/collection/collection_item_type/data/models/CollectionItemTypeListDataItem.dart';
import 'package:tmo_institution/features/collection/collection_parent_set/data/models/CollectionParentSetListDataItem.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/delete_photo_usercases.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/delete_set_of_items.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/get_collection_detail_usecases.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/update_photo_usecases.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/usecases.dart';
import 'package:tmo_institution/features/collection/collection_location/data/models/CollectionLocationItems.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/SubCollectionListDataItems.dart';
import '../../domain/usecases/update_usecases.dart';
import '../../domain/usecases/upload_thumbnail_usecase.dart';
import '../../data/models/MediaItem.dart';
import 'collection_view_event.dart';
import 'collection_view_state.dart';

class CollectionViewBloc
    extends Bloc<CollectionViewEvent, CollectionViewState> {
  final CollectionViewUsecase collectionViewUseCase;
  final AddPhotoCollectionViewUsecase addPhotoCollectionViewUsecase;
  final DeletePhotoCollectionViewUsecase deletePhotoCollectionViewUsecase;
  final UpdateCollectionViewUsecase updateCollectionViewUsecase;
  final GetCollectionDetailUsecases getCollectionDetailUsecases;
  final CollectionChildViewUsecase collectionChildViewUseCase;
  final UpdateCollectionChildViewUsecase updateCollectionChildViewUsecase;
  final AddThumbnailCollectionViewUsecase addThumbnailCollectionViewUsecase;
  final DeleteSetOfItemsPhotoUsecase deleteSetOfItemsPhotoUsecase;

  CollectionItemData? editItemData;
  CollectionDataItems? editItem;
  ParentSetListDataItem? parentSetListDataItem;
  CollectionItemTypeListDataItem? itemTypeSelectedItem;
  List<CollectionAcquisitionDataItems?> acquisitionSelectedItem = [];
  List<SourceDataItems?> sourceSelectedItem = [];
  List<SourceDataItems?> ownerSelectedItem = [];
  List<SubCollectionListDataItems?> selectSubCollectionItem = [];
  List<CreateCategoryData?> selectedCategoryData = [];
  List<ConditionListDataItem?> selectedConditionData = [];
  List<CollectionLocationItems?> locationSelectedItem = [];
  List<String> threeDUrlList = [];
  List<OrganizationCollectionImages> delelteOrganizationCollectionImages = [];
  List<OrganizationCollectionDocuments> deleteOrganizationCollectionDocuments = [];
  String nameController = "";
  int itemCount = 1;
  String collectionName = "";
  int organizationCollectionId = 0;
  List<CollectionDataItems?> collectionDataItems = [];
  int originalItemCount = 0;
  File? currentThumbnail;
  CollectionViewBloc(
      {required this.collectionViewUseCase,
      required this.addPhotoCollectionViewUsecase,
      required this.deletePhotoCollectionViewUsecase,
      required this.updateCollectionViewUsecase,
      required this.getCollectionDetailUsecases,
      required this.collectionChildViewUseCase,
      required this.updateCollectionChildViewUsecase,
      required this.addThumbnailCollectionViewUsecase,
      required this.deleteSetOfItemsPhotoUsecase
      })
      : super(CollectionViewPopupInitial()) {
    on<CreateCollectionEvent>(onSubmit);
    on<CreateChildCollectionEvent>(onCreateChild);
    on<UpdateFilesEvent>(onUpdatePhoto);
    on<DeleteFilesEvent>(onDeletePhoto);
    on<DeleteSetOfItemsFilesEvent>(onDeleteSetOfItemsPhoto);
    on<UpdateCollectionDataEvent>(onUpdateCollectionData);
    on<UpdateCollectionChildDataEvent>(onUpdateCollectionChildData);
    on<AddThumbnailEvent>(onAddThumbnail);
    on<AddFilesEvent>((event, emit) {
      emit(SelectedFilesItemState(event.newFiles));
    });

    on<AddThreeDUrlEvent>((event, emit) {
      emit(SelectedThreeDUrlItemState(event.threeDUrls));
    });
    on<GetCollectionDetailEvent>(onGetCollectionDetail);

    on<AddAttachmentFilesEvent>((event, emit) {
      emit(SelectedAttachmentsFilesItemState(event.newFiles));
    });
    on<ItemTypeSelectedEvent>((event, emit) {
      emit(SelectedItemTypeItemState(event.selected));
    });
    on<DimensionsSelectedEvent>((event, emit) {
      emit(SelectedDimensionsState(event.selected));
    });
    on<WeightDimensionsSelectedEvent>((event, emit) {
      emit(WeightSelectedDimensionsState(event.selected));
    });
    on<SourceSelectedEvent>((event, emit) {
      emit(SelectedSourceItemState(event.selected));
    });

    on<AcquisitionSelectedEvent>((event, emit) {
      emit(SelectedAcquisitionState(event.selected));
    });
    on<OwnerSelectedEvent>((event, emit) {
      emit(SelectedOwnerItemState(event.selected));
    });
    on<SubCollectionSelectedEvent>((event, emit) {
      emit(SelectedSubCollectionItemState(event.selected));
    });
    on<CategorySelectedEvent>((event, emit) {
      emit(SelectedCategoryItemState(event.selected));
    });
    on<ConditionSelectedEvent>((event, emit) {
      emit(SelectedConditionItemState(event.selected));
    });
    on<LocationSelectedEvent>((event, emit) {
      emit(SelectedLocationItemState(event.selectedLocation));
    });
  }
  void onAddThumbnail(
      AddThumbnailEvent event, Emitter<CollectionViewState> emit) async {
    try {
      emit(CollectionViewPopupLoading());
      final result = await addThumbnailCollectionViewUsecase(event.params);
      result.fold(
            (failure) => emit(CollectionViewPopupFailure(failure)),
            (user) => emit(ThumbnailAddSuccess()),
      );
    } catch (e) {
      emit(CollectionViewPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }
  void onGetCollectionDetail(
      GetCollectionDetailEvent event, Emitter<CollectionViewState> emit) async {
    try {
      emit(CollectionViewPopupLoading());
      final result = await getCollectionDetailUsecases(editItemData!.id!);
      result.fold(
        (failure) => emit(CollectionViewPopupFailure(
          failure,
        )),
        (user) {
          editItem = user.data;
          emit(GetCollectionDataSuccess(user.data!));
        },
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(CollectionViewPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void onSubmit(
      CreateCollectionEvent event, Emitter<CollectionViewState> emit) async {
    try {
      emit(CollectionViewPopupLoading());
      final result = await collectionViewUseCase(event.param);
      result.fold(
        (failure) => emit(CollectionViewPopupFailure(
          failure,
        )),
        (user) => emit(CollectionViewPopupSuccess()),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(CollectionViewPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void onCreateChild(CreateChildCollectionEvent event,
      Emitter<CollectionViewState> emit) async {
    try {
      emit(CollectionViewPopupLoading());
      final result = await collectionChildViewUseCase(event.param);
      result.fold(
        (failure) => emit(CollectionViewPopupFailure(
          failure,
        )),
        (user) => emit(CollectionChildViewPopupSuccess(user.data)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(CollectionViewPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  onUpdatePhoto(
      UpdateFilesEvent event, Emitter<CollectionViewState> emit) async {
    try {
      emit(CollectionViewPopupLoading());
      final result = await addPhotoCollectionViewUsecase(
          AddPhotoCollectionParams(
              colleactionId: editItem!.id!, files: event.newFiles));
      result.fold(
        (failure) => emit(CollectionViewPopupFailure(
          failure,
        )),
        (user) => emit(CollectionAddPhotoDataSuccess(addPhotoResponse: user)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(CollectionViewPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  onDeletePhoto(
      DeleteFilesEvent event, Emitter<CollectionViewState> emit) async {
    try {
      // emit(CollectionViewPopupLoading());
      // final result = await deletePhotoCollectionViewUsecase(
      //     DeletePhotoCollectionParams(
      //         colleactionId: editItem!.id!, file: event.deleteFile));
      // result.fold(
      //   (fail
      //
      //   ure) => emit(CollectionViewPopupFailure(
      //     failure,
      //   )),
      //   (user) =>
      emit(CollectionDeletePhotoDataSuccess(event.deleteFile));
      // );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(CollectionViewPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  onUpdateCollectionData(UpdateCollectionDataEvent event,
      Emitter<CollectionViewState> emit) async {
    try {
      emit(CollectionViewPopupLoading());
      final result = await updateCollectionViewUsecase(event.params);
      result.fold(
        (failure) => emit(CollectionViewPopupFailure(
          failure,
        )),
        (user) => emit(CollectionUpdateDataSuccess(user.data)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(CollectionViewPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  onUpdateCollectionChildData(UpdateCollectionChildDataEvent event,
      Emitter<CollectionViewState> emit) async {
    try {
      emit(CollectionViewPopupLoading());
      final result = await updateCollectionChildViewUsecase(event.params);
      result.fold(
        (failure) => emit(CollectionViewPopupFailure(
          failure,
        )),
        (user) => emit(CollectionChildUpdateDataSuccess(user.data)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(CollectionViewPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  onDeleteSetOfItemsPhoto(
      DeleteSetOfItemsFilesEvent event, Emitter<CollectionViewState> emit) async {
    try {
      emit(CollectionViewPopupLoading());
      final result = await deleteSetOfItemsPhotoUsecase(
          DeleteSetOfItemsPhotoParams(
              collectionId: event.collectionId, file: event.deleteFile));
      result.fold(
        (failure) => emit(CollectionViewPopupFailure(
          failure,
        )),
        (user) => emit(CollectionDeleteSetOfItemsPhotoDataSuccess(event.deleteFile)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(CollectionViewPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }
}
