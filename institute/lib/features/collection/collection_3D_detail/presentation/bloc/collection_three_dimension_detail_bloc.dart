import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_3D_detail/domain/usecases/delete_photo_usercases.dart';
import 'package:tmo_institution/features/collection/collection_3D_detail/presentation/bloc/collection_three_dimension_detail_event.dart';
import 'package:tmo_institution/features/collection/collection_3D_detail/presentation/bloc/collection_three_dimension_detail_state.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/OrganizationCollectionImages.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/delete_photo_usercases.dart';

import '../../../collection_item/data/models/CollectionDataItems.dart';

class CollectionThreeDimensionDetailBloc extends Bloc<
    CollectionThreeDimensionDetailEvent, CollectionThreeDimensionDetailState> {
  bool isGrid = true;
  List<File> selectedFiles = [];
  // List<String> selectedThreeDimensionFiles = [];
  CollectionDataItems? editItem;
  final DeletePhotoCollectionThreeDimensionDetailUsecase
      deletePhotoCollectionThreeDimensionDetailUsecase;
  List<OrganizationCollectionImages> organizationCollectionImages = [];
  List<OrganizationCollectionImages> threeDimensionCollection = [];
  List<OrganizationCollectionImages> delelteOrganizationCollectionImages = [];

  CollectionThreeDimensionDetailBloc(
      {required this.deletePhotoCollectionThreeDimensionDetailUsecase})
      : super(CollectionThreeDimensionDetailInitial()) {
    on<DeleteFilesEvent>(onDeletePhoto);

    on<RemoveFileEvent>((event, emit) {
      print("call at remove file");

      // Check if the file exists in selectedFiles
      if (selectedFiles.contains(event.newFile)) {
        selectedFiles.remove(event.newFile);
      }

      // Check if the file exists in organizationCollectionImages by comparing the path (or any other identifier)
      organizationCollectionImages.removeWhere((image) {
        if (image.imageLink == event.newFile.path) {
          delelteOrganizationCollectionImages.add(image);
        }
        return image.imageLink ==
            event.newFile
                .path; // Assuming imageLink is the file path for online images
      });
      print("After remove lenth ${selectedFiles.length}");

      emit(CollectionThreeDimensionDetailUpdated(
          isGrid: isGrid,
          selectedFiles: List.from(selectedFiles),
          organizationCollectionImages: organizationCollectionImages));
    });
    on<ToggleViewEvent>((event, emit) {
      emit(CollectionThreeDimensionDetailUpdated(
          isGrid: isGrid,
          selectedFiles: List.from(selectedFiles),
          organizationCollectionImages: organizationCollectionImages));
    });
  }

  onDeletePhoto(DeleteFilesEvent event,
      Emitter<CollectionThreeDimensionDetailState> emit) async {
    try {
      emit(CollectionThreeDimensionDetailLoading());
      final result = await deletePhotoCollectionThreeDimensionDetailUsecase(
          DeletePhotoCollectionParams(
              colleactionId: editItem!.id!, file: event.deleteFile));
      result.fold(
        (failure) => emit(CollectionThreeDimensionDetailFailure(
          failure,
        )),
        (user) => emit(CollectionThreeDimensionDetailSuccess()),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(CollectionThreeDimensionDetailFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }
}
