import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/CollectionDataItems.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/OrganizationCollectionImages.dart';
import 'package:tmo_institution/features/collection/collection_media_detail/domain/usecases/delete_photo_usercases.dart';
import 'package:tmo_institution/features/collection/collection_media_detail/domain/usecases/update_photo_usecases.dart';
import 'package:tmo_institution/features/collection/collection_media_detail/presentation/bloc/collection_media_detail_event.dart';
import 'package:tmo_institution/features/collection/collection_media_detail/presentation/bloc/collection_media_detail_state.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/update_photo_usecases.dart';

class CollectionMediaDetailBloc
    extends Bloc<CollectionMediaDetailEvent, CollectionMediaDetailState> {
  bool isGrid = true;
  List<File> selectedFiles = [];
  CollectionDataItems? editItem;
  final AddPhotoCollectionMediaDetailUsecase
      addPhotoCollectionMediaDetailUsecase;
  final DeletePhotoCollectionMediaDetailUsecase
      deletePhotoCollectionMediaDetailUsecase;
  List<OrganizationCollectionImages> organizationCollectionImages = [];
  List<OrganizationCollectionImages> delelteOrganizationCollectionImages = [];

  CollectionMediaDetailBloc(
      {required this.addPhotoCollectionMediaDetailUsecase,
      required this.deletePhotoCollectionMediaDetailUsecase})
      : super(CollectionMediaDetailInitial()) {
    on<UpdateFilesEvent>(onUpdatePhoto);
    on<DeleteFilesEvent>(onDeletePhoto);
    on<AddFileEvent>((event, emit) {
      selectedFiles.add(event.newFile);
      emit(CollectionMediaDetailUpdated(
          isGrid: isGrid,
          selectedFiles: List.from(selectedFiles),
          organizationCollectionImages: organizationCollectionImages));
    });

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

      emit(CollectionMediaDetailUpdated(
          isGrid: isGrid,
          selectedFiles: List.from(selectedFiles),
          organizationCollectionImages: organizationCollectionImages));
    });
    on<ToggleViewEvent>((event, emit) {
      emit(CollectionMediaDetailUpdated(
          isGrid: isGrid,
          selectedFiles: List.from(selectedFiles),
          organizationCollectionImages: organizationCollectionImages));
    });
  }

  onUpdatePhoto(
      UpdateFilesEvent event, Emitter<CollectionMediaDetailState> emit) async {
    try {
      emit(CollectionMediaDetailLoading());
      final result = await addPhotoCollectionMediaDetailUsecase(
          AddPhotoCollectionParams(
              colleactionId: editItem!.id!, files: event.newFiles));
      result.fold(
        (failure) => emit(CollectionMediaDetailFailure(
          failure,
        )),
        (user) =>
            emit(CollectionAddPhotoMediaDetailSuccess(addPhotoResponse: user)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(CollectionMediaDetailFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  onDeletePhoto(
      DeleteFilesEvent event, Emitter<CollectionMediaDetailState> emit) async {
    try {
      // emit(CollectionMediaDetailLoading());
      // final result = await deletePhotoCollectionMediaDetailUsecase(
      //     DeletePhotoCollectionParams(
      //         colleactionId: editItem!.id!, file: event.deleteFile));
      // result.fold(
      //   (failure) => emit(CollectionMediaDetailFailure(
      //     failure,
      //   )),
      emit(CollectionMediaDetailDeleteSuccess(event.deleteFile));
      // );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(CollectionMediaDetailFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }
}
