import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_3D/domain/usecases/delete_photo_usercases.dart';
import 'package:tmo_institution/features/collection/collection_3D/domain/usecases/update_photo_usecases.dart';
import 'package:tmo_institution/features/collection/collection_3D/domain/usecases/upload_three_d_usecases.dart';
import 'package:tmo_institution/features/collection/collection_3D/presentation/bloc/collection_three_dimension_event.dart';
import 'package:tmo_institution/features/collection/collection_3D/presentation/bloc/collection_three_dimension_state.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/OrganizationCollectionImages.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/delete_photo_usercases.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/update_photo_usecases.dart';

import '../../../collection_item/data/models/CollectionDataItems.dart';

class CollectionThreeDimensionBloc
    extends Bloc<CollectionThreeDimensionEvent, CollectionThreeDimensionState> {
  bool isGrid = true;
  List<File> selectedFiles = [];
  // List<String> selectedThreeDimensionFiles = [];
  CollectionDataItems? editItem;
  final AddPhotoCollectionThreeDimensionUsecase
      addPhotoCollectionThreeDimensionUsecase;
  final UploadThreeDUsecases uploadThreeDUsecases;
  final DeletePhotoCollectionThreeDimensionUsecase
      deletePhotoCollectionThreeDimensionUsecase;
  List<OrganizationCollectionImages> organizationCollectionImages = [];
  List<OrganizationCollectionImages> threeDimensionCollection = [];
  List<OrganizationCollectionImages> delelteOrganizationCollectionImages = [];

  CollectionThreeDimensionBloc(
      {required this.addPhotoCollectionThreeDimensionUsecase,
        required this.uploadThreeDUsecases,
      required this.deletePhotoCollectionThreeDimensionUsecase})
      : super(CollectionThreeDimensionInitial()) {
    on<UpdateFilesEvent>(onUpdatePhoto);
    on<DeleteFilesEvent>(onDeletePhoto);
    on<AddFileEvent>((event, emit) {
      selectedFiles.add(event.newFile);
      emit(CollectionThreeDimensionUpdated(
          isGrid: isGrid,
          selectedFiles: List.from(selectedFiles),
          organizationCollectionImages: organizationCollectionImages));
    });

    on<RemoveFileEvent>((event, emit) {
      print("call at remove file");

      // Check if the file exists in organizationCollectionImages by comparing the path (or any other identifier)
      threeDimensionCollection.removeWhere((image) {
        if (image.imageLink == event.removeFile.imageLink) {
          delelteOrganizationCollectionImages.add(image);
        }
        return image.imageLink ==
            event.removeFile
                .imageLink; // Assuming imageLink is the file path for online images
      });
      print("After remove lenth ${selectedFiles.length}");

      emit(CollectionThreeDimensionUpdated(
          isGrid: isGrid,
          selectedFiles: List.from(selectedFiles),
          organizationCollectionImages: organizationCollectionImages));
    });
    on<ToggleViewEvent>((event, emit) {
      emit(CollectionThreeDimensionUpdated(
          isGrid: isGrid,
          selectedFiles: List.from(selectedFiles),
          organizationCollectionImages: organizationCollectionImages));
    });

    on<Upload3dFilesEvent>((event,emit)async{
      try {
        emit(CollectionThreeDimensionLoading());
        final result = await uploadThreeDUsecases(
            UploadThreeDimensionParams(file: event.newFile));
        result.fold(
              (failure) => emit(CollectionThreeDimensionFailure(
            failure,
          )),
              (user) => emit(
                  UploadThreeDimensionSuccess(response: user)),
        );
      } catch (e) {
        print("error  ${e.toString()}");
        emit(CollectionThreeDimensionFailure(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });


  }

  onUpdatePhoto(UpdateFilesEvent event,
      Emitter<CollectionThreeDimensionState> emit) async {
    try {
      emit(CollectionThreeDimensionLoading());
      final result = await addPhotoCollectionThreeDimensionUsecase(
          AddPhotoCollectionParams(
              colleactionId: editItem!.id!, files: event.newFiles));
      result.fold(
        (failure) => emit(CollectionThreeDimensionFailure(
          failure,
        )),
        (user) => emit(
            CollectionAddPhotoThreeDimensionSuccess(addPhotoResponse: user)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(CollectionThreeDimensionFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  onDeletePhoto(DeleteFilesEvent event,
      Emitter<CollectionThreeDimensionState> emit) async {
    try {
      emit(CollectionThreeDimensionLoading());
      final result = await deletePhotoCollectionThreeDimensionUsecase(
          DeletePhotoCollectionParams(
              colleactionId: editItem!.id!, file: event.deleteFile));
      result.fold(
        (failure) => emit(CollectionThreeDimensionFailure(
          failure,
        )),
        (user) => emit(CollectionThreeDimensionSuccess()),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(CollectionThreeDimensionFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }
}
