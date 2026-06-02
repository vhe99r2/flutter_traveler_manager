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
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/get_collection_detail_usecases.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/update_photo_usecases.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/usecases.dart';
import 'package:tmo_institution/features/collection/collection_location/data/models/CollectionLocationItems.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/SubCollectionListDataItems.dart';
import '../../domain/usecases/update_usecases.dart';
import '../../domain/usecases/upload_thumbnail_usecase.dart';
import 'individual_collection_view_event.dart';
import 'individual_collection_view_state.dart';

class IndividualCollectionViewBloc
    extends Bloc<IndividualCollectionViewEvent, IndividualCollectionViewState> {
  final CollectionViewUsecase collectionViewUseCase;
  final AddPhotoCollectionViewUsecase addPhotoCollectionViewUsecase;
  final DeletePhotoCollectionViewUsecase deletePhotoCollectionViewUsecase;
  final UpdateCollectionViewUsecase updateCollectionViewUsecase;
  final GetCollectionDetailUsecases getCollectionDetailUsecases;
  final CollectionChildViewUsecase collectionChildViewUseCase;
  final UpdateCollectionChildViewUsecase updateCollectionChildViewUsecase;
  final AddThumbnailCollectionViewUsecase addThumbnailCollectionViewUsecase;

  CollectionItemData? editItemData;
  CollectionDataItems? editItem;
  ParentSetListDataItem? parentSetListDataItem;
  CollectionItemTypeListDataItem? itemTypeSelectedItem;
  CollectionAcquisitionDataItems? acquisitionSelectedItem;
  SourceDataItems? sourceSelectedItem = null;
  SourceDataItems? ownerSelectedItem = null;
  SubCollectionListDataItems? selectSubCollectionItem = null;
  CreateCategoryData? selectedCategoryData = null;
ConditionListDataItem? selectedConditionData = null;
  CollectionLocationItems? locationSelectedItem = null;
  String? threeDUrlList ;
  List<OrganizationCollectionImages> delelteOrganizationCollectionImages = [];
  List<OrganizationCollectionDocuments> deleteOrganizationCollectionDocuments = [];
  String nameController = "";
  int itemCount = 1;
  String collectionName = "";
  int organizationCollectionId = 0;
  List<CollectionDataItems?> collectionDataItems = [];
  int originalItemCount = 0;
  File? currentThumbnail;

  IndividualCollectionViewBloc(
      {required this.collectionViewUseCase,
      required this.addPhotoCollectionViewUsecase,
      required this.deletePhotoCollectionViewUsecase,
      required this.updateCollectionViewUsecase,
      required this.getCollectionDetailUsecases,
      required this.collectionChildViewUseCase,
      required this.updateCollectionChildViewUsecase,
      required this.addThumbnailCollectionViewUsecase
      })
      : super(IndividualCollectionViewPopupInitial()) {
    on<IndividualCreateCollectionEvent>(onSubmit);
    on<IndividualCreateChildCollectionEvent>(onCreateChild);
    on<IndividualUpdateFilesEvent>(onUpdatePhoto);
    on<IndividualDeleteFilesEvent>(onDeletePhoto);
    on<IndividualUpdateCollectionDataEvent>(onUpdateCollectionData);
    on<IndividualUpdateCollectionChildDataEvent>(onUpdateCollectionChildData);
    on<IndividualAddThumbnailEvent>(onAddThumbnail);
    
    on<IndividualAddFilesEvent>((event, emit) {
      emit(IndividualSelectedFilesItemState(event.newFiles));
    });

    on<IndividualAddThreeDUrlEvent>((event, emit) {
      emit(IndividualSelectedThreeDUrlItemState(event.threeDUrls));
    });
    
    on<IndividualGetCollectionDetailEvent>(onGetCollectionDetail);

    on<IndividualAddAttachmentFilesEvent>((event, emit) {
      emit(IndividualSelectedAttachmentsFilesItemState(event.newFiles));
    });
    
    on<IndividualItemTypeSelectedEvent>((event, emit) {
      emit(IndividualSelectedItemTypeItemState(event.selected));
    });
    
    on<IndividualDimensionsSelectedEvent>((event, emit) {
      emit(IndividualSelectedDimensionsState(event.selected));
    });
    
    on<IndividualWeightDimensionsSelectedEvent>((event, emit) {
      emit(IndividualWeightSelectedDimensionsState(event.selected));
    });
    
    on<IndividualSourceSelectedEvent>((event, emit) {
      emit(IndividualSelectedSourceItemState(event.selected));
    });

    on<IndividualAcquisitionSelectedEvent>((event, emit) {
      emit(IndividualSelectedAcquisitionState(event.selected));
    });
    
    on<IndividualOwnerSelectedEvent>((event, emit) {
      emit(IndividualSelectedOwnerItemState(event.selected));
    });
    
    on<IndividualSubCollectionSelectedEvent>((event, emit) {
      emit(IndividualSelectedSubCollectionItemState(event.selected));
    });
    
    on<IndividualCategorySelectedEvent>((event, emit) {
      emit(IndividualSelectedCategoryItemState(event.selected));
    });
    
    on<IndividualConditionSelectedEvent>((event, emit) {
      emit(IndividualSelectedConditionItemState(event.selected));
    });
    
    on<IndividualLocationSelectedEvent>((event, emit) {
      emit(IndividualSelectedLocationItemState(event.selectedLocation));
    });
  }

  void onAddThumbnail(
      IndividualAddThumbnailEvent event, Emitter<IndividualCollectionViewState> emit) async {
    try {
      emit(IndividualCollectionViewPopupLoading());
      final result = await addThumbnailCollectionViewUsecase(event.params);
      result.fold(
            (failure) => emit(IndividualCollectionViewPopupFailure(failure)),
            (user) => emit(IndividualThumbnailAddSuccess()),
      );
    } catch (e) {
      emit(IndividualCollectionViewPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void onGetCollectionDetail(
      IndividualGetCollectionDetailEvent event, Emitter<IndividualCollectionViewState> emit) async {
    try {
      emit(IndividualCollectionViewPopupLoading());
      final result = await getCollectionDetailUsecases(editItemData!.id!);
      result.fold(
        (failure) => emit(IndividualCollectionViewPopupFailure(
          failure,
        )),
        (user) {
          editItem = user.data;
          emit(IndividualGetCollectionDataSuccess(user.data!));
        },
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(IndividualCollectionViewPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void onSubmit(
      IndividualCreateCollectionEvent event, Emitter<IndividualCollectionViewState> emit) async {
    try {
      emit(IndividualCollectionViewPopupLoading());
      final result = await collectionViewUseCase(event.param);
      result.fold(
        (failure) => emit(IndividualCollectionViewPopupFailure(
          failure,
        )),
        (user) => emit(IndividualCollectionViewPopupSuccess()),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(IndividualCollectionViewPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void onCreateChild(IndividualCreateChildCollectionEvent event,
      Emitter<IndividualCollectionViewState> emit) async {
    try {
      emit(IndividualCollectionViewPopupLoading());
      final result = await collectionChildViewUseCase(event.param);
      result.fold(
        (failure) => emit(IndividualCollectionViewPopupFailure(
          failure,
        )),
        (user) => emit(IndividualCollectionChildViewPopupSuccess(user.data)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(IndividualCollectionViewPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  onUpdatePhoto(
      IndividualUpdateFilesEvent event, Emitter<IndividualCollectionViewState> emit) async {
    try {
      emit(IndividualCollectionViewPopupLoading());
      final result = await addPhotoCollectionViewUsecase(
          AddPhotoCollectionParams(
              colleactionId: editItem!.id!, files: event.newFiles));
      result.fold(
        (failure) => emit(IndividualCollectionViewPopupFailure(
          failure,
        )),
        (user) => emit(IndividualCollectionAddPhotoDataSuccess(addPhotoResponse: user)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(IndividualCollectionViewPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  onDeletePhoto(
      IndividualDeleteFilesEvent event, Emitter<IndividualCollectionViewState> emit) async {
    try {
     // emit(IndividualCollectionDeletePhotoDataSuccess(event.deleteFile));
      emit(IndividualCollectionViewPopupLoading());
      final result = await deletePhotoCollectionViewUsecase(DeletePhotoCollectionParams(colleactionId: editItem!.id!, file: event.deleteFile));
      result.fold(
            (failure) => emit(IndividualCollectionViewPopupFailure(
          failure,
        )),
            (user) => emit(IndividualCollectionDeletePhotoDataSuccess(event.deleteFile)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(IndividualCollectionViewPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  onUpdateCollectionData(IndividualUpdateCollectionDataEvent event,
      Emitter<IndividualCollectionViewState> emit) async {
    try {
      emit(IndividualCollectionViewPopupLoading());
      final result = await updateCollectionViewUsecase(event.params);
      result.fold(
        (failure) => emit(IndividualCollectionViewPopupFailure(
          failure,
        )),
        (user) => emit(IndividualCollectionUpdateDataSuccess(user.data)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(IndividualCollectionViewPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  onUpdateCollectionChildData(IndividualUpdateCollectionChildDataEvent event,
      Emitter<IndividualCollectionViewState> emit) async {
    try {
      emit(IndividualCollectionViewPopupLoading());
      final result = await updateCollectionChildViewUsecase(event.params);
      result.fold(
        (failure) => emit(IndividualCollectionViewPopupFailure(
          failure,
        )),
        (user) => emit(IndividualCollectionChildUpdateDataSuccess(user.data)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(IndividualCollectionViewPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }
}
