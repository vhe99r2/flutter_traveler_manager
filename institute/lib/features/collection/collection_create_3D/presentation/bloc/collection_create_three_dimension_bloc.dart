import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_create_3D/domain/usecases/delete_photo_usercases.dart';
import 'package:tmo_institution/features/collection/collection_create_3D/domain/usecases/get_task_photo_status_usecases.dart';
import 'package:tmo_institution/features/collection/collection_create_3D/domain/usecases/update_photo_usecases.dart';
import 'package:tmo_institution/features/collection/collection_create_3D/presentation/bloc/collection_create_three_dimension_event.dart';
import 'package:tmo_institution/features/collection/collection_create_3D/presentation/bloc/collection_create_three_dimension_state.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/OrganizationCollectionImages.dart';

import '../../../collection_item/data/models/CollectionDataItems.dart';

class CollectionCreateThreeDimensionBloc extends Bloc<
    CollectionCreateThreeDimensionEvent, CollectionCreateThreeDimensionState> {
  bool isGrid = true;
  List<File> selectedFiles = [];
  CollectionDataItems? editItem;
  final AddPhotoCollectionCreateThreeDimensionUsecase
      addPhotoCollectionCreateThreeDimensionUsecase;
  final DeletePhotoCollectionCreateThreeDimensionUsecase
      deletePhotoCollectionCreateThreeDimensionUsecase;
  final GetTaskPhotoStatusUsecases getTaskPhotoStatusUsecases;
  List<OrganizationCollectionImages> organizationCollectionImages = [];
  List<OrganizationCollectionImages> delelteOrganizationCollectionImages = [];

  CollectionCreateThreeDimensionBloc(
      {required this.addPhotoCollectionCreateThreeDimensionUsecase,
      required this.deletePhotoCollectionCreateThreeDimensionUsecase,
      required this.getTaskPhotoStatusUsecases})
      : super(CollectionCreateThreeDimensionInitial()) {
    on<UpdateFilesForThreeDEvent>(onUpdatePhoto);
    on<DeleteFilesEvent>(onDeletePhoto);
    on<AddFileEvent>((event, emit) {
      selectedFiles.add(event.newFile);
      emit(CollectionCreateThreeDimensionUpdated(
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

      emit(CollectionCreateThreeDimensionUpdated(
          isGrid: isGrid,
          selectedFiles: List.from(selectedFiles),
          organizationCollectionImages: organizationCollectionImages));
    });
    on<ToggleViewEvent>((event, emit) {
      emit(CollectionCreateThreeDimensionUpdated(
          isGrid: isGrid,
          selectedFiles: List.from(selectedFiles),
          organizationCollectionImages: organizationCollectionImages));
    });
    on<UpdateFilesTaskEvent>(onGetTaskStatus);
  }

  onUpdatePhoto(UpdateFilesForThreeDEvent event,
      Emitter<CollectionCreateThreeDimensionState> emit) async {
    try {
      emit(CollectionCreateThreeDimensionLoading());
      final result =
          await addPhotoCollectionCreateThreeDimensionUsecase(event.params);
      result.fold(
        (failure) => emit(CollectionCreateThreeDimensionFailure(
          failure,
        )),
        (user) => emit(CollectionAddPhotoCreateThreeDimensionSuccess(
            addPhotoResponse: user)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(CollectionCreateThreeDimensionFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  onDeletePhoto(DeleteFilesEvent event,
      Emitter<CollectionCreateThreeDimensionState> emit) async {
    try {
      emit(CollectionCreateThreeDimensionLoading());
      // final result = await deletePhotoCollectionCreateThreeDimensionUsecase(
      //     DeletePhotoCollectionParams(
      //         colleactionId: editItem!.id!, file: event.deleteFile));
      // result.fold(
      //   (failure) => emit(CollectionCreateThreeDimensionFailure(
      //     failure,
      //   )),
      //   (user) => emit(CollectionCreateThreeDimensionSuccess()),
      // );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(CollectionCreateThreeDimensionFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  onGetTaskStatus(UpdateFilesTaskEvent event,
      Emitter<CollectionCreateThreeDimensionState> emit) async {
    try {
      emit(CollectionCreateThreeDimensionLoading());
      final result = await getTaskPhotoStatusUsecases(event.taskId);
      result.fold(
        (failure) => emit(CollectionCreateThreeDimensionFailure(
          failure,
        )),
        (user) => emit(TaskStatusSuccessResponse(response: user)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(CollectionCreateThreeDimensionFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }
}
