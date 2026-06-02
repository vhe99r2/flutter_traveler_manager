import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/CollectionDataItems.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/OrganizationCollectionImages.dart';
import 'package:tmo_institution/features/collection/collection_media/domain/usecases/delete_photo_usercases.dart';
import 'package:tmo_institution/features/collection/collection_media/domain/usecases/update_photo_usecases.dart';
import 'package:tmo_institution/features/collection/collection_view/data/models/addPhoto_response.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/update_photo_usecases.dart';
part 'collection_media_event.dart';
part 'collection_media_state.dart';

class CollectionMediaBloc
    extends Bloc<CollectionMediaEvent, CollectionMediaState> {
  bool isGrid = true;
  List<File> selectedFiles = [];
  CollectionDataItems? editItem;
  final AddPhotoCollectionMediaUsecase addPhotoCollectionMediaUsecase;
  final DeletePhotoCollectionMediaUsecase deletePhotoCollectionMediaUsecase;
  List<OrganizationCollectionImages> organizationCollectionImages = [];
  List<OrganizationCollectionImages> delelteOrganizationCollectionImages = [];
  int itemCount = 1;

  CollectionMediaBloc(
      {required this.addPhotoCollectionMediaUsecase,
      required this.deletePhotoCollectionMediaUsecase})
      : super(CollectionMediaInitial()) {
    on<UpdateFilesEvent>(onUpdatePhoto);
    on<DeleteFilesEvent>(onDeletePhoto);
    on<AddFileEvent>((event, emit) {
      selectedNewImageAdd(event.newFile);
      emit(CollectionMediaUpdated(
          isGrid: isGrid,
          selectedFiles: List.from(selectedFiles),
          organizationCollectionImages: organizationCollectionImages));
    });

    on<RemoveFileEvent>((event, emit) {
      print("call at remove file");

      // Check if the file exists in selectedFiles
      if (selectedFiles.contains(event.newFile)) {
        // selectedFiles.remove(event.newFile);
        int selectedIndex = selectedFiles.indexWhere(
            (obj) => obj.path.contains(event.newFile.path) ?? false);
        selectedFiles[selectedIndex] = File("");
      }

      // Check if the file exists in organizationCollectionImages by comparing the path (or any other identifier)
      // organizationCollectionImages.removeWhere((image) {
      //   if (image.imageLink == event.newFile.path) {
      //     delelteOrganizationCollectionImages.add(image);
      //   }
      //   return image.imageLink ==
      //       event.newFile
      //           .path; // Assuming imageLink is the file path for online images
      // });
      int organizationIndex = organizationCollectionImages.indexWhere(
          (obj) => obj.imageLink?.contains(event.newFile.path) ?? false);
      // organizationCollectionImages.removeAt(organizationIndex);
      organizationCollectionImages[organizationIndex].setImageLink = "";
      print("After remove lenth ${selectedFiles.length}");

      emit(CollectionMediaUpdated(
          isGrid: isGrid,
          selectedFiles: List.from(selectedFiles),
          organizationCollectionImages: organizationCollectionImages));
    });
    on<ToggleViewEvent>((event, emit) {
      emit(CollectionMediaUpdated(
          isGrid: isGrid,
          selectedFiles: List.from(selectedFiles),
          organizationCollectionImages: organizationCollectionImages));
    });
  }

  onUpdatePhoto(
      UpdateFilesEvent event, Emitter<CollectionMediaState> emit) async {
    try {
      emit(CollectionMediaLoading());
      final result = await addPhotoCollectionMediaUsecase(
          AddPhotoCollectionParams(
              colleactionId: editItem!.id!, files: event.newFiles));
      result.fold(
        (failure) => emit(CollectionMediaFailure(
          failure,
        )),
        (user) => emit(CollectionAddPhotoMediaSuccess(addPhotoResponse: user)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(CollectionMediaFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  onDeletePhoto(
      DeleteFilesEvent event, Emitter<CollectionMediaState> emit) async {
    try {
      // emit(CollectionMediaLoading());
      // final result = await deletePhotoCollectionMediaUsecase(
      //     DeletePhotoCollectionParams(
      //         colleactionId: editItem!.id!, file: event.deleteFile));
      // result.fold(
      //   (failure) => emit(CollectionMediaFailure(
      //     failure,
      //   )),
      (user) => emit(CollectionMediaDeleteSuccess(event.deleteFile));
      // );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(CollectionMediaFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  selectedNewImageAdd(File newImage) {
    for (var i = 0; i < organizationCollectionImages.length; i++) {
      if (organizationCollectionImages[i].imageLink?.isEmpty ?? false) {
        organizationCollectionImages[i].setImageLink = newImage.path;
        return;
      }
    }
    for (var i = 0; i < selectedFiles.length; i++) {
      if (selectedFiles[i].path.isEmpty) {
        selectedFiles[i] = newImage;
        return;
      }
    }
    selectedFiles.add(newImage);
  }
}
