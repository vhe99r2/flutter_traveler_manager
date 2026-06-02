import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_attachment/data/models/add_attachment_response.dart';
import 'package:tmo_institution/features/collection/collection_attachment/domain/usecases/delete_attachment_usercases.dart';
import 'package:tmo_institution/features/collection/collection_attachment/domain/usecases/update_attachment_usecases.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/CollectionDataItems.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/newData/OrganizationCollectionDocuments.dart';
import 'package:tmo_institution/features/collection/collection_view/data/models/addPhoto_response.dart';
part 'collection_attachment_event.dart';
part 'collection_attachment_state.dart';

class CollectionAttachmentBloc
    extends Bloc<CollectionAttachmentEvent, CollectionAttachmentState> {
  bool isGrid = true;
  List<File> selectedFiles = [];
  final AddAttachmentCollectionUsecase addAttachmentCollectionUsecase;
  final DeleteAttachmentCollectionUsecase deleteAttachmentCollectionUsecase;
  List<OrganizationCollectionDocuments> organizationCollectionDocuments = [];
  List<OrganizationCollectionDocuments> deleteOrganizationCollectionDocuments =
      [];
  CollectionDataItems? editItem;

  CollectionAttachmentBloc(this.addAttachmentCollectionUsecase,
      this.deleteAttachmentCollectionUsecase)
      : super(CollectionAttachmentInitial()) {
    on<UpdateFilesEvent>(onUpdateAttachment);
    on<DeleteFilesEvent>(onDeleteAttachment);
    on<AddFileEvent>((event, emit) {
      selectedFiles.add(event.newFile);
      emit(CollectionAttachmentUpdated(
          isGrid: isGrid, selectedFiles: List.from(selectedFiles)));
    });

    on<RemoveFileEvent>((event, emit) {
      // Check if the file exists in selectedFiles
      if (selectedFiles.contains(event.newFile)) {
        selectedFiles.remove(event.newFile);
      }

      // Check if the file exists in organizationCollectionImages by comparing the path (or any other identifier)
      organizationCollectionDocuments.removeWhere((image) {
        if (image.documentLink == event.newFile.path) {
          deleteOrganizationCollectionDocuments.add(image);
        }
        return image.documentLink ==
            event.newFile
                .path; // Assuming imageLink is the file path for online images
      });
      print("After remove lenth ${selectedFiles.length}");

      emit(CollectionAttachmentUpdated(
          isGrid: isGrid, selectedFiles: List.from(selectedFiles)));
    });
    on<ToggleViewEvent>((event, emit) {
      emit(CollectionAttachmentUpdated(
          isGrid: isGrid, selectedFiles: List.from(selectedFiles)));
    });
  }
  onUpdateAttachment(
      UpdateFilesEvent event, Emitter<CollectionAttachmentState> emit) async {
    try {
      emit(CollectionAttachmentLoading());
      final result = await addAttachmentCollectionUsecase(
          AddAttachmentCollectionParams(
              colleactionId: editItem!.id!, files: event.newFiles));
      result.fold(
        (failure) => emit(CollectionAttachmentFailure(
          failure,
        )),
        (user) =>
            emit(CollectionAddAttachmentSuccess(addAttachmentResponse: user)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(CollectionAttachmentFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  onDeleteAttachment(
      DeleteFilesEvent event, Emitter<CollectionAttachmentState> emit) async {
    try {
      emit(CollectionAttachmentLoading());
      final result = await deleteAttachmentCollectionUsecase(
          DeleteAttachmentCollectionParams(
              colleactionId: editItem!.id!, file: event.deleteFile));
      result.fold(
        (failure) => emit(CollectionAttachmentFailure(
          failure,
        )),
        (user) => emit(CollectionAttachmenSuccess()),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(CollectionMediaFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }
}
