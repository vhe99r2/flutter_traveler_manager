import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:easy_localization/easy_localization.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:get_thumbnail_video/video_thumbnail.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:native_image_cropper/native_image_cropper.dart';
import 'package:path_provider/path_provider.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';
import 'package:tmo_institution/features/collection/collection_item/presentation/pages/collection_item_screen.dart';
import 'package:tmo_institution/features/collection/collection_item_number/presentation/pages/collection_item_number_list_screen.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/data/models/CollectionMoveThisItemDataItems.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/presentation/pages/collection_move_this_item_screen.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/presentation/pages/collection_movement_history_screen.dart';
import 'package:tmo_institution/features/collection/collection_view/presentation/widgets/trimmer_view_screen.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/data/models/SourceDataItems.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/presentation/pages/source_main_screen.dart';
import 'package:tmo_institution/features/collection/collection_3D/presentation/pages/collection_three_dimension.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/data/models/CollectionAcquisitionDataItems.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/presentation/pages/collection_acquisition_screen.dart';
import 'package:tmo_institution/features/collection/collection_attachment/presentation/pages/collection_attachment.dart';
import 'package:tmo_institution/features/collection/collection_barcode/data/models/CreateBarcodeData.dart';
import 'package:tmo_institution/features/collection/collection_barcode/presentation/pages/collection_barcode_list_screen.dart';
import 'package:tmo_institution/features/collection/collection_category/presentation/pages/category_list_screen.dart';
import 'package:tmo_institution/features/collection/collection_condition/data/models/ConditionListDataItem.dart';
import 'package:tmo_institution/features/collection/collection_condition/presentation/pages/condition_list_screen.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/OrganizationCollectionImages.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/newData/OrganizationCollectionDocuments.dart';
import 'package:tmo_institution/features/collection/collection_item_type/data/models/CollectionItemTypeListDataItem.dart';
import 'package:tmo_institution/features/collection/collection_item_type/presentation/pages/collection_item_type_list_screen.dart';
import 'package:tmo_institution/features/collection/collection_media/presentation/pages/collection_media.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/update_usecases.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/usecases.dart';
import 'package:tmo_institution/features/collection/collection_view/presentation/bloc/collection_view_bloc.dart';
import 'package:tmo_institution/features/collection/collection_view/presentation/bloc/collection_view_event.dart';
import 'package:tmo_institution/features/collection/collection_view/presentation/bloc/collection_view_state.dart';
import 'package:tmo_institution/features/collection/collection_view/data/models/MediaItem.dart';
import 'package:tmo_institution/features/collection/collection_location/presentation/pages/location_list_screen.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/presentation/pages/sub_collection_screen.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/models/SourceEntityDataItems.dart';
import 'package:tmo_institution/features/dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import 'package:tmo_institution/features/organization/presentation/pages/organization_screen.dart';
import 'package:tmo_institution/widgets/custom_date_picker.dart';
import 'package:tmo_institution/widgets/custom_dropdown.dart';
import 'package:path/path.dart' as path;
import 'package:video_trimmer/video_trimmer.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/util/date_utils.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../../../collection_3D_detail/presentation/bloc/collection_three_dimension_detail_bloc.dart';
import '../../../collection_category/data/models/createCategory/CreateCategoryData.dart';
import '../../../collection_item/presentation/pages/collection_sub_list_screen.dart';
import '../../../collection_location/data/models/CollectionLocationItems.dart';
import '../../../collection_sub_collection/data/models/SubCollectionListDataItems.dart';
import '../../domain/usecases/upload_thumbnail_usecase.dart';

class CollectionViewScreen extends StatefulWidget {
  static const String name = "CollectionView";

  const CollectionViewScreen({super.key});

  @override
  _CollectionViewScreenState createState() => _CollectionViewScreenState();
}

class _CollectionViewScreenState extends State<CollectionViewScreen> {
  final _formKey = GlobalKey<FormState>();
  bool isVideo = false;
  // List<bool> isVideoList = [];
  // List<File?> videoFiles = [];
  // Media
  TextEditingController mediaController = TextEditingController();
  List<TextEditingController> threeDimensionController = [];
  List<TextEditingController> barcodeController = [];
  List<TextEditingController> attachmentController = [];

  // Registration
  List<TextEditingController> nameController = [];
  TextEditingController itemTypeController = TextEditingController();
  TextEditingController itemNumberController = TextEditingController();
  List<TextEditingController> identifierController = [];
  List<TextEditingController> acquisitionController = [];
  List<TextEditingController> sourceController = [];
  List<TextEditingController> dateController = [];
  List<TextEditingController> ownerController = [];
  List<TextEditingController> registerNoteController = [];
  List<TextEditingController> descriptionController = [];

  // Item Details
  List<TextEditingController> creatorController = [];
  List<TextEditingController> itemTitleController = [];
  List<TextEditingController> dateCreatedController = [];
  List<TextEditingController> placeOfOriginController = [];
  List<TextEditingController> weightController = [];
  List<TextEditingController> materialsController = [];
  List<TextEditingController> itemDetailsNotesController = [];

  // Dimensions
  List<TextEditingController> heightController = [];
  List<TextEditingController> lengthController = [];
  List<TextEditingController> widthController = [];
  List<TextEditingController> dimensionNoteController = [];
  List<TextEditingController> weightDimensionController = [];

// Collection Details
  List<TextEditingController> subCollectionController = [];
  List<TextEditingController> categoryController = [];
  List<TextEditingController> conditionController = [];
  List<TextEditingController> locationController = [];
  List<TextEditingController> collectionDetailsNoteController = [];

  List<String> dimensionUnits = ['CM', 'METERS', 'INCHES', 'FEET', 'PIXELS'];
  List<String> weightDimensionUnits = ['KG', 'LBS', 'OZ'];

  var currentIndex = 0;
  var commonValue = "CM";
  var weightCommonValue = "KG";

  bool isEditMode = false;
  bool isAnyThingUpdate = false;
  bool isAnyThingUpdateForItem = false;

  bool isInitializing = true;
  // List<File> selectedImages = [];
  List<List<MediaItem>> selectedImagesPerItem = [];
  List<File> videoThumbnails = [];
  List<List<File>> selectedAttachments = [];
  File? mainImage;
  List<CreateBarcodeData?> barcodeData = [];
  // List<OrganizationCollectionImages> organizationCollectionImages = [];
  List<List<OrganizationCollectionImages>> organizationCollectionImagesPerItem = [];
  int selectedImageIndex = 0;
  List<OrganizationCollectionImages> organizationCollectionObjects = [];
  List<List<OrganizationCollectionDocuments>> organizationCollectionDocuments =
  [];
  List<DateTime> selectedDate = [DateTime.now()];
  List<DateTime> selectedDateCreated = [DateTime.now()];
  final ImagePicker _picker = ImagePicker();

// Move To
  List<CollectionMoveThisItemDataItems?> moveThisItemsInOut = [];
  List<SourceDataItems?> moveThisItemsSource = [];

  @override
  void initState() {
    super.initState();
    isInitializing = true;
    itemCountSetToVar();

    var editItemData = context.read<CollectionViewBloc>().editItemData;
    if (editItemData != null) {
      context.read<CollectionViewBloc>().add(GetCollectionDetailEvent());
    } else {
      for (int i = 0; i < subCollectionController.length; i++) {
        subCollectionController[i].text = context.read<CollectionViewBloc>().selectSubCollectionItem.first!.subcollection!;
      }
      context.read<CollectionViewBloc>().add(SubCollectionSelectedEvent(
          context.read<CollectionViewBloc>().selectSubCollectionItem.first!));
    }

    itemTypeChange(context.read<CollectionViewBloc>().itemTypeSelectedItem);

    if (itemTypeController.text.toLowerCase() != "set of items".toLowerCase()) {
      nameController[currentIndex].text = context.read<CollectionViewBloc>().nameController;
    }
    context.read<CollectionViewBloc>().collectionName = context.read<CollectionViewBloc>().nameController;
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
        canPop: false,
        onPopInvokedWithResult: (bool didPop, Object? result) async {
          if (didPop) {
            return;
          }
        },
        child: BlocConsumer<CollectionViewBloc, CollectionViewState>(
          builder: (context, state) {
            if (state is CollectionViewPopupLoading) {
              EasyLoading.show(status: 'Loading...'.tr());
            // } else if (state is SelectedFilesItemState) {
            //   selectedImages = state.newFiles;
            //   mediaController.text = selectedImages.isEmpty && organizationCollectionImages.isEmpty ? ""
            //       : "${selectedImages.where((item) => item.path.isNotEmpty).length + (organizationCollectionImages.where((item) => item.imageLink?.isNotEmpty ?? true)).length} images";
            // }
            } else if (state is SelectedFilesItemState) {
              selectedImagesPerItem[currentIndex] = state.newFiles;
              mediaController.text = (selectedImagesPerItem[currentIndex].isEmpty && organizationCollectionImagesPerItem[currentIndex].isEmpty) ? ""
                  : "${selectedImagesPerItem[currentIndex].where((item) => item.displayFile.path.isNotEmpty).length + (organizationCollectionImagesPerItem[currentIndex].where((item) => item.imageLink?.isNotEmpty ?? true)).length} images";
            }
            return Scaffold(
              body: SafeArea(
                child: Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).appBarTheme.backgroundColor,
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                    ),
                    child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          customHeader(),
                          Expanded(
                            child: SingleChildScrollView(
                              child: Container(
                                color: Theme.of(context).appBarTheme.backgroundColor,
                                child: Form(
                                  key: _formKey,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.fromLTRB(20, 14, 0, 14),
                                        child: Text(
                                          context.read<CollectionViewBloc>().collectionName,
                                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 22),
                                        ),
                                      ),
                                      showImages(),
                                      Padding(padding: const EdgeInsets.fromLTRB(20, 19, 0, 14),
                                        child: Text("txt_header_list_item".tr(),
                                          style: Theme.of(context).textTheme.bodyMedium,
                                        ),
                                      ),
                                      AbsorbPointer(
                                        absorbing: true,
                                        child: buildItem('label_item_type'.tr(),
                                            itemTypeController,
                                            isEditable: false, onTap: () async {
                                              var data = await context.pushNamed(
                                                  CollectionItemTypeListScreen.name,
                                                  extra: context.read<CollectionViewBloc>().itemTypeSelectedItem);
                                              print(data);
                                              if (data != null) {
                                                if (!mounted) return;
                                                context.read<CollectionViewBloc>().add(ItemTypeSelectedEvent(CollectionItemTypeListDataItem.fromJson(data)));
                                                itemTypeChange(CollectionItemTypeListDataItem.fromJson(data));
                                              }
                                            }),
                                      ),
                                      buildItem('label_item_number'.tr(),
                                          itemNumberController,
                                          isEditable: false, onTap: () async {
                                            if (itemTypeController.text.toLowerCase() != "set of items".toLowerCase()) {
                                              return;
                                            }
                                            if (isAnyThingUpdateForItem) {
                                              showUnsavedChangesDialog();
                                              return;
                                            }
                                            final currentCount = context.read<CollectionViewBloc>().itemCount;
                                            var data = await context.pushNamed(
                                                CollectionItemNumberListScreen.name,
                                                extra: [
                                                  nameController,
                                                  nameController[currentIndex].text
                                                ]);

                                            if (data != null && data is List && data.length >= 2) {
                                              int? firstData = data[0] as int?;
                                              int? secondData = data[1] as int;

                                              if (secondData != currentCount) {
                                                context.read<CollectionViewBloc>().itemCount = secondData;
                                                itemCountSetToVar();
                                                itemNumberController.text = "${currentIndex + 1} of $secondData";
                                                setState(() {});
                                              }
                                              if (firstData != null && secondData != null) {
                                                if (!mounted) return;
                                                if (context.read<CollectionViewBloc>().collectionDataItems.length > currentIndex &&
                                                    context.read<CollectionViewBloc>().collectionDataItems[currentIndex] == null &&
                                                    context.read<CollectionViewBloc>().collectionDataItems[firstData] == null) {
                                                  showSnackBar(context, 'validation_msg_unsave_change_progess_leaving'.tr());
                                                  return;
                                                }
                                                currentIndex = firstData; // Assign the first integer to currentIndex
                                                _formKey.currentState?.reset();
                                                // Check and update the mainImage based on currentIndex
                                                // if (selectedImages.isNotEmpty && currentIndex - organizationCollectionImages.length >= 0) {
                                                //   mainImage = selectedImages[currentIndex - organizationCollectionImages.length];
                                                // }
                                                selectedImageIndex = 0;
                                                setMainImage();
                                                
                                                if (context.read<CollectionViewBloc>().itemCount != secondData) {
                                                  context.read<CollectionViewBloc>().itemCount = secondData;
                                                  itemCountSetToVar();
                                                }
                                                var itemCount = context.read<CollectionViewBloc>().itemCount;
                                                itemNumberController.text = "${currentIndex + 1} of ${itemCount.toString()}";
                                                setState(() {});
                                              }
                                            }
                                          }),
                                      Padding(
                                        padding: const EdgeInsets.fromLTRB(20, 19, 0, 14),
                                        child: Text("label_add_colletion_filed_registration".tr(),
                                          style: Theme.of(context).textTheme.bodyMedium,
                                        ),
                                      ),
                                      buildItem('label_hint_name'.tr(), nameController[currentIndex],),
                                      buildItem('label_add_colletion_filed_identifier'.tr(), identifierController[currentIndex],),
                                      buildItem('label_add_colletion_filed_acquisition_method'.tr(), acquisitionController[currentIndex],
                                          isEditable: false, onTap: () async {
                                            var data = await context.pushNamed(
                                                CollectionAcquisitionScreen.name,
                                                extra: context.read<CollectionViewBloc>().acquisitionSelectedItem[currentIndex]);
                                            if (data != null) {
                                              if (!mounted) return;
                                              context.read<CollectionViewBloc>().add(AcquisitionSelectedEvent(CollectionAcquisitionDataItems.fromJson(data)));
                                              acquisitionChange(CollectionAcquisitionDataItems.fromJson(data));
                                            }
                                          }),
                                      buildItem(
                                        'label_add_colletion_filed_source'.tr(),
                                        sourceController[currentIndex],
                                        isEditable: false,
                                        onTap: () async {
                                          var data = await context.pushNamed(
                                              SourceMainScreen.name,
                                              extra: [context.read<CollectionViewBloc>().sourceSelectedItem[currentIndex], "Source"]);
                                          if (data != null) {
                                            context.read<CollectionViewBloc>().add(SourceSelectedEvent(SourceDataItems.fromJson(data)));
                                            sourceChange(SourceDataItems.fromJson(data));
                                          }
                                        },
                                      ),
                                      buildItem(
                                        'label_date_added'.tr(),
                                        dateController[currentIndex],
                                        isEditable: false,
                                        onTap: () async {
                                          _pickDate(
                                              context,
                                              selectedDate[currentIndex],
                                              DateTime(1500),
                                              DateTime(2100), (changeDate) {
                                            final DateFormat formatter = DateFormat("dd MMM yyyy");
                                            dateController[currentIndex].text = formatter.format(changeDate);
                                            selectedDate[currentIndex] = changeDate;
                                          });
                                        },
                                      ),
                                      buildNotesItem('description'.tr(),
                                          descriptionController[currentIndex],
                                          maxLines: 4, maxLength: 255),
                                      buildItem('label_owner'.tr(),
                                        ownerController[currentIndex],
                                        isEditable: false,
                                        onTap: () async {
                                          var data = await context.pushNamed(
                                              SourceMainScreen.name,
                                              extra: [
                                                context.read<CollectionViewBloc>().ownerSelectedItem[currentIndex],
                                                "Owner"
                                              ]);
                                          if (data != null) {
                                            context.read<CollectionViewBloc>().add(OwnerSelectedEvent(SourceDataItems.fromJson(data)));
                                            ownerChange(SourceDataItems.fromJson(data));
                                          }
                                        },
                                      ),
                                      buildNotesItem('label_add_colletion_filed_notes'.tr(), registerNoteController[currentIndex],),
                                      Padding(
                                        padding: const EdgeInsets.fromLTRB(20, 14, 0, 14),
                                        child: Text(
                                          "label_add_colletion_filed_Media".tr(),
                                          style: Theme.of(context).textTheme.bodyMedium,
                                        ),
                                      ),
                                      buildItem(
                                        'label_add_colletion_filed_media_items'.tr(),
                                        mediaController,
                                        isEditable: false,
                                        onTap: () async {
                                          // var mediaData = await context.pushNamed(
                                          //     CollectionMediaScreen.name,
                                          //     extra: [
                                          //       selectedImages,
                                          //       context.read<CollectionViewBloc>().itemCount,
                                          //       organizationCollectionImages,
                                          //       context.read<CollectionViewBloc>().editItem
                                          //     ]);
                                          // var selectedLocalImages = (mediaData as List).first;
                                          // if ((selectedLocalImages
                                          // is List<File>) && selectedLocalImages.isNotEmpty) {
                                          //   mainImage ??= selectedLocalImages.first;
                                          //   selectedImages = selectedLocalImages;
                                          //   if (mounted) {
                                          //     setState(() {});
                                          //     BlocProvider.of<CollectionViewBloc>(context).add(AddFilesEvent(selectedLocalImages));
                                          //   }
                                          // }
                                          // if (mediaData.length >= 2) {
                                          //   setState(() {});
                                          //   organizationCollectionImages = mediaData[1];
                                          // }
                                          // if (mediaData.length >= 3) {
                                          //   setState(() {});
                                          //   if (mediaData[2] is List<OrganizationCollectionImages>) {
                                          //     context.read<CollectionViewBloc>().delelteOrganizationCollectionImages.addAll(mediaData[2]);
                                          //   }
                                          // }
                                          // mediaController.text = selectedImages.isEmpty && organizationCollectionImages.isEmpty ? ""
                                          //     : "${selectedImages.where((item) => item.path.isNotEmpty).length + (organizationCollectionImages.where((item) => item.imageLink?.isNotEmpty ?? true)).length} images";
                                          // setMainImage();

                                          var mediaData = await context.pushNamed(
                                              CollectionMediaScreen.name,
                                              extra: [
                                                selectedImagesPerItem[currentIndex].map((item) => item.displayFile).toList(),
                                                10,
                                                organizationCollectionImagesPerItem[currentIndex],
                                                context.read<CollectionViewBloc>().editItem
                                              ]);
                                          if (mediaData != null && mediaData is List && mediaData.isNotEmpty) {
                                            var selectedLocalFiles = mediaData.first;
                                            if (selectedLocalFiles is List<File>) {
                                              selectedImagesPerItem[currentIndex] = selectedLocalFiles.map((file) => MediaItem(displayFile: file, isVideo: false)).toList();
                                              if (selectedImagesPerItem[currentIndex].isNotEmpty) {
                                                mainImage ??= selectedImagesPerItem[currentIndex].first.displayFile;
                                              }
                                              BlocProvider.of<CollectionViewBloc>(context).add(AddFilesEvent(selectedImagesPerItem[currentIndex]));
                                            }
                                            if (mediaData.length >= 2) {
                                              organizationCollectionImagesPerItem[currentIndex] = List<OrganizationCollectionImages>.from(mediaData[1]);
                                            }
                                            if (mediaData.length >= 3) {
                                              if (mediaData[2] is List<OrganizationCollectionImages>) {
                                                context.read<CollectionViewBloc>().delelteOrganizationCollectionImages.addAll(List<OrganizationCollectionImages>.from(mediaData[2]));
                                              }
                                            }
                                            if (mounted) {
                                              setState(() {});
                                            }
                                          }
                                          mediaController.text = (selectedImagesPerItem[currentIndex].isEmpty && organizationCollectionImagesPerItem[currentIndex].isEmpty) ? ""
                                              : "${selectedImagesPerItem[currentIndex].where((item) => item.displayFile.path.isNotEmpty).length + (organizationCollectionImagesPerItem[currentIndex].where((item) => item.imageLink?.isNotEmpty ?? true)).length} images";
                                          setMainImage();
                                        },
                                      ),
                                      buildItem('label_add_colletion_filed_three_d_object'.tr(),
                                          threeDimensionController[currentIndex],
                                          isEditable: false, onTap: () async {
                                            // bool isInSelectedFiles = selectedImages.any((file) => file.path == mainImage?.path);
                                            // bool isInOrganizationCollectionImages = organizationCollectionImages.any(
                                            //       (image) => image.imageLink == mainImage?.path,);
                                            // List<File> localFiles = [];
                                            // List<OrganizationCollectionImages>currentorganizationCollectionImages = [];
                                            // if (mainImage!.path.contains("http") || mainImage!.path.contains("https")) {
                                            //   currentorganizationCollectionImages.add(organizationCollectionImages[currentIndex]);
                                            // } else {
                                            //   localFiles.add(mainImage!);
                                            // }

                                            // bool isInSelectedFiles = selectedImagesPerItem[currentIndex].any((file) => file.displayFile.path == mainImage?.path);
                                            // bool isInOrganizationCollectionImages = organizationCollectionImagesPerItem[currentIndex].any(
                                            //       (image) => image.imageLink == mainImage?.path,);
                                            // List<File> localFiles = [];
                                            // List<OrganizationCollectionImages>currentorganizationCollectionImages = [];
                                            // if (mainImage != null) {
                                            //   if (mainImage!.path.contains("http") || mainImage!.path.contains("https")) {
                                            //     var matchedOnline = organizationCollectionImagesPerItem[currentIndex].firstWhere(
                                            //           (img) => img.imageLink == mainImage?.path || img.videoThumbnail == mainImage?.path,
                                            //       orElse: () => OrganizationCollectionImages(),
                                            //     );
                                            //     if (matchedOnline.imageLink != null) {
                                            //       currentorganizationCollectionImages.add(matchedOnline);
                                            //     }
                                            //   } else {
                                            //     localFiles.add(mainImage!);
                                            //   }
                                            // }

                                            // Get all non-video local images and GIFs for the item
                                            List<File> localFiles = selectedImagesPerItem[currentIndex]
                                                .where((item) => !item.isVideo && item.displayFile.path.isNotEmpty)
                                                .map((item) => item.displayFile)
                                                .toList();

                                            // Get all non-video online images and GIFs for the item
                                            List<OrganizationCollectionImages> currentorganizationCollectionImages = organizationCollectionImagesPerItem[currentIndex]
                                                .where((img) => img.videoThumbnail == null || img.videoThumbnail!.isEmpty)
                                                .toList();

                                            List<OrganizationCollectionImages>
                                            orgObjects = ((organizationCollectionObjects[currentIndex].imageLink ?? "") == "") ? [] : [
                                              (organizationCollectionObjects[currentIndex])];

                                            final nameOfItem = context.read<CollectionViewBloc>().editItem?.organizationChildCollection?[currentIndex]
                                                ?.name ?? nameController[currentIndex].text;
                                            var threeDimentionData = await context.pushNamed(
                                                CollectionThreeDimensionScreen.name,
                                                extra: [
                                                  localFiles,
                                                  currentorganizationCollectionImages,
                                                  orgObjects,
                                                  context.read<CollectionViewBloc>().editItem,
                                                  nameOfItem,
                                                ]);

                                            var selectedLocalThreeDimention = (threeDimentionData as List).first;
                                            threeDimensionController[currentIndex].text = "";
                                            if ((selectedLocalThreeDimention is List<OrganizationCollectionImages>) && selectedLocalThreeDimention.isNotEmpty) {
                                              threeDimensionController[currentIndex].text = selectedLocalThreeDimention.isEmpty ? "" : "${selectedLocalThreeDimention.length} File";
                                              context.read<CollectionViewBloc>().add(AddThreeDUrlEvent(selectedLocalThreeDimention));
                                            }
                                            setState(() {});
                                          }, isValidationCheck: false),
                                      buildItem('label_add_colletion_filed_barcode'.tr(),
                                          barcodeController[currentIndex],
                                          isEditable: false, onTap: () async {
                                            var createBarcodeData = await context.pushNamed(
                                                CollectionBarcodeListScreen.name,
                                                extra: barcodeData[currentIndex]);
                                            if (createBarcodeData != null) {
                                              print("object  ${(createBarcodeData as CreateBarcodeData).barcodeLink}");
                                              barcodeChange(createBarcodeData);
                                            } else {
                                              barcodeChange(null);
                                              print("object----  deleted");
                                            }
                                          }, isValidationCheck: false),
                                      buildItem('label_add_colletion_filed_misc_attachment'.tr(),
                                        attachmentController[currentIndex],
                                        isEditable: false,
                                        isValidationCheck: false,
                                        onTap: () async {
                                          var attachmentData = await context.pushNamed(
                                              CollectionAttachmentScreen.name,
                                              extra: [
                                                selectedAttachments[currentIndex],
                                                organizationCollectionDocuments[currentIndex],
                                                context.read<CollectionViewBloc>().editItem
                                              ]);
                                          var selectedLocalAttachment = (attachmentData as List).first;
                                          if ((selectedLocalAttachment
                                          is List<File>) && selectedLocalAttachment.isNotEmpty) {
                                            selectedAttachments[currentIndex] = selectedLocalAttachment;
                                            context.read<CollectionViewBloc>().add(AddAttachmentFilesEvent(selectedLocalAttachment));
                                            setState(() {});
                                          }
                                          if (attachmentData.length >= 2) {
                                            setState(() {});
                                            organizationCollectionDocuments[currentIndex] = attachmentData[1];
                                          }
                                          attachmentController[currentIndex].text = selectedLocalAttachment.isEmpty &&
                                              organizationCollectionDocuments[currentIndex].isEmpty ? ""
                                              : "${selectedLocalAttachment.length + organizationCollectionDocuments[currentIndex].length} Attachments";
                                          setState(() {});
                                        },
                                      ),
                                      Padding(padding: const EdgeInsets.fromLTRB(20, 19, 0, 14),
                                        child: Text(
                                          "label_item_details".tr(),
                                          style: Theme.of(context).textTheme.bodyMedium,
                                        ),
                                      ),
                                      buildItem('label_item_creator'.tr(),
                                        creatorController[currentIndex],
                                      ),
                                      buildItem('label_item_title'.tr(),
                                        itemTitleController[currentIndex],
                                      ),
                                      buildItem('label_item_date_created'.tr(),
                                        dateCreatedController[currentIndex],
                                        isEditable: false,
                                        onTap: () async {
                                          _pickDate(
                                              context,
                                              selectedDateCreated[currentIndex],
                                              DateTime(1500),
                                              DateTime(2100), (changeDate) {
                                            final DateFormat formatter = DateFormat("dd MMM yyyy");

                                            dateCreatedController[currentIndex].text = formatter.format(changeDate);
                                            selectedDateCreated[currentIndex] = changeDate;
                                          });
                                        },
                                      ),
                                      buildItem('label_item_place_of_origin'.tr(),
                                        placeOfOriginController[currentIndex],
                                      ),
                                      buildDropDown('label_item_weight'.tr(),
                                          weightController[currentIndex],
                                          CustomDropdownButton(
                                            selectedValue: weightDimensionController[currentIndex].text,
                                            items: weightDimensionUnits,
                                            onChanged: (newValue) {
                                              weightDimensionController[
                                              currentIndex].text = newValue;
                                              context.read<CollectionViewBloc>().add(
                                                  WeightDimensionsSelectedEvent(newValue));
                                              print('Selected value: $newValue');
                                            },
                                          )),
                                      buildItem('label_item_materials'.tr(),
                                        materialsController[currentIndex],
                                      ),
                                      buildNotesItem('label_add_colletion_filed_notes'.tr(),
                                        itemDetailsNotesController[currentIndex],
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.fromLTRB(20, 19, 0, 14),
                                        child: Text("label_add_colletion_filed_dimensions".tr(),
                                          style: Theme.of(context).textTheme.bodyMedium,
                                        ),
                                      ),
                                      buildDropDown('label_add_colletion_filed_height'.tr(),
                                          heightController[currentIndex],
                                          CustomDropdownButton(
                                            selectedValue: commonValue,
                                            items: dimensionUnits,
                                            onChanged: (newValue) {
                                              context.read<CollectionViewBloc>().add(DimensionsSelectedEvent(newValue));
                                              print('Selected value: $newValue');
                                            },
                                          )),
                                      buildDropDown('label_add_colletion_filed_length'.tr(),
                                          lengthController[currentIndex],
                                          CustomDropdownButton(
                                            selectedValue: commonValue,
                                            items: dimensionUnits,
                                            onChanged: (newValue) {
                                              context.read<CollectionViewBloc>().add(DimensionsSelectedEvent(newValue));
                                              print('Selected value: $newValue');
                                            },
                                          )),
                                      buildDropDown('label_add_colletion_filed_width'.tr(),
                                          widthController[currentIndex],
                                          CustomDropdownButton(
                                            selectedValue: commonValue,
                                            items: dimensionUnits,
                                            onChanged: (newValue) {
                                              context.read<CollectionViewBloc>().add(DimensionsSelectedEvent(newValue));
                                              print('Selected value: $newValue');
                                            },
                                          )),
                                      buildNotesItem('label_add_colletion_filed_notes'.tr(),
                                        dimensionNoteController[currentIndex],
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.fromLTRB(20, 19, 0, 14),
                                        child: Text("label_collection_details".tr(),
                                          style: Theme.of(context).textTheme.bodyMedium,
                                        ),
                                      ),
                                      buildItem('label_header_sub_collection'.tr(),
                                        subCollectionController[currentIndex],
                                        isEditable: false,
                                        onTap: () async {
                                          var data = await context.pushNamed(
                                              SubCollectionScreen.name,
                                              extra: context.read<CollectionViewBloc>().selectSubCollectionItem[currentIndex]);
                                          if (data != null) {
                                            context.read<CollectionViewBloc>().selectSubCollectionItem[currentIndex] = SubCollectionListDataItems.fromJson(data);
                                            context.read<CollectionViewBloc>().add(SubCollectionSelectedEvent(SubCollectionListDataItems.fromJson(data)));
                                            subCollectionController[currentIndex].text = SubCollectionListDataItems.fromJson(data).subcollection ?? "";
                                          }
                                        },
                                      ),
                                      buildItem(
                                        'label_header_category'.tr(),
                                        categoryController[currentIndex],
                                        isEditable: false,
                                        onTap: () async {
                                          var data = await context.pushNamed(
                                              CategoryListScreen.name,
                                              extra: context.read<CollectionViewBloc>().selectedCategoryData[currentIndex]);
                                          if (data != null) {
                                            context.read<CollectionViewBloc>().selectedCategoryData[currentIndex] = CreateCategoryData.fromJson(data);
                                            context.read<CollectionViewBloc>().add(CategorySelectedEvent(CreateCategoryData.fromJson(data)));
                                          }
                                        },
                                      ),
                                      buildItem(
                                        'label_header_condition'.tr(),
                                        conditionController[currentIndex],
                                        isEditable: false,
                                        onTap: () async {
                                          var data = await context.pushNamed(
                                              ConditionListScreen.name,
                                              extra: context.read<CollectionViewBloc>().selectedConditionData[currentIndex]);
                                          if (data != null) {
                                            context.read<CollectionViewBloc>().selectedConditionData[currentIndex] = ConditionListDataItem.fromJson(data);
                                            context.read<CollectionViewBloc>().add(ConditionSelectedEvent(ConditionListDataItem.fromJson(data)));
                                            conditionController[currentIndex].text = ConditionListDataItem.fromJson(data).condition ?? "";
                                          }
                                        },
                                      ),
                                      buildItem(
                                        'label_add_colletion_filed_location'.tr(),
                                        locationController[currentIndex],
                                        isEditable: false,
                                        onTap: () async {
                                          var data = await context.pushNamed(
                                              LocationListScreen.name,
                                              extra: context.read<CollectionViewBloc>().locationSelectedItem[currentIndex]);
                                          if (data != null) {
                                            context.read<CollectionViewBloc>().locationSelectedItem[currentIndex] = CollectionLocationItems.fromJson(data);
                                            context.read<CollectionViewBloc>().add(LocationSelectedEvent(CollectionLocationItems.fromJson(data)));
                                            locationController[currentIndex].text = CollectionLocationItems.fromJson(data).locationName ?? "";
                                          }
                                        },
                                      ),
                                      buildNotesItem(
                                          'label_add_colletion_filed_notes'.tr(),
                                          collectionDetailsNoteController[currentIndex],
                                          maxLength: 256,
                                          maxLines: 4),
                                      Padding(
                                        padding: const EdgeInsets.fromLTRB(20, 19, 0, 14),
                                        child: Text(
                                          "label_add_colletion_filed_move_item".tr(),
                                          style: Theme.of(context).textTheme.bodyMedium,
                                        ),
                                      ),
                                      buildButton(
                                          'label_add_colletion_filed_move_this_item'.tr(),
                                          rightText: moveThisItemsInOut[currentIndex]?.statusType ?? "",
                                          onTap: () async {
                                            var data = await context.pushNamed(
                                                CollectionMoveThisItemScreen.name,
                                                extra: [
                                                  moveThisItemsInOut[currentIndex],
                                                  moveThisItemsSource[currentIndex]
                                                ]);

                                            if (data != null && data is List && data.length >= 2) {
                                              moveThisItemsInOut[currentIndex] = data[0] as CollectionMoveThisItemDataItems;
                                              if (moveThisItemsInOut[currentIndex]?.statusType == "IN") {
                                                context.read<CollectionViewBloc>().locationSelectedItem[currentIndex] = (data[1] as CollectionLocationItems);
                                                context.read<CollectionViewBloc>().add(LocationSelectedEvent((data[1] as CollectionLocationItems)));
                                                locationController[currentIndex].text = (data[1] as CollectionLocationItems).locationName ?? "";
                                              } else {
                                                moveThisItemsSource[currentIndex] = data[1] as SourceDataItems;
                                              }
                                              setState(() {});
                                            }
                                          }),
                                      buildButton(
                                          'label_permission_item_movement_history'.tr(), onTap: () async {
                                        var data = await context.pushNamed(
                                            CollectionMovementHistoryScreen.name,
                                            extra: [
                                              mainImage?.path,
                                              context.read<CollectionViewBloc>().editItemData?.id,
                                              context.read<CollectionViewBloc>().collectionDataItems[currentIndex]?.id
                                            ]);
                                      }),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          )
                        ])),
              ),
            );
          },
          listener: (context, state) async {
            EasyLoading.dismiss();
            if (state is GetCollectionDataSuccess) {
              context.read<CollectionViewBloc>().editItem = state.collectionDataItems;
              context.read<CollectionViewBloc>().organizationCollectionId = context.read<CollectionViewBloc>().editItemData?.id ?? 0;

              var organizationChildCollection = (context.read<CollectionViewBloc>().editItem?.organizationChildCollection == null ||
                  (context.read<CollectionViewBloc>().editItem?.organizationChildCollection?.isEmpty ?? false))
                  ? [context.read<CollectionViewBloc>().editItem] : context.read<CollectionViewBloc>().editItem?.organizationChildCollection;

              context.read<CollectionViewBloc>().itemCount = organizationChildCollection?.length ?? 0;
              itemCountSetToVar();
              itemTypeChange(state.collectionDataItems.itemType);
              setEditData();
              currentIndex = 0;
              setMainImage();
              if (itemTypeController.text.toLowerCase() == "set of items".toLowerCase()) {
                context.read<CollectionViewBloc>().collectionName = context.read<CollectionViewBloc>().editItemData?.name ?? "";
              }
            } else if (state is CollectionChildViewPopupSuccess) {
              print("CollectionChildViewPopupSuccess called");
              if(context.read<CollectionViewBloc>().collectionDataItems.length>currentIndex){
                context.read<CollectionViewBloc>().collectionDataItems[currentIndex] = state.collectionDataItems;
              }else {
                context.read<CollectionViewBloc>().collectionDataItems.add(state.collectionDataItems);
              }
            //  context.read<CollectionViewBloc>().collectionDataItems[currentIndex] = state.collectionDataItems;
              final items = context.read<CollectionViewBloc>().collectionDataItems;
              // if (isVideoList.isNotEmpty && isVideoList[currentIndex] && videoFiles[currentIndex] != null) {
              //   // Generate thumbnail from video
              //   File? thumbnail = await generateVideoThumbnail(videoFiles[currentIndex]!);
              //   if (thumbnail != null && state.collectionDataItems != null) {
              //     // Upload thumbnail using the organization collection ID
              //     final thumbnailParams = AddThumbnailCollectionParams(
              //       collectionId: state.collectionDataItems!.collectionImageId ?? 0,
              //       files: thumbnail,
              //     );
              //     if (thumbnailParams.collectionId > 0)
              //       context.read<CollectionViewBloc>().add(AddThumbnailEvent(params: thumbnailParams));
              //   }
              // }
              File? thumbnail;
              if (currentIndex < selectedImagesPerItem.length) {
                for (var media in selectedImagesPerItem[currentIndex]) {
                  if (media.isVideo) {
                    thumbnail = media.displayFile;
                    break;
                  }
                }
              }
              thumbnail ??= context.read<CollectionViewBloc>().currentThumbnail;
              if (thumbnail != null && state.collectionDataItems != null) {
                final thumbnailParams = AddThumbnailCollectionParams(
                  collectionId: state.collectionDataItems!.collectionImageId ?? 0,
                  files: thumbnail,
                );
                if (thumbnailParams.collectionId > 0) {
                  // context.read<CollectionViewBloc>().add(AddThumbnailEvent(params: thumbnailParams));
                }
              }

              if (items.where((item) => item == null).isEmpty) {
                onBack();
                showSnackBar(context, 'collection_created_successfully'.tr());
              } else {
                if (currentIndex < (context.read<CollectionViewBloc>().itemCount)) {
                  showCupertinoPopup(context);
                }
                showSnackBar(context, tr('msg_collection_child_create', args: ['${currentIndex + 1}']));
              }
            } else if (state is CollectionChildUpdateDataSuccess) {
              context.read<CollectionViewBloc>().delelteOrganizationCollectionImages.clear();
              context.read<CollectionViewBloc>().deleteOrganizationCollectionDocuments.clear();
              final items = context.read<CollectionViewBloc>().collectionDataItems;
              print("collection IMage id: ${state.collectionDataItems!.collectionImageId}");
              // if (isVideoList.isNotEmpty && isVideoList[currentIndex] && videoFiles[currentIndex] != null) {
              //   File? thumbnail = await generateVideoThumbnail(videoFiles[currentIndex]!);
              //   if (thumbnail != null && state.collectionDataItems != null) {
              //     final thumbnailParams = AddThumbnailCollectionParams(
              //       collectionId: state.collectionDataItems!.collectionImageId ?? 0,
              //       files: thumbnail,
              //     );
              //     if (thumbnailParams.collectionId > 0)
              //       context.read<CollectionViewBloc>().add(AddThumbnailEvent(params: thumbnailParams));
              //   }
              // }
              File? thumbnail;
              if (currentIndex < selectedImagesPerItem.length) {
                for (var media in selectedImagesPerItem[currentIndex]) {
                  if (media.isVideo) {
                    thumbnail = media.displayFile;
                    break;
                  }
                }
              }
              thumbnail ??= context.read<CollectionViewBloc>().currentThumbnail;
              if (thumbnail != null && state.collectionDataItems != null) {
                final thumbnailParams = AddThumbnailCollectionParams(
                  collectionId: state.collectionDataItems!.collectionImageId ?? 0,
                  files: thumbnail,
                );
                if (thumbnailParams.collectionId > 0) {
                  context.read<CollectionViewBloc>().add(AddThumbnailEvent(params: thumbnailParams));
                }
              }
              if (currentIndex == (context.read<CollectionViewBloc>().itemCount - 1)) {
                onBack();
              } else if (currentIndex < (context.read<CollectionViewBloc>().itemCount)) {
                showCupertinoPopup(context);
              }
              showSnackBar(context, tr('msg_collection_child_update', args: ['${currentIndex + 1}']));
            // } else if (state is SelectedFilesItemState) {
            //   selectedImages = state.newFiles;
            //   mediaController.text = selectedImages.isEmpty && organizationCollectionImages.isEmpty ? ""
            //       : "${selectedImages.where((item) => item.path.isNotEmpty).length + (organizationCollectionImages.where((item) => item.imageLink?.isNotEmpty ?? true)).length} images";
            // }
            } else if (state is SelectedFilesItemState) {
              selectedImagesPerItem[currentIndex] = state.newFiles;
              mediaController.text = (selectedImagesPerItem[currentIndex].isEmpty && organizationCollectionImagesPerItem[currentIndex].isEmpty) ? ""
                  : "${selectedImagesPerItem[currentIndex].where((item) => item.displayFile.path.isNotEmpty).length + (organizationCollectionImagesPerItem[currentIndex].where((item) => item.imageLink?.isNotEmpty ?? true)).length} images";
            } else if (state is SelectedAttachmentsFilesItemState) {
              selectedAttachments[currentIndex] = state.newFiles;
              attachmentController[currentIndex].text = selectedAttachments[currentIndex].isEmpty &&
                  organizationCollectionDocuments[currentIndex].isEmpty ? ""
                  : "${selectedAttachments[currentIndex].length + organizationCollectionDocuments[currentIndex].length} Attachments";
            } else if (state is SelectedThreeDUrlItemState) {
              organizationCollectionObjects[currentIndex] = state.threeDUrls.first;
              threeDimensionController[currentIndex].text = ((organizationCollectionObjects[currentIndex].imageLink ?? "") == "") ? "" : "1 File";
            } else if (state is SelectedAcquisitionItemState) {
              acquisitionChange(state.selectedAcquisition);
            } else if (state is SelectedItemTypeItemState) {
              itemTypeChange(state.selectedItemType);
            } else if (state is SelectedSourceItemState) {
              sourceChange(state.selectedSource);
            } else if (state is SelectedOwnerItemState) {
              ownerChange(state.selectedOwner);
            } else if (state is SelectedDimensionsState) {
              commonValue = state.dimensionValue;
            } else if (state is SelectedSubCollectionItemState) {
              subCollectionChange(state.selected);
            } else if (state is SelectedCategoryItemState) {
              categoryChange(state.selected);
            } else if (state is SelectedConditionItemState) {
              conditionChange(state.selected);
            } else if (state is SelectedLocationItemState) {
              locationChange(state.selectedLocation);
            } else if (state is SelectedLocationItemState) {
              context.read<CollectionViewBloc>().locationSelectedItem[currentIndex] = state.selectedLocation;
            } else if (state is CollectionUpdateDataSuccess) {
              EasyLoading.dismiss();
              context.read<BottomNavigationBloc>().isPageCollectionAddEdit = false;
              print("collection IMage id: ${state.collectionDataItems!.collectionImageId}");
              // print(isVideoList.length);
              // print(videoFiles.length);
              // print(videoFiles);
              print(currentIndex);
              print("Main image $mainImage");
              // if (isVideoList.isNotEmpty && isVideoList[currentIndex] && videoFiles[currentIndex] != null) {
              //   print("under the check for update case");
              //   // Generate thumbnail from video
              //   // File? thumbnail = await generateVideoThumbnail(videoFiles[currentIndex]!);
              //   if (state.collectionDataItems != null) {
              //     // Upload thumbnail using the organization collection ID
              //     final thumbnailParams = AddThumbnailCollectionParams(
              //       collectionId: state.collectionDataItems!.collectionImageId ?? 0,
              //       files: mainImage,
              //     );
              //     if (thumbnailParams.collectionId > 0)
              //       context.read<CollectionViewBloc>().add(AddThumbnailEvent(params: thumbnailParams));
              //   }
              // }
              File? thumbnail;
              if (currentIndex < selectedImagesPerItem.length) {
                for (var media in selectedImagesPerItem[currentIndex]) {
                  if (media.isVideo) {
                    thumbnail = media.displayFile;
                    break;
                  }
                }
              }
              thumbnail ??= context.read<CollectionViewBloc>().currentThumbnail;
              if (thumbnail != null && state.collectionDataItems != null) {
                print("under the check for update case");
                final thumbnailParams = AddThumbnailCollectionParams(
                  collectionId: state.collectionDataItems!.collectionImageId ?? 0,
                  files: thumbnail,
                );
                if (thumbnailParams.collectionId > 0) {
                  context.read<CollectionViewBloc>().add(AddThumbnailEvent(params: thumbnailParams));
                }
              }
              onBack();
              showSnackBar(context, 'Updated successfully!');
            } else if (state is CollectionViewPopupFailure) {
              EasyLoading.dismiss();
              print("State--->> ${state.failure.props.first}");
              if (state.failure is ExceptionFailure) {
                showSnackBar(context, state.failure.props.first.toString());
                //EasyLoading.showError(state.failure.props.first.toString());
              } else if (state.failure is NetworkFailure) {
                showSnackBarNoInternet(context,);
              }
            } else if (state is CollectionViewPopupSuccess) {
              EasyLoading.dismiss();
              context.read<BottomNavigationBloc>().isPageCollectionAddEdit = false;
              // Hide the loading indicator and show success message
              context.pop("Created");
              // Close the loading indicator
              showSnackBar(context, 'collection_created_successfully'.tr());
            } else if (state is CollectionAddPhotoDataSuccess) {
              if (state.addPhotoResponse.data != null) {
                // organizationCollectionImages.addAll(state.addPhotoResponse.data ?? []);
                // mediaController.text = selectedImages.isEmpty && organizationCollectionImages.isEmpty ? ""
                //     : "${selectedImages.where((item) => item.path.isNotEmpty).length + (organizationCollectionImages.where((item) => item.imageLink?.isNotEmpty ?? true)).length} images";
                
                organizationCollectionImagesPerItem[currentIndex].addAll(state.addPhotoResponse.data ?? []);
                mediaController.text = (selectedImagesPerItem[currentIndex].isEmpty && organizationCollectionImagesPerItem[currentIndex].isEmpty) ? ""
                    : "${selectedImagesPerItem[currentIndex].where((item) => item.displayFile.path.isNotEmpty).length + (organizationCollectionImagesPerItem[currentIndex].where((item) => item.imageLink?.isNotEmpty ?? true)).length} images";
              }
              EasyLoading.dismiss();
            } else if (state is ThumbnailAddSuccess) {
              EasyLoading.dismiss();
              print('Thumbnail uploaded successfully');
            } else if (state is CollectionDeletePhotoDataSuccess) {
              context.read<CollectionViewBloc>().delelteOrganizationCollectionImages.add(state.deleteFile);
              // int organizationIndex = organizationCollectionImages.indexWhere(
              //         (obj) => obj.imageLink?.contains(state.deleteFile.imageLink ?? "") ?? false);
              // // organizationCollectionImages.removeAt(organizationIndex);
              // organizationCollectionImages[organizationIndex].setImageLink = "";
              // setMainImage();
              // mediaController.text = selectedImages.isEmpty && organizationCollectionImages.isEmpty ? ""
              //     : "${selectedImages.where((item) => item.path.isNotEmpty).length + (organizationCollectionImages.where((item) => item.imageLink?.isNotEmpty ?? true)).length} images";
              
              int organizationIndex = organizationCollectionImagesPerItem[currentIndex].indexWhere(
                      (obj) => obj.imageLink?.contains(state.deleteFile.imageLink ?? "") ?? false);
              if (organizationIndex != -1) {
                organizationCollectionImagesPerItem[currentIndex][organizationIndex].setImageLink = "";
                if (selectedImageIndex >= organizationCollectionImagesPerItem[currentIndex].length) {
                  selectedImageIndex = 0;
                }
              }
              setMainImage();
              mediaController.text = (selectedImagesPerItem[currentIndex].isEmpty && organizationCollectionImagesPerItem[currentIndex].isEmpty) ? ""
                  : "${selectedImagesPerItem[currentIndex].where((item) => item.displayFile.path.isNotEmpty).length + (organizationCollectionImagesPerItem[currentIndex].where((item) => item.imageLink?.isNotEmpty ?? true)).length} images";
              EasyLoading.dismiss();
            } else if (state is CollectionDeleteSetOfItemsPhotoDataSuccess) {
              context.read<CollectionViewBloc>().delelteOrganizationCollectionImages.add(state.deleteFile);
              int organizationIndex = organizationCollectionImagesPerItem[currentIndex].indexWhere(
                      (obj) => obj.imageLink?.contains(state.deleteFile.imageLink ?? "") ?? false);
              if (organizationIndex != -1) {
                organizationCollectionImagesPerItem[currentIndex][organizationIndex].setImageLink = "";
                if (selectedImageIndex >= organizationCollectionImagesPerItem[currentIndex].length) {
                  selectedImageIndex = 0;
                }
              }
              setMainImage();
              mediaController.text = (selectedImagesPerItem[currentIndex].isEmpty && organizationCollectionImagesPerItem[currentIndex].isEmpty) ? ""
                  : "${selectedImagesPerItem[currentIndex].where((item) => item.displayFile.path.isNotEmpty).length + (organizationCollectionImagesPerItem[currentIndex].where((item) => item.imageLink?.isNotEmpty ?? true)).length} images";
              EasyLoading.dismiss();
            }
          },
        ));
  }
  void setMainImage() {
    setState(() {
      // Reset mainImage
      // mainImage = null;
      // 
      // // Check if there are online images in organizationCollectionImages
      // if (currentIndex < organizationCollectionImages.length &&
      //     organizationCollectionImages[currentIndex].imageLink?.isNotEmpty == true) {
      //   mainImage = File(organizationCollectionImages[currentIndex].imageLink!);
      //   // If it's a video, use the video thumbnail if available
      //   if (organizationCollectionImages[currentIndex].videoThumbnail?.isNotEmpty == true) {
      //     mainImage = File(organizationCollectionImages[currentIndex].videoThumbnail!);
      //   }
      // }
      // // Check if there are local images in selectedImages
      // else if (currentIndex - organizationCollectionImages.length < selectedImages.length &&
      //     selectedImages[currentIndex - organizationCollectionImages.length].path.isNotEmpty) {
      //   mainImage = selectedImages[currentIndex - organizationCollectionImages.length];
      // }
      // // If no image is found, set mainImage to null or a default placeholder
      // else {
      //   mainImage = null; // Or set to a default placeholder image
      // }

      mainImage = null;
      isVideo = false;
      if (currentIndex < organizationCollectionImagesPerItem.length && currentIndex < selectedImagesPerItem.length) {
        int onlineLength = organizationCollectionImagesPerItem[currentIndex].length;
        int localLength = selectedImagesPerItem[currentIndex].length;
        int totalImages = onlineLength + localLength;

        if (selectedImageIndex < onlineLength) {
          var img = organizationCollectionImagesPerItem[currentIndex][selectedImageIndex];
          if (img.imageLink?.isNotEmpty == true) {
            mainImage = File(img.imageLink!);
            if (img.videoThumbnail?.isNotEmpty == true) {
              mainImage = File(img.videoThumbnail!);
              isVideo = true;
            }
          }
        } else if (selectedImageIndex - onlineLength < localLength) {
          var media = selectedImagesPerItem[currentIndex][selectedImageIndex - onlineLength];
          mainImage = media.displayFile;
          isVideo = media.isVideo;
        }
      }
    });
  }
  void showCupertinoPopup(BuildContext mainContext) {
    showCupertinoDialog(
      context: mainContext,
      builder: (BuildContext context) {
        return CupertinoAlertDialog(
          title: Text('label_collection_popup_confirmation'.tr()),
          content: Text('label_collection_popup_next_child'.tr(),),
          actions: [
            CupertinoDialogAction(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('btn_collection_popup_stay_this_child'.tr()),
            ),
            CupertinoDialogAction(
              onPressed: () {
                // Perform your "Next" action logic here
                currentIndex = currentIndex + 1;
                setMainImage();
                var itemCount = mainContext.read<CollectionViewBloc>().itemCount;
                _formKey.currentState?.reset();
                setState(() {});
                itemNumberController.text = "${currentIndex + 1} of ${itemCount.toString()}";
                Navigator.of(context).pop();
              },
              child: Text('btn_collection_popup_goto_next_child'.tr()),
            ),
            CupertinoDialogAction(
              onPressed: () {
                Navigator.of(context).pop();
                onBack();
              },
              child: Text('btn_collection_popup_finish'.tr()),
            ),
          ],
        );
      },
    );
  }

  Future<String?> showUnsavedChangesDialog() async {
    return showCupertinoDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (context) => CupertinoAlertDialog(
        title: Text('unsaved_changes'.tr()),
        content:
        Text('you_have_unsaved_changes_save_them_before_proceeding'.tr()),
        actions: <Widget>[
          CupertinoDialogAction(
            child: Text('discard'.tr()),
            isDestructiveAction: true,
            onPressed: () {
              Navigator.of(context).pop('discard');
            },
          ),
          CupertinoDialogAction(
            child: Text('btn_save'.tr()),
            isDefaultAction: true,
            onPressed: () {
              Navigator.of(context).pop('save');
            },
          ),
          CupertinoDialogAction(
            child: Text('cancel'.tr()),
            onPressed: () {
              Navigator.of(context).pop('cancel');
            },
          ),
        ],
      ),
    );
  }

  Future<bool> trySwitchIndex(int newIndex) async {
    final bloc = context.read<CollectionViewBloc>();
    if (newIndex < 0 || newIndex >= bloc.itemCount) return false;

    if (newIndex == currentIndex) return true;
    if (bloc.collectionDataItems.length > currentIndex &&
        bloc.collectionDataItems[currentIndex] == null &&
        bloc.collectionDataItems.length > newIndex &&
        bloc.collectionDataItems[newIndex] == null) {
      showSnackBar(context, 'validation_msg_unsave_change_progess_leaving'.tr());
      return false;
    }
      print(isAnyThingUpdateForItem);
    if (isAnyThingUpdateForItem) {
      var action = await showUnsavedChangesDialog();
      if (action == 'cancel' || action == null) return false;

      if (action == 'save') {
        await _submitCollection();
        if (isAnyThingUpdateForItem) return false; // If save failed or still changes
      } else if (action == 'discard') {
        // TODO: Implement proper reset to last saved state
        // For now, just clear the flag
        // isAnyThingUpdateForItem = false;
        return false;
      }
    }
    currentIndex = newIndex;
    setState(() {
      isInitializing = true;
      selectedImageIndex = 0;
      var itemCount = context.read<CollectionViewBloc>().itemCount;
      print("${currentIndex + 1} of ${itemCount.toString()}");
      _formKey.currentState?.reset();
      itemNumberController.text = "${currentIndex + 1} of ${itemCount.toString()}";
      // try{
      // 
      // 
      //       if (selectedImages.isNotEmpty && currentIndex - organizationCollectionImages.length >= 0) {
      //         mainImage = selectedImages[currentIndex - organizationCollectionImages.length];
      //       }
      // }catch(e){
      // print("error ${e.toString()}");
      // }
      setMainImage();


      Future.delayed(Duration(milliseconds: 100), () {
        isInitializing = false;
        isAnyThingUpdateForItem = false;
        isAnyThingUpdate = false;
      });
    });

    return true;
  }

  itemCountSetToVar() {
    var itemCount = context.read<CollectionViewBloc>().itemCount;

    itemNumberController.text = "${currentIndex + 1} of ${itemCount.toString()}";
    // Ensure existing data is preserved and new slots are added
    void ensureListLength<T>(
        List<T> list, int requiredLength, T Function() createElement) {
      while (list.length < requiredLength) {
        list.add(createElement());
      }
    }

    while (selectedImagesPerItem.length < itemCount) {
      selectedImagesPerItem.add([]);
    }
    while (organizationCollectionImagesPerItem.length < itemCount) {
      organizationCollectionImagesPerItem.add([]);
    }

    // ensureListLength(isVideoList, itemCount, () => false);
    // ensureListLength(videoFiles, itemCount, () => null);
    // Media
    ensureListLength(threeDimensionController, itemCount, () => TextEditingController());
    ensureListLength(barcodeController, itemCount, () => TextEditingController());
    ensureListLength(attachmentController, itemCount, () => TextEditingController());

    // Registration
    ensureListLength(nameController, itemCount, () => TextEditingController());
    ensureListLength(identifierController, itemCount, () => TextEditingController());
    ensureListLength(acquisitionController, itemCount, () => TextEditingController());
    ensureListLength(sourceController, itemCount, () => TextEditingController());
    ensureListLength(dateController, itemCount, () => TextEditingController());
    ensureListLength(ownerController, itemCount, () => TextEditingController());
    ensureListLength(registerNoteController, itemCount, () => TextEditingController());
    ensureListLength(descriptionController, itemCount, () => TextEditingController());

    // Item Details
    ensureListLength(creatorController, itemCount, () => TextEditingController());
    ensureListLength(itemTitleController, itemCount, () => TextEditingController());
    ensureListLength(dateCreatedController, itemCount, () => TextEditingController());

    ensureListLength(selectedDateCreated, itemCount, () => DateTime.now());
    ensureListLength(placeOfOriginController, itemCount, () => TextEditingController());
    ensureListLength(weightController, itemCount, () => TextEditingController());
    ensureListLength(materialsController, itemCount, () => TextEditingController());
    ensureListLength(itemDetailsNotesController, itemCount, () => TextEditingController());

    // Dimensions
    ensureListLength(heightController, itemCount, () => TextEditingController());
    ensureListLength(lengthController, itemCount, () => TextEditingController());
    ensureListLength(widthController, itemCount, () => TextEditingController());
    ensureListLength(weightDimensionController, itemCount, () => TextEditingController(text: "KG"));
    ensureListLength(dimensionNoteController, itemCount, () => TextEditingController());

    // Collection Details
    ensureListLength(subCollectionController, itemCount, () => TextEditingController());
    ensureListLength(categoryController, itemCount, () => TextEditingController());
    ensureListLength(conditionController, itemCount, () => TextEditingController());
    ensureListLength(locationController, itemCount, () => TextEditingController());
    ensureListLength(collectionDetailsNoteController, itemCount, () => TextEditingController());

    ensureListLength(moveThisItemsInOut, itemCount, () => null);
    ensureListLength(moveThisItemsSource, itemCount, () => null);

    while (selectedAttachments.length < itemCount) {
      selectedAttachments.add([]);
    }
    // selectedAttachments = List.generate(itemCount, (index) => []);
    ensureListLength(selectedDate, itemCount, () => DateTime.now());
    ensureListLength(barcodeData, itemCount, () => null);

    // Custom object initialization

    while (organizationCollectionObjects.length < itemCount) {
      organizationCollectionObjects.add(OrganizationCollectionImages());
    }
    while (organizationCollectionDocuments.length < itemCount) {
      organizationCollectionDocuments.add(List.generate(0, (i) => OrganizationCollectionDocuments()));
    }

    // CollectionViewBloc-related data
    var bloc = context.read<CollectionViewBloc>();
    ensureListLength(bloc.acquisitionSelectedItem, itemCount, () => null);
    ensureListLength(bloc.sourceSelectedItem, itemCount, () => null);
    ensureListLength(bloc.ownerSelectedItem, itemCount, () => null);
    ensureListLength(bloc.selectSubCollectionItem, itemCount, () => null);
    ensureListLength(bloc.selectedCategoryData, itemCount, () => null);
    ensureListLength(bloc.selectedConditionData, itemCount, () => null);
    ensureListLength(bloc.locationSelectedItem, itemCount, () => null);
    ensureListLength(bloc.collectionDataItems, itemCount, () => null);
  }

  void _markItemAsChanged() {
    if (!isInitializing) {
      setState(() {
        isAnyThingUpdateForItem = true;
        isAnyThingUpdate = true;
        context.read<BottomNavigationBloc>().isPageCollectionAddEdit = true;
      });
    }
  }

  onBack() {
    context.read<BottomNavigationBloc>().isPageCollectionAddEdit = false;
    Future.delayed(const Duration(milliseconds: 100), () {
      // context.replaceNamed(SiteItemScreen.name);
      var isCollectionItemList = false;
      Navigator.of(context).popUntil((route) {
        // Check if the route's name matches the SiteItemScreen
        isCollectionItemList = route.settings.name == CollectionSubListScreen.name;
        return route.settings.name == CollectionSubListScreen.name;
      });

      if (isCollectionItemList) {
        context.pushNamed(CollectionItemScreen.name,
            extra: context.read<CollectionViewBloc>().selectSubCollectionItem[0]);
      }
    });
  }

  Widget customHeader() {
    return SizedBox(
      height: 54,
      child: Stack(
        children: [
          SizedBox(
            width: 80,
            child: TextButton(
                onPressed: () async {
                  if (isAnyThingUpdate) {
                    EditBackPopUp(context, () {
                      context.read<BottomNavigationBloc>().isPageCollectionAddEdit = false;
                      onBack();
                    });
                  } else {
                    context.pop();
                    context.read<BottomNavigationBloc>().isPageCollectionAddEdit = false;
                  }
                },
                child: Stack(
                  alignment: Alignment.centerLeft,
                  children: [
                    Positioned(
                      left: 0,
                      child: Icon(
                        Icons.arrow_back_ios,
                        color: Colors.blue,
                        size: 18, // Adjust size as per your requirement
                      ),
                    ),
                    Positioned(
                      left: 14, // Offset text a bit to overlap with the icon
                      child: Text(
                        'btn_text_back'.tr(),
                        style: TextStyle(
                          color: Colors.blue,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                )),
          ),
          Center(
            child: Text(
                isEditMode
                    ? "label_add_colletion_edit_item".tr()
                    : "label_add_colletion_new_item".tr(),
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(fontWeight: FontWeight.w600)),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 10),
              child: TextButton(
                  onPressed: () {

                    _submitCollection();
                  },
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero, // Remove padding
                    minimumSize: const Size(
                        0, 0), // Set the minimum size to match the icon size
                  ),
                  child: Text(
                    isEditMode ? "site_crt_btn_text_update".tr() : checkFinishButton()
                        ? 'btn_collection_popup_finish'.tr()
                        : (context.read<CollectionViewBloc>().collectionDataItems[currentIndex] != null)
                        ? "site_crt_btn_text_update".tr() : 'btn_save'.tr(),
                    style: const TextStyle(
                      color: Colors.blue,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  )),
            ),
          ),
        ],
      ),
    );
  }

  bool checkFinishButton() {
    final items = context.read<CollectionViewBloc>().collectionDataItems;

    // Count the number of null objects in the list
    int nullCount = items.where((item) => item == null).length;
    int nullIndex = items.indexWhere((item) => item == null);
    return nullCount == 1 && nullIndex == currentIndex;
  }

  /*
  Widget showImages() {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;
    return SizedBox(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          // Main image display
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
            child: Container(
              width: MediaQuery.of(context).size.width - 50,
              height: MediaQuery.of(context).size.width - 100,
              decoration: BoxDecoration(
                color: isLightMode ? Colors.white : Colors.black,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 5,
                    blurRadius: 7,
                    offset: const Offset(0, 3),
                  ),
                ],
                borderRadius: BorderRadius.circular(15),
              ),
              child: Stack(
                children: [
                  Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: (mainImage == null ||
                          (mainImage?.path.isEmpty ?? true))
                          ? const Center(
                        child: Icon(
                          Icons.image,
                          size: 80,
                        ),
                      )
                          : (isOnlineUrl(mainImage?.path ?? ""))
                          ? Center(
                        child: Image.network(
                          mainImage?.path ?? "",
                          fit: BoxFit.cover,
                          width: MediaQuery.of(context).size.width - 50,
                          height: MediaQuery.of(context).size.width - 100,
                          errorBuilder: (context, error, stackTrace) => Center(
                            child: Icon(
                              Icons.error,
                              size: (MediaQuery.of(context).size.width - 50) / 3,
                              color: Colors.red,
                            ),
                          ),
                        ),
                      )
                          : Center(
                        child: Image.file(
                          mainImage!,
                          fit: BoxFit.cover,
                          width: MediaQuery.of(context).size.width - 50,
                          height: MediaQuery.of(context).size.width - 100,
                        ),
                      ),
                    ),
                  ),

                  // Video indicator overlay
                  if (isVideoList.isNotEmpty && isVideoList[currentIndex])
                    Positioned(
                      top: 10,
                      right: 10,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.7),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Icon(
                          Icons.videocam,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),

          // Thumbnails list
          Container(
            height: 110,
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: max(4, selectedImages.length + (organizationCollectionImages.length)),
              itemBuilder: (context, index) {
                bool isOnlineImage = index < organizationCollectionImages.length;
                String? imageUrl;
                bool isVideo = false;

                if (isOnlineImage) {
                  imageUrl = organizationCollectionImages[index].imageLink;
                  // Check if this online image has a video thumbnail (video exists)
                  if (organizationCollectionImages[index].videoThumbnail != null &&
                      organizationCollectionImages[index].videoThumbnail!.isNotEmpty) {
                    imageUrl = organizationCollectionImages[index].videoThumbnail;
                    isVideo = true;
                  }
                } else {
                  int localIndex = index - organizationCollectionImages.length;
                  if (localIndex < selectedImages.length) {
                    // For local files, check if videoFiles has a file at this index
                    isVideo = localIndex < videoFiles.length && videoFiles[localIndex] != null;
                  }
                }

                var currentImageUrlCheck = (index >= selectedImages.length + (organizationCollectionImages.length))
                    ? "" : isOnlineImage
                    ? imageUrl : selectedImages[index - organizationCollectionImages.length].path;

                return Row(
                  children: [
                    (index >= selectedImages.length + (organizationCollectionImages.length) ||
                        (currentImageUrlCheck ?? "") == "")
                        ? Padding(
                      padding: const EdgeInsets.all(10),
                      child: emptyView(65, index, context),
                    )
                        : GestureDetector(
                      onTap: () async {
                        // currentIndex = index;
                        print("Index $index and current indec: $currentIndex and isanythingupdated $isAnyThingUpdateForItem");
                        await trySwitchIndex(index);
                      },
                      child: Stack(
                        children: [
                          // Image thumbnail with border
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Container(
                              decoration: BoxDecoration(
                                color: isLightMode ? Colors.white : Colors.black,
                                border: Border.all(
                                  color: mainImage?.path == (isOnlineImage ? File(imageUrl!).path
                                      : selectedImages[index - organizationCollectionImages.length].path)
                                      ? Colors.blueAccent : Colors.transparent,
                                  width: 2,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    spreadRadius: 5,
                                    blurRadius: 7,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(11),
                                child: isOnlineImage
                                    ? subImages(imageUrl, 65)
                                    : subImages(selectedImages[index - organizationCollectionImages.length].path, 65),
                              ),
                            ),
                          ),

                          // Video indicator for thumbnails
                          if (isVideo)
                            Positioned(
                              top: 5,
                              left: 5,
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(0.7),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(
                                  Icons.videocam,
                                  color: Colors.white,
                                  size: 16,
                                ),
                              ),
                            ),

                          Positioned(
                            top: 2,
                            right: 2,
                            child: GestureDetector(
                              onTap: () {
                                if (index != currentIndex) {
                                  showSnackBar(context, 'Switch to item ${index + 1} to delete this media'.tr());
                                  return;
                                }
                                deletePopUp(() {
                                  setState(() {
                                    // Clean up video tracking if deleting a video
                                    if (isVideo) {
                                      if (isOnlineImage) {
                                        // Clear video thumbnail for online video
                                        // organizationCollectionImages[index].videoThumbnail = null;
                                        organizationCollectionImages[index].setVideoThumbnail = "";
                                      } else {
                                        int localIndex = index - organizationCollectionImages.length;
                                        if (localIndex < videoFiles.length) {
                                          videoFiles[localIndex] = null;
                                        }
                                      }
                                    }

                                    // Code to handle the delete action
                                    if (isOnlineImage) {
                                      context.read<CollectionViewBloc>().add(DeleteFilesEvent(organizationCollectionImages[index]));
                                    } else {
                                      int localIndex = index - organizationCollectionImages.length;
                                      if (localIndex < selectedImages.length) {
                                        selectedImages[localIndex] = File(""); // Remove the selected image
                                      }
                                    }

                                    setMainImage();
                                  });
                                });
                                BlocProvider.of<CollectionViewBloc>(context).add(AddFilesEvent(selectedImages));
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Theme.of(context).appBarTheme.backgroundColor,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.remove_circle,
                                  color: Colors.red,
                                  size: 24,
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
  */

  Widget showImages() {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;

    List<Widget> buildItemThumbnails(int itemIdx) {
      final List<Widget> list = [];
      final int onlineCount = organizationCollectionImagesPerItem.length > itemIdx ? organizationCollectionImagesPerItem[itemIdx].length : 0;
      final int localCount = selectedImagesPerItem.length > itemIdx ? selectedImagesPerItem[itemIdx].length : 0;

      // 1. Online images
      for (int imgIdx = 0; imgIdx < onlineCount; imgIdx++) {
        final img = organizationCollectionImagesPerItem[itemIdx][imgIdx];
        final String? imageUrl = img.videoThumbnail?.isNotEmpty == true ? img.videoThumbnail : img.imageLink;
        final bool isImgVideo = img.videoThumbnail?.isNotEmpty == true;
        final int globalImgIdx = imgIdx;

        list.add(
          GestureDetector(
            onTap: () async {
              if (await trySwitchIndex(itemIdx)) {
                setState(() {
                  selectedImageIndex = globalImgIdx;
                  setMainImage();
                });
              }
            },
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.all(6),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isLightMode ? Colors.white : Colors.black,
                      border: Border.all(
                        color: (currentIndex == itemIdx && selectedImageIndex == globalImgIdx)
                            ? Colors.blueAccent : Colors.transparent,
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.3),
                          spreadRadius: 2,
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: subImages(imageUrl, 55),
                    ),
                  ),
                ),
                if (isImgVideo)
                  Positioned(
                    top: 2,
                    left: 2,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.videocam,
                        color: Colors.white,
                        size: 12,
                      ),
                    ),
                  ),
                // Delete button
                Positioned(
                  top: 0,
                  right: 0,
                  child: GestureDetector(
                    onTap: () {
                      if (itemIdx != currentIndex) {
                        showSnackBar(context, 'Switch to item ${itemIdx + 1} to delete this media'.tr());
                        return;
                      }
                      deletePopUp(() {
                        setState(() {
                          // Remove image from organizationCollectionImagesPerItem
                          context.read<CollectionViewBloc>().add(
                            DeleteSetOfItemsFilesEvent(
                              organizationCollectionImagesPerItem[itemIdx][imgIdx],
                              collectionId: context.read<CollectionViewBloc>().collectionDataItems[itemIdx]?.id ?? 0,
                            ),
                          );
                          organizationCollectionImagesPerItem[itemIdx].removeAt(imgIdx);
                          selectedImageIndex = 0;
                          setMainImage();
                        });
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Theme.of(context).appBarTheme.backgroundColor,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.remove_circle,
                        color: Colors.red,
                        size: 18,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }

      // 2. Local images
      for (int imgIdx = 0; imgIdx < localCount; imgIdx++) {
        final media = selectedImagesPerItem[itemIdx][imgIdx];
        final bool isImgVideo = media.isVideo;
        final int globalImgIdx = onlineCount + imgIdx;

        list.add(
          GestureDetector(
            onTap: () async {
              if (await trySwitchIndex(itemIdx)) {
                setState(() {
                  selectedImageIndex = globalImgIdx;
                  setMainImage();
                });
              }
            },
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.all(6),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isLightMode ? Colors.white : Colors.black,
                      border: Border.all(
                        color: (currentIndex == itemIdx && selectedImageIndex == globalImgIdx)
                            ? Colors.blueAccent : Colors.transparent,
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.3),
                          spreadRadius: 2,
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: subImages(media.displayFile.path, 55),
                    ),
                  ),
                ),
                if (isImgVideo)
                  Positioned(
                    top: 2,
                    left: 2,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.videocam,
                        color: Colors.white,
                        size: 12,
                      ),
                    ),
                  ),
                // Delete button
                Positioned(
                  top: 0,
                  right: 0,
                  child: GestureDetector(
                    onTap: () {
                      if (itemIdx != currentIndex) {
                        showSnackBar(context, 'Switch to item ${itemIdx + 1} to delete this media'.tr());
                        return;
                      }
                      deletePopUp(() {
                        setState(() {
                          selectedImagesPerItem[itemIdx].removeAt(imgIdx);
                          selectedImageIndex = 0;
                          context.read<CollectionViewBloc>().add(AddFilesEvent(selectedImagesPerItem[itemIdx]));
                          setMainImage();
                        });
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Theme.of(context).appBarTheme.backgroundColor,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.remove_circle,
                        color: Colors.red,
                        size: 18,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }

      // 3. Add button (plus button) using emptyView
      list.add(
        Padding(
          padding: const EdgeInsets.all(6),
          child: emptyView(55, itemIdx, context),
        ),
      );

      return list;
    }

    return SizedBox(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          // Main image display
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
            child: Container(
              width: MediaQuery.of(context).size.width - 50,
              height: MediaQuery.of(context).size.width - 100,
              decoration: BoxDecoration(
                color: isLightMode ? Colors.white : Colors.black,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 5,
                    blurRadius: 7,
                    offset: const Offset(0, 3),
                  ),
                ],
                borderRadius: BorderRadius.circular(15),
              ),
              child: Stack(
                children: [
                  Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: (mainImage == null ||
                          (mainImage?.path.isEmpty ?? true))
                          ? const Center(
                        child: Icon(
                          Icons.image,
                          size: 80,
                        ),
                      )
                          : (isOnlineUrl(mainImage?.path ?? ""))
                          ? Center(
                        child: Image.network(
                          mainImage?.path ?? "",
                          fit: BoxFit.cover,
                          width: MediaQuery.of(context).size.width - 50,
                          height: MediaQuery.of(context).size.width - 100,
                          errorBuilder: (context, error, stackTrace) => Center(
                            child: Icon(
                              Icons.error,
                              size: (MediaQuery.of(context).size.width - 50) / 3,
                              color: Colors.red,
                            ),
                          ),
                        ),
                      )
                          : Center(
                        child: Image.file(
                          mainImage!,
                          fit: BoxFit.cover,
                          width: MediaQuery.of(context).size.width - 50,
                          height: MediaQuery.of(context).size.width - 100,
                        ),
                      ),
                    ),
                  ),

                  // Video indicator overlay
                  if (isVideo)
                    Positioned(
                      top: 10,
                      right: 10,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.7),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Icon(
                          Icons.videocam,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),

          // Grouped Thumbnails list
          Container(
            height: 110,
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: context.read<CollectionViewBloc>().itemCount,
              itemBuilder: (context, index) {
                final bool isFocused = currentIndex == index;
                return Opacity(
                  opacity: isFocused ? 1.0 : 0.4,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: isFocused
                              ? Theme.of(context).colorScheme.primary
                              : Colors.grey.withOpacity(0.3),
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: buildItemThumbnails(index),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
  // Widget showImages() {
  //   final bool isLightMode = Theme.of(context).brightness == Brightness.light;
  //   final bool isLoading = context.watch<CollectionViewBloc>().state is CollectionViewPopupLoading;
  //
  //   return Skeletonizer(
  //     enabled: isLoading,
  //     effect: ShimmerEffect(
  //       baseColor: isLightMode ? Colors.grey[300]! : Colors.grey[800]!,
  //       highlightColor: isLightMode ? Colors.grey[100]! : Colors.grey[600]!,
  //       duration: const Duration(seconds: 1),
  //     ),
  //     child: SizedBox(
  //       child: Column(
  //         mainAxisAlignment: MainAxisAlignment.start,
  //         children: [
  //           // Main image display
  //           Padding(
  //             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
  //             child: Container(
  //               width: MediaQuery.of(context).size.width - 50,
  //               height: MediaQuery.of(context).size.width - 100,
  //               decoration: BoxDecoration(
  //                 color: isLightMode ? Colors.white : Colors.black,
  //                 boxShadow: [
  //                   BoxShadow(
  //                     color: Colors.grey.withOpacity(0.5),
  //                     spreadRadius: 5,
  //                     blurRadius: 7,
  //                     offset: const Offset(0, 3),
  //                   ),
  //                 ],
  //                 borderRadius: BorderRadius.circular(15),
  //               ),
  //               child: Stack(
  //                 children: [
  //                   Center(
  //                     child: ClipRRect(
  //                       borderRadius: BorderRadius.circular(15),
  //                       child: isLoading
  //                           ? Container(
  //                         color: isLightMode ? Colors.grey[200] : Colors.grey[800],
  //                       )
  //                           : (mainImage == null || (mainImage?.path.isEmpty ?? true))
  //                           ? const Center(
  //                         child: Icon(
  //                           Icons.image,
  //                           size: 80,
  //                         ),
  //                       )
  //                           : (isOnlineUrl(mainImage?.path ?? ""))
  //                           ? Center(
  //                         child: Image.network(
  //                           mainImage?.path ?? "",
  //                           fit: BoxFit.cover,
  //                           width: MediaQuery.of(context).size.width - 50,
  //                           height: MediaQuery.of(context).size.width - 100,
  //                           errorBuilder: (context, error, stackTrace) => Center(
  //                             child: Icon(
  //                               Icons.error,
  //                               size: (MediaQuery.of(context).size.width - 50) / 3,
  //                               color: Colors.red,
  //                             ),
  //                           ),
  //                           loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
  //                             if (loadingProgress == null) return child;
  //                             return Container(
  //                               color: isLightMode ? Colors.grey[200] : Colors.grey[800],
  //                               child: Center(
  //                                 child: CircularProgressIndicator(
  //                                   value: loadingProgress.expectedTotalBytes != null
  //                                       ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
  //                                       : null,
  //                                 ),
  //                               ),
  //                             );
  //                           },
  //                         ),
  //                       )
  //                           : Center(
  //                         child: Image.file(
  //                           mainImage!,
  //                           fit: BoxFit.cover,
  //                           width: MediaQuery.of(context).size.width - 50,
  //                           height: MediaQuery.of(context).size.width - 100,
  //                         ),
  //                       ),
  //                     ),
  //                   ),
  //
  //                   // Video indicator overlay
  //                   if (!isLoading && isVideoList.isNotEmpty && isVideoList[currentIndex])
  //                     Positioned(
  //                       top: 10,
  //                       right: 10,
  //                       child: Container(
  //                         padding: const EdgeInsets.all(6),
  //                         decoration: BoxDecoration(
  //                           color: Colors.black.withOpacity(0.7),
  //                           borderRadius: BorderRadius.circular(20),
  //                         ),
  //                         child: const Icon(
  //                           Icons.videocam,
  //                           color: Colors.white,
  //                           size: 24,
  //                         ),
  //                       ),
  //                     ),
  //                 ],
  //               ),
  //             ),
  //           ),
  //
  //           // Thumbnails list
  //           Container(
  //             height: 110,
  //             padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
  //             child: ListView.builder(
  //               scrollDirection: Axis.horizontal,
  //               itemCount: isLoading ? 4 : max(4, selectedImages.length + (organizationCollectionImages.length)),
  //               itemBuilder: (context, index) {
  //                 if (isLoading) {
  //                   return Padding(
  //                     padding: const EdgeInsets.all(10),
  //                     child: Skeleton.replace(
  //                       width: 65,
  //                       height: 65,
  //                       child: Container(
  //                         decoration: BoxDecoration(
  //                           borderRadius: BorderRadius.circular(12),
  //                           color: isLightMode ? Colors.white : Colors.black,
  //                         ),
  //                       ),
  //                     ),
  //                   );
  //                 }
  //
  //                 bool isOnlineImage = index < organizationCollectionImages.length;
  //                 String? imageUrl;
  //                 bool isVideo = false;
  //
  //                 if (isOnlineImage) {
  //                   imageUrl = organizationCollectionImages[index].imageLink;
  //                   // Check if this online image has a video thumbnail (video exists)
  //                   if (organizationCollectionImages[index].videoThumbnail != null &&
  //                       organizationCollectionImages[index].videoThumbnail!.isNotEmpty) {
  //                     imageUrl = organizationCollectionImages[index].videoThumbnail;
  //                     isVideo = true;
  //                   }
  //                 } else {
  //                   int localIndex = index - organizationCollectionImages.length;
  //                   if (localIndex < selectedImages.length) {
  //                     // For local files, check if videoFiles has a file at this index
  //                     isVideo = localIndex < videoFiles.length && videoFiles[localIndex] != null;
  //                   }
  //                 }
  //
  //                 var currentImageUrlCheck = (index >= selectedImages.length + (organizationCollectionImages.length))
  //                     ? "" : isOnlineImage
  //                     ? imageUrl : selectedImages[index - organizationCollectionImages.length].path;
  //
  //                 return Row(
  //                   children: [
  //                     (index >= selectedImages.length + (organizationCollectionImages.length) ||
  //                         (currentImageUrlCheck ?? "") == "")
  //                         ? Padding(
  //                       padding: const EdgeInsets.all(10),
  //                       child: emptyView(65, index, context),
  //                     )
  //                         : GestureDetector(
  //                       onTap: () async {
  //                         // currentIndex = index;
  //                         print("Index $index and current indec: $currentIndex and isanythingupdated $isAnyThingUpdateForItem");
  //                         await trySwitchIndex(index);
  //                       },
  //                       child: Stack(
  //                         children: [
  //                           // Image thumbnail with border
  //                           Padding(
  //                             padding: const EdgeInsets.all(10),
  //                             child: Container(
  //                               decoration: BoxDecoration(
  //                                 color: isLightMode ? Colors.white : Colors.black,
  //                                 border: Border.all(
  //                                   color: mainImage?.path == (isOnlineImage ? File(imageUrl!).path
  //                                       : selectedImages[index - organizationCollectionImages.length].path)
  //                                       ? Colors.blueAccent : Colors.transparent,
  //                                   width: 2,
  //                                 ),
  //                                 boxShadow: [
  //                                   BoxShadow(
  //                                     color: Colors.grey.withOpacity(0.5),
  //                                     spreadRadius: 5,
  //                                     blurRadius: 7,
  //                                     offset: const Offset(0, 3),
  //                                   ),
  //                                 ],
  //                                 borderRadius: BorderRadius.circular(12),
  //                               ),
  //                               child: ClipRRect(
  //                                 borderRadius: BorderRadius.circular(11),
  //                                 child: isOnlineImage
  //                                     ? subImagesWithLoading(imageUrl, 65, isLightMode)
  //                                     : subImages(selectedImages[index - organizationCollectionImages.length].path, 65),
  //                               ),
  //                             ),
  //                           ),
  //
  //                           // Video indicator for thumbnails
  //                           if (isVideo)
  //                             Positioned(
  //                               top: 5,
  //                               left: 5,
  //                               child: Container(
  //                                 padding: const EdgeInsets.all(4),
  //                                 decoration: BoxDecoration(
  //                                   color: Colors.black.withOpacity(0.7),
  //                                   borderRadius: BorderRadius.circular(12),
  //                                 ),
  //                                 child: const Icon(
  //                                   Icons.videocam,
  //                                   color: Colors.white,
  //                                   size: 16,
  //                                 ),
  //                               ),
  //                             ),
  //
  //                           Positioned(
  //                             top: 2,
  //                             right: 2,
  //                             child: GestureDetector(
  //                               onTap: () {
  //                                 if (index != currentIndex) {
  //                                   showSnackBar(context, 'Switch to item ${index + 1} to delete this media'.tr());
  //                                   return;
  //                                 }
  //                                 deletePopUp(() {
  //                                   setState(() {
  //                                     // Clean up video tracking if deleting a video
  //                                     if (isVideo) {
  //                                       if (isOnlineImage) {
  //                                         // Clear video thumbnail for online video
  //                                         // organizationCollectionImages[index].videoThumbnail = null;
  //                                         organizationCollectionImages[index].setVideoThumbnail = "";
  //                                       } else {
  //                                         int localIndex = index - organizationCollectionImages.length;
  //                                         if (localIndex < videoFiles.length) {
  //                                           videoFiles[localIndex] = null;
  //                                         }
  //                                       }
  //                                     }
  //
  //                                     // Code to handle the delete action
  //                                     if (isOnlineImage) {
  //                                       context.read<CollectionViewBloc>().add(DeleteFilesEvent(organizationCollectionImages[index]));
  //                                     } else {
  //                                       int localIndex = index - organizationCollectionImages.length;
  //                                       if (localIndex < selectedImages.length) {
  //                                         selectedImages[localIndex] = File(""); // Remove the selected image
  //                                       }
  //                                     }
  //
  //                                     setMainImage();
  //                                   });
  //                                 });
  //                                 BlocProvider.of<CollectionViewBloc>(context).add(AddFilesEvent(selectedImages));
  //                               },
  //                               child: Container(
  //                                 decoration: BoxDecoration(
  //                                   color: Theme.of(context).appBarTheme.backgroundColor,
  //                                   shape: BoxShape.circle,
  //                                 ),
  //                                 child: const Icon(
  //                                   Icons.remove_circle,
  //                                   color: Colors.red,
  //                                   size: 24,
  //                                 ),
  //                               ),
  //                             ),
  //                           )
  //                         ],
  //                       ),
  //                     ),
  //                   ],
  //                 );
  //               },
  //             ),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

// Helper function for images with loading state
  Widget subImagesWithLoading(String? imageUrl, double size, bool isLightMode) {
    return (isOnlineUrl(imageUrl ?? ""))
        ? Image.network(
      imageUrl ?? "",
      fit: BoxFit.cover,
      width: size,
      height: size,
      errorBuilder: (BuildContext context, Object exception, StackTrace? stackTrace) {
        return Container(
          color: isLightMode ? Colors.grey[200] : Colors.grey[800],
          child: const Icon(Icons.error, size: 20),
        );
      },
      loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
        if (loadingProgress == null) return child;
        return Container(
          color: isLightMode ? Colors.grey[200] : Colors.grey[800],
          child: Center(
            child: CircularProgressIndicator(
              value: loadingProgress.expectedTotalBytes != null
                  ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                  : null,
              strokeWidth: 2,
            ),
          ),
        );
      },
    )
        : Image.file(
      File(imageUrl ?? ""),
      fit: BoxFit.cover,
      width: size,
      height: size,
    );
  }

// Helper function to check if URL is online
  bool isOnlineUrl(String url) {
    return url.startsWith('http://') || url.startsWith('https://');
  }
  subImages(String? imageUrl, double size) {
    return (isOnlineUrl(imageUrl ?? ""))
        ? Image.network(
      imageUrl ?? "",
      fit: BoxFit.cover,
      width: size,
      height: size,
      errorBuilder: (BuildContext context, Object exception,
          StackTrace? stackTrace) {
        return Text('Error'.tr());
      },
    )
        : Image.file(
      File(imageUrl ?? ""),
      fit: BoxFit.cover,
      width: size,
      height: size,
    );
  }


  Widget emptyView(double size, int index, BuildContext mainContext) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;
    return SizedBox(
      height: size,
      width: size,
      child: Container(
        decoration: BoxDecoration(
          color: isLightMode ? Colors.white : Colors.black, // Background color
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5), // Shadow color
              spreadRadius: 5, // Spread radius
              blurRadius: 7, // Blur radius
              offset: const Offset(0, 3), // Offset in x and y direction
            ),
          ],
          borderRadius: BorderRadius.circular(12), // Rounded corners
        ),
        child: Center(
          child: IconButton(
            icon: const Icon(Icons.add_photo_alternate), // Custom icon
            iconSize: size * 0.5,
            onPressed: () async {
              if (await trySwitchIndex(index)) {
                _showActionSheet(context);
              }
            },
          ),
        ),
      ),
    );
  }

  setEditData() {
    isInitializing = true;
    var organizationChildCollection = (context.read<CollectionViewBloc>().editItem?.organizationChildCollection == null ||
        (context.read<CollectionViewBloc>().editItem?.organizationChildCollection?.isEmpty ?? false))
        ? [context.read<CollectionViewBloc>().editItem] : context.read<CollectionViewBloc>().editItem?.organizationChildCollection;

    context.read<CollectionViewBloc>().collectionDataItems = organizationChildCollection!;

    for (var i = 0; i < context.read<CollectionViewBloc>().collectionDataItems.length; i++) {
      context.read<CollectionViewBloc>().collectionDataItems[i]?.setOrganizationCollectionId = context.read<CollectionViewBloc>().organizationCollectionId;
    }

    for (var editIndex = 0; editIndex < (organizationChildCollection.length ?? 0); editIndex++) {
      var editItem = organizationChildCollection[editIndex];
      if (editItem != null) {
        currentIndex = editIndex;
        isEditMode = true;
        final DateFormat formatter = DateFormat("dd MMM yyyy");
        DateTime collectionDate = editItem.collectionDate != null &&
            editItem.collectionDate!.isNotEmpty
            ? DateTime.parse(editItem.collectionDate!)
            : DateTime.now();
        selectedDate[editIndex] = collectionDate;
        // isVideoList[editIndex] = editItem.isVideo ?? false;

        //Media
        // if ((editItem.organizationCollectionImages?.isNotEmpty ?? false) && editItem.organizationCollectionImages?.first != null) {
        //   organizationCollectionImages.add(editItem.organizationCollectionImages!.first);
        // }
        if (editItem.organizationCollectionImages != null) {
          organizationCollectionImagesPerItem[editIndex].addAll(editItem.organizationCollectionImages!);
        }

        if ((editItem.organizationCollectionObjects?.isNotEmpty ?? false) && editItem.organizationCollectionObjects?.first != null) {
          organizationCollectionObjects[editIndex] = editItem.organizationCollectionObjects?.first ?? OrganizationCollectionImages();
        }

        threeDimensionController[editIndex].text = ((organizationCollectionObjects[editIndex].imageLink ?? "") == "") ? "" : "1 File";
        barcodeChange(editItem.organizationCollectionBarcodes);

        organizationCollectionDocuments[editIndex] = editItem.organizationCollectionDocuments ?? [];
        attachmentController[editIndex].text = editItem.organizationCollectionDocuments!.isEmpty && selectedAttachments[editIndex].isEmpty ? ""
            : "${editItem.organizationCollectionDocuments!.length + selectedAttachments[editIndex].length} ${"attachment_header".tr()}";

        //Registration
        nameController[editIndex].text = editItem.name ?? "";
        acquisitionChange(editItem.acquisition);
        identifierController[editIndex].text = editItem.identifier ?? "";
        sourceChange(editItem.sourceOrganization);
        dateController[editIndex].text = formatter.format(selectedDate[editIndex]);
        descriptionController[editIndex].text = editItem.description ?? "";
        ownerChange(editItem.owner);
        registerNoteController[editIndex].text = editItem.collectionNotes ?? "";

        // Dimensions
        heightController[editIndex].text = editItem.collectionHeight.toString();
        commonValue = editItem.collectionHeightDimension ?? "";
        widthController[editIndex].text = editItem.collectionWidth.toString();
        commonValue = editItem.collectionWidthDimension ?? "";
        lengthController[editIndex].text = editItem.collectionLength.toString();
        commonValue = editItem.collectionLengthDimension ?? "";
        dimensionNoteController[editIndex].text = editItem.dimensionNotes ?? "";
        weightDimensionController[editIndex].text = editItem.weightUnit ?? "KG";
        print("Weight Unit---${editItem.weightUnit}");
        //Item Deatils
        creatorController[editIndex].text = editItem.itemCreator ?? "";
        itemTitleController[editIndex].text = editItem.itemTitle ?? "";
        dateCreatedController[editIndex].text = editItem.itemDateCreated != null && editItem.itemDateCreated!.isNotEmpty
            ? formatter.format(DateTime.parse(editItem.itemDateCreated!)) : "";
        placeOfOriginController[editIndex].text = editItem.itemPlaceOfOrigin ?? "";
        weightController[editIndex].text = editItem.itemWeight ?? "";
        weightDimensionController[editIndex].text = editItem.weightUnit ?? "";
        materialsController[editIndex].text = editItem.itemMaterials ?? "";
        itemDetailsNotesController[editIndex].text = editItem.itemDetailNotes ?? "";
        // Collection Detail
        if (editItem.organizationSubcollection == null) {
          print("add sub collection");
          subCollectionChange(context.read<CollectionViewBloc>().selectSubCollectionItem[0]);
        } else {
          subCollectionChange(editItem.organizationSubcollection);
        }
        categoryChange(editItem.organizationCollectionCategory);
        conditionChange(editItem.condition);
        locationChange(editItem.organizationLocation);
        collectionDetailsNoteController[editIndex].text = editItem.collectionDetailNotes ?? "";

        moveThisItemsSource[editIndex] = editItem.moveTo;
        moveThisItemsInOut[editIndex] = editItem.itemStatusType;
        weightDimensionController[editIndex].text = editItem.weightUnit ?? "KG";
      } else {
        print("add subcollection");
        subCollectionController[currentIndex].text = context.read<CollectionViewBloc>().selectSubCollectionItem[0]?.subcollection ?? "";
      }
    }
    currentIndex = 0;
    selectedImageIndex = 0;
    setMainImage();
    
    // mediaController.text = selectedImages.isEmpty && organizationCollectionImages.isEmpty ? ""
    //     : "${selectedImages.where((item) => item.path.isNotEmpty).length + (organizationCollectionImages.where((item) => item.imageLink?.isNotEmpty ?? true)).length} images";
    mediaController.text = (selectedImagesPerItem[currentIndex].isEmpty && organizationCollectionImagesPerItem[currentIndex].isEmpty) ? ""
        : "${selectedImagesPerItem[currentIndex].where((item) => item.displayFile.path.isNotEmpty).length + (organizationCollectionImagesPerItem[currentIndex].where((item) => item.imageLink?.isNotEmpty ?? true)).length} images";
    isAnyThingUpdate = false;
    isAnyThingUpdateForItem = false;
    context.read<BottomNavigationBloc>().isPageCollectionAddEdit = false;
    isInitializing = false;
  }

// Function to show CupertinoActionSheet
  void _showActionSheet(BuildContext context) {
    // var itemCount = context.read<CollectionViewBloc>().itemCount;
    // if ((selectedImages.where((item) => item.path.isNotEmpty).length + (organizationCollectionImages.where((item) => item.imageLink?.isNotEmpty ?? true)).length) >= itemCount) {
    //   showSnackBar(context, 'validation_msg_you_upload_media_item_count_limit'.tr());
    //   return;
    // }
    // var remainLimit = itemCount - (selectedImages.where((item) => item.path.isNotEmpty).length + (organizationCollectionImages.where((item) => item.imageLink?.isNotEmpty ?? true)).length);

    int currentMediaCount = selectedImagesPerItem[currentIndex].length + organizationCollectionImagesPerItem[currentIndex].length;
    // if (currentMediaCount >= 10) {
    //   showSnackBar(context, 'validation_msg_you_upload_media_item_count_limit'.tr());
    //   return;
    // }
    // int remainLimit = 10 - currentMediaCount;
    if (currentMediaCount >= 4) {
      showSnackBar(context, 'validation_msg_you_upload_media_item_count_limit'.tr());
      return;
    }
    int remainLimit = 4 - currentMediaCount;

    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) => CupertinoActionSheet(
        title: Text('alt_dlg_select_option'.tr()),
        actions: <CupertinoActionSheetAction>[
          CupertinoActionSheetAction(
            onPressed: () {
              Navigator.pop(context);
              // _pickFromGallery(limit: remainLimit);
              // _pickFromGallery();
              _pickFromGallery(limit: remainLimit);
            },
            child: Text('alt_dlg_photo_library'.tr()),
          ),
          CupertinoActionSheetAction(
            onPressed: () {
              Navigator.pop(context);
              _pickFromCamera();
            },
            child: Text('alt_dlg_take_a_photo'.tr()),
          ),

          CupertinoActionSheetAction(
            onPressed: () {
              Navigator.pop(context);
              _pickVideoFromCamera();
            },
            child: Text('alt_dlg_take_a_video'.tr()),
          ),
          CupertinoActionSheetAction(
            onPressed: () {
              Navigator.pop(context);
              _pickVideoFile();
            },
            child: Text('alt_dlg_video_library'.tr()),
          ),
          CupertinoActionSheetAction(
            onPressed: () {
              Navigator.pop(context);
              _pickFile();
            },
            child: Text('alt_dlg_select_file'.tr()),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          isDefaultAction: true,
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text('cancel'.tr()),
        ),
      ),
    );
  }

  // Future<void> _pickFromGallery() async {
  //   final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
  //   if (pickedFile == null) return;
  // 
  // 
  //   print("pickedFile.path----- ${ pickedFile.path}");
  //   final compressedFile = await compressImage(filePath: pickedFile.path);
  // 
  //   selectedNewImageAdd(compressedFile);
  //   isAnyThingUpdate = true;
  //   isAnyThingUpdateForItem = true;
  //   context.read<BottomNavigationBloc>().isPageCollectionAddEdit = true;
  // 
  //   if (mounted) {
  //     setState(() {});
  //     context.read<CollectionViewBloc>().add(AddFilesEvent(selectedImages));
  //     setMainImage();
  //   }
  // }
  // 
  // // Function to take a photo using the camera
  // Future<void> _pickFromCamera() async {
  //   final pickedFile = await _picker.pickImage(source: ImageSource.camera);
  //   // await _picker.pickVideo(source: ImageSource.camera,maxDuration: const Duration(seconds: 10));
  // 
  //   if (pickedFile != null) {
  //     File image = File(pickedFile.path);
  //     File compressedImage = await compressImage(filePath: image.path);
  //     isAnyThingUpdate = true;
  //     isAnyThingUpdateForItem = true;
  //     isVideoList[currentIndex] = false;
  //     videoFiles[currentIndex] = null;
  //     context.read<BottomNavigationBloc>().isPageCollectionAddEdit = true;
  //     if (mounted) {
  //       setState(() {});
  // 
  //       selectedNewImageAdd(compressedImage);
  //       context.read<CollectionViewBloc>().add(AddFilesEvent(selectedImages));
  //       // }
  // 
  //       setMainImage();
  //     }
  //   }
  // }
  // 
  // Future<void> _pickVideoFromCamera() async {
  //   final pickedFile = await _picker.pickVideo(
  //     source: ImageSource.camera,
  //     maxDuration: const Duration(seconds: 10), // limit video length to 10 sec
  //   );
  // 
  //   if (pickedFile != null) {
  //     File video = File(pickedFile.path);
  //     File? thumbnail = await generateVideoThumbnail(video);
  // 
  //     isAnyThingUpdate = true;
  //     isAnyThingUpdateForItem = true;
  //     context.read<BottomNavigationBloc>().isPageCollectionAddEdit = true;
  // 
  //     if (mounted) {
  //       setState(() {});
  //       // Save thumbnail for displaying in UI
  //       isVideoList[currentIndex] = true;
  //       print("current index at time of video : ${currentIndex}");
  //       videoFiles[currentIndex] = video;
  //       isAnyThingUpdateForItem = true;
  //       print(video);
  //       print("video files ${videoFiles}");
  //       if (thumbnail != null) {
  //         selectedNewImageAdd(thumbnail);
  //         context.read<CollectionViewBloc>().currentThumbnail = thumbnail;
  //       }
  //       context.read<CollectionViewBloc>().add(AddFilesEvent(selectedImages));
  // 
  //       setMainImage();
  //     }
  //   }
  // }

  // Future<void> _pickFromGallery() async {
  //   final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
  //   if (pickedFile == null) return;
  // 
  //   print("pickedFile.path----- ${ pickedFile.path}");
  //   final compressedFile = await compressImage(filePath: pickedFile.path);
  // 
  //   selectedNewImageAdd(compressedFile);
  //   isAnyThingUpdate = true;
  //   isAnyThingUpdateForItem = true;
  //   context.read<BottomNavigationBloc>().isPageCollectionAddEdit = true;
  // 
  //   if (mounted) {
  //     setState(() {});
  //     context.read<CollectionViewBloc>().add(AddFilesEvent(selectedImagesPerItem[currentIndex]));
  //     setMainImage();
  //   }
  // }
  Future<void> _pickFromGallery({int? limit}) async {
    List<XFile>? pickedFiles;
    if (limit != null && limit > 1) {
      pickedFiles = await _picker.pickMultiImage(limit: limit);
    } else {
      final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        pickedFiles = [pickedFile];
      }
    }
    if (pickedFiles == null || pickedFiles.isEmpty) return;

    for (var pickedFile in pickedFiles) {
      print("pickedFile.path----- ${ pickedFile.path}");
      final compressedFile = await compressImage(filePath: pickedFile.path);
      selectedNewImageAdd(compressedFile);
    }

    isAnyThingUpdate = true;
    isAnyThingUpdateForItem = true;
    context.read<BottomNavigationBloc>().isPageCollectionAddEdit = true;

    if (mounted) {
      setState(() {});
      context.read<CollectionViewBloc>().add(AddFilesEvent(selectedImagesPerItem[currentIndex]));
      setMainImage();
    }
  }

  // Function to take a photo using the camera
  Future<void> _pickFromCamera() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.camera);

    if (pickedFile != null) {
      File image = File(pickedFile.path);
      File compressedImage = await compressImage(filePath: image.path);
      isAnyThingUpdate = true;
      isAnyThingUpdateForItem = true;
      context.read<BottomNavigationBloc>().isPageCollectionAddEdit = true;
      if (mounted) {
        setState(() {});

        selectedNewImageAdd(compressedImage);
        context.read<CollectionViewBloc>().add(AddFilesEvent(selectedImagesPerItem[currentIndex]));

        setMainImage();
      }
    }
  }

  Future<void> _pickVideoFromCamera() async {
    final pickedFile = await _picker.pickVideo(
      source: ImageSource.camera,
      maxDuration: const Duration(seconds: 10), // limit video length to 10 sec
    );

    if (pickedFile != null) {
      File video = File(pickedFile.path);
      File? thumbnail = await generateVideoThumbnail(video);

      isAnyThingUpdate = true;
      isAnyThingUpdateForItem = true;
      context.read<BottomNavigationBloc>().isPageCollectionAddEdit = true;

      if (mounted) {
        setState(() {});
        isAnyThingUpdateForItem = true;
        print(video);
        if (thumbnail != null) {
          selectedNewImageAdd(thumbnail, isVideo: true, rawVideoFile: video);
          context.read<CollectionViewBloc>().currentThumbnail = thumbnail;
        }
        context.read<CollectionViewBloc>().add(AddFilesEvent(selectedImagesPerItem[currentIndex]));

        setMainImage();
      }
    }
  }

  Future<File?> generateVideoThumbnail(File videoFile) async {
    try {
      final tempDir = await getTemporaryDirectory();
      final file = await VideoThumbnail.thumbnailFile(
        video: videoFile.path,
        thumbnailPath: tempDir.path,
        maxHeight: 400,
        quality: 75,
      );
      if (file != null) {
        return File(file.path);
      }

      return null;

    } catch (e) {
      debugPrint("Thumbnail generation error: $e");
    }
    return null;
  }

  Future<File> compressImage({
    required String filePath,
    int maxFileSizeMB = 2,
    int initialQuality = 90,
  }) async {
    File file = File(filePath);


    // ✅ Skip compression if file is GIF
    final extension = path.extension(filePath).toLowerCase();
    if (extension == '.gif') {
      debugPrint('Skipping compression for GIF file: $filePath');
      return file;
    }

    // Start compression with initial quality
    int quality = initialQuality;
    File? compressedFile = file;


    // Create a temporary file path for the compressed image with a unique name
    final dir = await getTemporaryDirectory();
    final timestamp = DateTime.now().millisecondsSinceEpoch; // Unique timestamp
    final randomString = Random().nextInt(10000); // Optional randomness
    final targetPath = path.join(dir.absolute.path, "temp_compressed_$timestamp$randomString.jpg");

    // Compress until the file is less than the max file size or quality is too low
    while (compressedFile!.lengthSync() > maxFileSizeMB * 1024 * 1024 && quality > 0) {
      compressedFile = File((await FlutterImageCompress.compressAndGetFile(
        file.path,
        targetPath,
        quality: quality,
      ))!.path);
      // Decrease quality for next attempt if needed
      quality -= 10;
    }
    return compressedFile;
  }

  Future<void> _submitCollection() async {
    // if (mainImage != null && mainImage!.path.isEmpty) {
    //   showSnackBar(context, "validation_select_image".tr());
    //   return;
    // }
    // if (selectedImages.length > currentIndex &&
    //     selectedImages[currentIndex].path.isEmpty) {
    //   showSnackBar(context, "validation_select_image".tr());
    //   return;
    // }
    if (selectedImagesPerItem[currentIndex].isEmpty && organizationCollectionImagesPerItem[currentIndex].isEmpty) {
      showSnackBar(context, "validation_select_image".tr());
      return;
    }
    if ((selectedAttachments[currentIndex].length +
        organizationCollectionDocuments[currentIndex].length) > 10) {
      showSnackBar(context, "you_can_select_up_to_attachment_only".tr());
      return;
    }
    if (_formKey.currentState!.validate()) {
      EasyLoading.show(status: 'Saving...'.tr());
      try {
        List<File> allFiles = [];
        // if (isVideoList.isNotEmpty && isVideoList[currentIndex] && videoFiles[currentIndex] != null) {
        //   allFiles.add(videoFiles[currentIndex]!);
        // }
        // // Add image files only if it's NOT a video
        // else {
        //   if (mainImage != null && (!isOnlineUrl(mainImage?.path ?? ""))) {
        //     allFiles.add(mainImage!);
        //   }
        // }
        for (int i = 0; i < selectedImagesPerItem[currentIndex].length; i++) {
          var mediaItem = selectedImagesPerItem[currentIndex][i];
          if (mediaItem.isVideo && mediaItem.rawVideoFile != null) {
            allFiles.add(mediaItem.rawVideoFile!);
          } else {
            allFiles.add(mediaItem.displayFile);
          }
        }
        allFiles.addAll(selectedAttachments[currentIndex]);
        bool isCurrentItemVideo = false;
        if (currentIndex < selectedImagesPerItem.length) {
          for (var media in selectedImagesPerItem[currentIndex]) {
            if (media.isVideo) {
              isCurrentItemVideo = true;
              break;
            }
          }
        }
        if (currentIndex < organizationCollectionImagesPerItem.length) {
          for (var img in organizationCollectionImagesPerItem[currentIndex]) {
            if (img.videoThumbnail?.isNotEmpty == true) {
              isCurrentItemVideo = true;
              break;
            }
          }
        }

        var param = CreateCollectionParams(
            name: nameController[currentIndex].text,
            organizationCollectionCategoryId: context.read<CollectionViewBloc>().selectedCategoryData[currentIndex]!.id?.toInt() ?? 0,
            organizationSubcollectionId: context.read<CollectionViewBloc>().selectSubCollectionItem[currentIndex]!.id?.toInt() ?? 0,
            collectionDate: DateUtil.formatDateToISO(selectedDate[currentIndex]),
            description: descriptionController[currentIndex].text,
            collectionNote: registerNoteController[currentIndex].text,
            conditionId: context.read<CollectionViewBloc>().selectedConditionData[currentIndex]!.id?.toString() ?? "",
            organizationLocationId: context.read<CollectionViewBloc>().locationSelectedItem[currentIndex]!.id?.toInt() ?? 0,
            notes: registerNoteController[currentIndex].text,
            itemSource: context.read<CollectionViewBloc>().sourceSelectedItem[currentIndex]!.firstName ?? "",
            object3dFileLink: organizationCollectionObjects[currentIndex].imageLink ?? "",
            barcodeLink: barcodeData[currentIndex]?.id.toString() ?? "",
            identifier: identifierController[currentIndex].text,
            acquisitionId: context.read<CollectionViewBloc>().acquisitionSelectedItem[currentIndex]!.id?.toString() ?? "",
            ownerId: context.read<CollectionViewBloc>().ownerSelectedItem[currentIndex]!.id?.toString() ?? "",
            collectionHeight: heightController[currentIndex].text,
            collectionLength: lengthController[currentIndex].text,
            collectionWidth: widthController[currentIndex].text,
            collectionHeightDimension: commonValue,
            collectionLengthDimension: commonValue,
            collectionWidthDimension: commonValue,
            collectionDetailNotes: collectionDetailsNoteController[currentIndex].text,
            dimensionNotes: dimensionNoteController[currentIndex].text,
            itemCreator: creatorController[currentIndex].text,
            itemTitle: itemTitleController[currentIndex].text,
            weightUnit: weightDimensionController[currentIndex].text,
            itemDateCreated: DateUtil.formatDateToISO(selectedDateCreated[currentIndex]),
            itemPlaceOfOrigin: placeOfOriginController[currentIndex].text,
            itemWeight: weightController[currentIndex].text,
            itemMaterials: materialsController[currentIndex].text,
            itemDetailNotes: itemDetailsNotesController[currentIndex].text,
            itemTypeId: context.read<CollectionViewBloc>().itemTypeSelectedItem!.id?.toString() ?? "",
            parentCollectionId: context.read<CollectionViewBloc>().parentSetListDataItem?.id?.toString() ?? "",
            sourceOrganizationId: context.read<CollectionViewBloc>().sourceSelectedItem[currentIndex]!.id.toString() ?? "",
            itemStatusId: moveThisItemsInOut[currentIndex]?.id.toString(),
            moveTo: moveThisItemsInOut[currentIndex] == null ? null
                : moveThisItemsInOut[currentIndex]?.statusType == "IN" ? "0"
                : moveThisItemsSource[currentIndex]?.id.toString(),
            // isVideo: isVideoList.isNotEmpty ? isVideoList[currentIndex] : false, // Add this
            isVideo: isCurrentItemVideo,
            files: allFiles);
        // print("Video list: $isVideoList");
        print("Video flag for current item: $isCurrentItemVideo");
        print("All files to upload: ${double.parse(heightController[currentIndex].text.trim().toString())}");
        var paramEdit = UpdateCollectionParams(
          id: context.read<CollectionViewBloc>().organizationCollectionId ?? 0, //context.read<CollectionViewBloc>().editItem?.id ?? 0,
          name: nameController[currentIndex].text,
          organizationCollectionCategoryId: context.read<CollectionViewBloc>().selectedCategoryData[currentIndex]!.id?.toInt() ?? 0,
          organizationSubcollectionId: context.read<CollectionViewBloc>().selectSubCollectionItem[currentIndex]!.id?.toInt() ?? 0,
          collectionDate: DateUtil.formatDateToISO(selectedDate[currentIndex]),
          description: descriptionController[currentIndex].text,
          object3dFileLink: organizationCollectionObjects[currentIndex].imageLink ?? "",
          barcodeLink: barcodeData[currentIndex]?.id.toString() ?? "",
          collectionNote: registerNoteController[currentIndex].text,
          conditionId: context.read<CollectionViewBloc>().selectedConditionData[currentIndex]!.id?.toInt(),
          organizationLocationId: context.read<CollectionViewBloc>().locationSelectedItem[currentIndex]!.id?.toInt() ?? 0,
          itemSource: context.read<CollectionViewBloc>().sourceSelectedItem[currentIndex]!.firstName ?? "",
          identifier: identifierController[currentIndex].text,
          acquisitionId: context.read<CollectionViewBloc>().acquisitionSelectedItem[currentIndex]!.id?.toString() ?? "",
          ownerId: context.read<CollectionViewBloc>().ownerSelectedItem[currentIndex]!.id!.toInt(),
          collectionHeight: double.parse(heightController[currentIndex].text.trim().toString()),
          collectionLength: double.parse(lengthController[currentIndex].text.trim()),
          collectionWidth: double.parse(widthController[currentIndex].text.trim()),
          collectionHeightDimension: commonValue,
          collectionLengthDimension: commonValue,
          collectionWidthDimension: commonValue,
          collectionDetailNotes: collectionDetailsNoteController[currentIndex].text,
          dimensionNotes: dimensionNoteController[currentIndex].text,
          itemCreator: creatorController[currentIndex].text,
          itemTitle: itemTitleController[currentIndex].text,
          itemDateCreated: DateUtil.formatDateToISO(selectedDateCreated[currentIndex]),
          itemPlaceOfOrigin: placeOfOriginController[currentIndex].text,
          itemWeight: weightController[currentIndex].text,
          weightUnit: weightDimensionController[currentIndex].text,
          itemMaterials: materialsController[currentIndex].text,
          itemDetailNotes: itemDetailsNotesController[currentIndex].text,
          itemTypeId: context.read<CollectionViewBloc>().itemTypeSelectedItem!.id?.toInt(),
          parentCollectionId: context.read<CollectionViewBloc>().parentSetListDataItem?.id?.toInt(),
          sourceOrganizationId: context.read<CollectionViewBloc>().sourceSelectedItem[currentIndex]!.id?.toInt(),
          // isVideo: isVideoList.isNotEmpty ? isVideoList[currentIndex] : false, // Add this
          isVideo: isCurrentItemVideo,
          files: allFiles,
          docDeletedFiles: context.read<CollectionViewBloc>().deleteOrganizationCollectionDocuments,
          // imageDeletedFiles: [], //context.read<CollectionViewBloc>().delelteOrganizationCollectionImages,
          imageDeletedFiles: context.read<CollectionViewBloc>().delelteOrganizationCollectionImages,
          itemStatusId: moveThisItemsInOut[currentIndex]?.id.toString(),
          moveTo: moveThisItemsInOut[currentIndex] == null ? null : moveThisItemsInOut[currentIndex]?.statusType == "IN" ? 0 : moveThisItemsSource[currentIndex]?.id,
        );

        if (itemTypeController.text.toLowerCase() == "set of items".toLowerCase()) {
          param.organizationCollectionId = context.read<CollectionViewBloc>().organizationCollectionId ?? 0;
          if (context.read<CollectionViewBloc>().collectionDataItems.length >
              currentIndex && context.read<CollectionViewBloc>().collectionDataItems[currentIndex] != null) {
            paramEdit.organizationCollectionId = context.read<CollectionViewBloc>().collectionDataItems[currentIndex]?.organizationCollectionId ?? 0;
            paramEdit.childCollectionId = context.read<CollectionViewBloc>().collectionDataItems[currentIndex]?.id ?? 0;
            context.read<CollectionViewBloc>().add(UpdateCollectionChildDataEvent(paramEdit));
          } else {
            context.read<CollectionViewBloc>().add(CreateChildCollectionEvent(param));
          }
        } else {
          context.read<CollectionViewBloc>().add(UpdateCollectionDataEvent(paramEdit));
        }
        // Reset change tracking for this item after successful save
        isAnyThingUpdateForItem = false;
        EasyLoading.dismiss();
        showSnackBar(context, 'Changes saved successfully'.tr());
      } catch (e) {
        EasyLoading.dismiss();
        showSnackBar(context, 'Error saving changes: ${e.toString()}');
      }
    }
    else{
      showSnackBar(context, 'Please fill all required fields');
    }
  }

  // Future<void> _pickFile() async {
  //   FilePickerResult? result = await FilePicker.platform.pickFiles(
  //     type: FileType.custom, // Restrict to custom file types
  //     allowedExtensions: ['png', 'jpg', 'jpeg', 'gif', 'bmp', 'webp', 'tiff', 'heic'], // Allow only PDF files
  //   );
  // 
  //   if (result != null) {
  //     File file = await compressImage(filePath: result.files.single.path!);
  //     if (mounted) {
  //       setState(() {});
  //       selectedNewImageAdd(file);
  //       context.read<CollectionViewBloc>().add(AddFilesEvent(selectedImages));
  //       setMainImage();
  //     }
  //   }
  // }
  // 
  // 
  // // Function to pick a video file
  // Future<void> _pickVideoFile() async {
  //   FilePickerResult? result = await FilePicker.platform.pickFiles(
  //     type: FileType.video, // Restrict to custom file types, // Allow only PDF files
  //   );
  //   if (result != null) {
  //     File file = File(result.files.single.path!);
  //    final trimVideoPathResult =  await context.pushNamed(TrimmerView.name,extra: {"videoFile":file});
  // 
  //       if(trimVideoPathResult!=null){
  //         print("File path---->${trimVideoPathResult}");
  //         File trimVideoFile = trimVideoPathResult as File;
  //         File? thumbnail = await generateVideoThumbnail(trimVideoFile);
  // 
  //         isAnyThingUpdate = true;
  //         isAnyThingUpdateForItem = true;
  //         context.read<BottomNavigationBloc>().isPageCollectionAddEdit = true;
  // 
  //         if (mounted) {
  //           setState(() {});
  //           // Save thumbnail for displaying in UI
  //           isVideoList[currentIndex] = true;
  //           print("current index at time of video : ${currentIndex}");
  //           videoFiles[currentIndex] = trimVideoFile;
  //           isAnyThingUpdateForItem = true;
  //           //print(video);
  //           print("video files ${videoFiles}");
  //           if (thumbnail != null) {
  //             selectedNewImageAdd(thumbnail);
  //             context.read<CollectionViewBloc>().currentThumbnail = thumbnail;
  //           }
  //           context.read<CollectionViewBloc>().add(AddFilesEvent(selectedImages));
  // 
  //           setMainImage();
  //         }
  // 
  // 
  //       }
  // 
  //    // File file = await compressImage(filePath: result.files.single.path!);
  //    //  if (mounted) {
  //    //    setState(() {});
  //    //    selectedNewImageAdd(file);
  //    //    context.read<CollectionViewBloc>().add(AddFilesEvent(selectedImages));
  //    //    setMainImage();
  //    //  }
  //   }
  // }

  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom, // Restrict to custom file types
      allowedExtensions: ['png', 'jpg', 'jpeg', 'gif', 'bmp', 'webp', 'tiff', 'heic'],
    );

    if (result != null) {
      File file = await compressImage(filePath: result.files.single.path!);
      if (mounted) {
        setState(() {});
        selectedNewImageAdd(file);
        context.read<CollectionViewBloc>().add(AddFilesEvent(selectedImagesPerItem[currentIndex]));
        setMainImage();
      }
    }
  }

  Future<void> _pickVideoFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.video,
    );
    if (result != null) {
      File file = File(result.files.single.path!);
      final trimVideoPathResult = await context.pushNamed(TrimmerView.name, extra: {"videoFile": file});

      if (trimVideoPathResult != null) {
        print("File path---->${trimVideoPathResult}");
        File trimVideoFile = trimVideoPathResult as File;
        File? thumbnail = await generateVideoThumbnail(trimVideoFile);

        isAnyThingUpdate = true;
        isAnyThingUpdateForItem = true;
        context.read<BottomNavigationBloc>().isPageCollectionAddEdit = true;

        if (mounted) {
          setState(() {});
          isAnyThingUpdateForItem = true;
          if (thumbnail != null) {
            selectedNewImageAdd(thumbnail, isVideo: true, rawVideoFile: trimVideoFile);
            context.read<CollectionViewBloc>().currentThumbnail = thumbnail;
          }
          context.read<CollectionViewBloc>().add(AddFilesEvent(selectedImagesPerItem[currentIndex]));

          setMainImage();
        }
      }
    }
  }

  // selectedNewImageAdd(File newImage) {
  //   if (mainImage?.path.isEmpty ?? false) {
  //     mainImage = null;
  //   }
  //   for (var i = 0; i < organizationCollectionImages.length; i++) {
  //     if (organizationCollectionImages[i].imageLink?.isEmpty ?? false) {
  //       organizationCollectionImages[i].setImageLink = newImage.path;
  //       // isAnyThingUpdateForItem = true;
  //       return;
  //     }
  //   }
  //   for (var i = 0; i < selectedImages.length; i++) {
  //     if (selectedImages[i].path.isEmpty) {
  //       selectedImages[i] = newImage;
  //       return;
  //     }
  //   }
  //   selectedImages.add(newImage);
  // }

  selectedNewImageAdd(File newImage, {bool isVideo = false, File? rawVideoFile}) {
    if (mainImage?.path.isEmpty ?? false) {
      mainImage = null;
    }
    for (var i = 0; i < organizationCollectionImagesPerItem[currentIndex].length; i++) {
      if (organizationCollectionImagesPerItem[currentIndex][i].imageLink?.isEmpty ?? false) {
        organizationCollectionImagesPerItem[currentIndex][i].setImageLink = newImage.path;
        return;
      }
    }
    for (var i = 0; i < selectedImagesPerItem[currentIndex].length; i++) {
      if (selectedImagesPerItem[currentIndex][i].displayFile.path.isEmpty) {
        selectedImagesPerItem[currentIndex][i] = MediaItem(displayFile: newImage, isVideo: isVideo, rawVideoFile: rawVideoFile);
        return;
      }
    }
    selectedImagesPerItem[currentIndex].add(MediaItem(displayFile: newImage, isVideo: isVideo, rawVideoFile: rawVideoFile));
  }

  Widget buildButton(String title, {String? rightText, VoidCallback? onTap}) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;

    return GestureDetector(
      onTap: onTap, // Handle tap if not editable
      behavior: HitTestBehavior.opaque, // Ensures full area is touchable
      child: Column(
        children: [
          const SizedBox(height: 2),
          Container(
            color: isLightMode ? HexColor.fromHex("#F0F0F0") : HexColor.fromHex("#202020"),
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(
                    minWidth: 100, // Set the minimum width
                  ),
                  child: Text(
                    title,
                    style: TextStyle(
                        fontSize: 16,
                        color: isLightMode ? Colors.black : Colors.white // Optionally set the font size
                    ),
                  ),
                ),
                const Spacer(),
                if ((rightText ?? "") != "")
                  Text(
                    rightText ?? "",
                    style: TextStyle(
                        color: HexColor.fromHex("#8E8E93"),
                        fontSize: 15,
                        fontFamily: "SF Ui Text"),
                  ),
                Icon(
                  size: 18,
                  Icons.arrow_forward_ios,
                  color: Theme.of(context).iconTheme.color,
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildItem(String title, TextEditingController editingController,
      {bool isEditable = true,
        VoidCallback? onTap,
        bool isValidationCheck = true,
        bool showHintText = true,
        int maxLines = 1,
        int maxLength = 75}) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;

    return GestureDetector(
      onTap: isEditable ? null : onTap, // Handle tap if not editable
      behavior: HitTestBehavior.opaque, // Ensures full area is touchable
      child: Column(
        children: [
          const SizedBox(height: 2),
          Container(
            color: isLightMode ? HexColor.fromHex("#F0F0F0") : HexColor.fromHex("#202020"),
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(
                    minWidth: 100, // Set the minimum width
                  ),
                  child: Text(
                    title,
                    style: TextStyle(
                      color: HexColor.fromHex("#8E8E93"),
                      fontSize: 15,
                      fontFamily: "SF Ui Text",
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: GestureDetector(
                    onTap: isEditable
                        ? null // Do nothing if editablet
                        : onTap, // Trigger action if not editable
                    child: AbsorbPointer(
                      absorbing: !isEditable, // Absorb input if not editable
                      child: TextFormField(
                        maxLines: maxLines,
                        style: TextStyle(
                          fontSize: 16,
                          color: isLightMode ? Colors.black : Colors.white,
                        ),
                        controller: editingController,
                        maxLength: isEditable ? maxLength : 150,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.all(0.0),
                          isDense: true,
                          fillColor: Colors.transparent,
                          filled: true,
                          hintText: showHintText
                              ? isEditable
                              ? "label_hint_enter_text_here".tr()
                              : "label_hint_select".tr(args: [title]) : "",
                          hintStyle: TextStyle(
                            color: HexColor.fromHex("#8E8E93"),
                            fontSize: 15,
                            fontFamily: "SF Ui Text",
                          ),
                          // Ensure the field is filled
                          border: InputBorder.none,
                          // Removes the border
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                          counterText: '',
                        ),
                        validator: (String? value) {
                          if (isValidationCheck) {
                            if (value == null || value.trim().isEmpty) {
                              return 'validation_message_this_field_cannot_be_empty'.tr();
                            }
                          }
                          return null;
                        },

                        onChanged: (String? value) {
                          print("lINE 2673${isInitializing}  and ${currentIndex}");
                          _markItemAsChanged();
                          print("lINE 2674${isInitializing}  and ${currentIndex}");
                          // }
                        },

                        onTapOutside: (PointerDownEvent event) {
                          FocusManager.instance.primaryFocus?.unfocus();
                        },
                        readOnly: !isEditable, // Make TextField non-editable if needed
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildNotesItem(String title, TextEditingController editingController,
      {bool isEditable = true,
        VoidCallback? onTap,
        bool isValidationCheck = true,
        bool showHintText = true,
        int maxLines = 4,
        int maxLength = 255}) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;

    return GestureDetector(
      onTap: isEditable ? null : onTap, // Handle tap if not editable
      behavior: HitTestBehavior.opaque, // Ensures full area is touchable
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 2),
          Container(
            color: isLightMode ? HexColor.fromHex("#F0F0F0") : HexColor.fromHex("#202020"),
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(
                    minWidth: 100, // Set the minimum width
                  ),
                  child: Text(
                    title,
                    style: TextStyle(
                      color: HexColor.fromHex("#8E8E93"),
                      fontSize: 15,
                      fontFamily: "SF Ui Text",
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: GestureDetector(
                    onTap: isEditable ? null // Do nothing if editable
                        : onTap, // Trigger action if not editable
                    child: AbsorbPointer(
                      absorbing: !isEditable, // Absorb input if not editable
                      child: TextFormField(
                        maxLines: maxLines,
                        style: TextStyle(
                          fontSize: 16,
                          color: isLightMode ? Colors.black : Colors.white,
                        ),
                        controller: editingController,
                        maxLength: isEditable ? maxLength : 255,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.all(0.0),
                          isDense: true,
                          fillColor: Colors.transparent,
                          filled: true,
                          hintText: showHintText
                              ? isEditable
                              ? "label_hint_enter_text_here".tr()
                              : "label_hint_select".tr(args: [title])
                              : "",
                          hintStyle: TextStyle(
                            color: HexColor.fromHex("#8E8E93"),
                            fontSize: 15,
                            fontFamily: "SF Ui Text",
                          ),
                          // Ensure the field is filled
                          border: InputBorder.none,
                          // Removes the border
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                          counterText: '',
                        ),
                        validator: (String? value) {
                          if (isValidationCheck) {
                            if (value == null || value.trim().isEmpty) {
                              return 'validation_message_this_field_cannot_be_empty'.tr();
                            }
                          }
                          return null;
                        },

                        onChanged: (String? value) {
                          _markItemAsChanged();
                        },

                        onTapOutside: (PointerDownEvent event) {
                          FocusManager.instance.primaryFocus?.unfocus();
                        },
                        readOnly: !isEditable, // Make TextField non-editable if needed
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }


  barcodeChange(CreateBarcodeData? data) {
    barcodeController[currentIndex].text = data != null ? "1 ${"label_barcode_header".tr()}" : "";
    isAnyThingUpdateForItem = true;
    setState(() {
      barcodeData[currentIndex] = data;
    });
  }

  itemTypeChange(CollectionItemTypeListDataItem? itemTypeSelectedItem) {
    context.read<CollectionViewBloc>().itemTypeSelectedItem =
        itemTypeSelectedItem;
    itemTypeController.text = itemTypeSelectedItem?.name ?? "";
    _markItemAsChanged();
  }

  acquisitionChange(CollectionAcquisitionDataItems? acquisitionSelectedItem) {
    context.read<CollectionViewBloc>().acquisitionSelectedItem[currentIndex] = acquisitionSelectedItem;
    acquisitionController[currentIndex].text = acquisitionSelectedItem?.name ?? "";
    _markItemAsChanged();
  }

  sourceChange(SourceDataItems? sourceSelectedItem) {
    context.read<CollectionViewBloc>().sourceSelectedItem[currentIndex] = sourceSelectedItem;
    sourceController[currentIndex].text = "${sourceSelectedItem?.firstName ?? ""} ${sourceSelectedItem?.lastName ?? ""}";
    _markItemAsChanged();
  }

  ownerChange(SourceDataItems? ownerSelectedItem) {
    context.read<CollectionViewBloc>().ownerSelectedItem[currentIndex] = ownerSelectedItem;
    ownerController[currentIndex].text = "${ownerSelectedItem?.firstName ?? ""} ${ownerSelectedItem?.lastName ?? ""}";
    _markItemAsChanged();
  }

  aquisitionChange(CollectionAcquisitionDataItems? aquisitionSelectedItem) {
    context.read<CollectionViewBloc>().acquisitionSelectedItem[currentIndex] = aquisitionSelectedItem;
    acquisitionController[currentIndex].text = aquisitionSelectedItem?.name ?? "";
    _markItemAsChanged();
  }

  subCollectionChange(SubCollectionListDataItems? selectSubCollectionItem) {
    context.read<CollectionViewBloc>().selectSubCollectionItem[currentIndex] = selectSubCollectionItem;
    subCollectionController[currentIndex].text = selectSubCollectionItem?.subcollection ?? "";
    _markItemAsChanged();
  }

  categoryChange(CreateCategoryData? selectedCategoryData) {
    context.read<CollectionViewBloc>().selectedCategoryData[currentIndex] = selectedCategoryData;
    categoryController[currentIndex].text = selectedCategoryData?.category ?? "";
    _markItemAsChanged();
  }

  conditionChange(ConditionListDataItem? selectedConditionData) {
    context.read<CollectionViewBloc>().selectedConditionData[currentIndex] = selectedConditionData;
    conditionController[currentIndex].text = selectedConditionData?.condition ?? "";
    _markItemAsChanged();
  }

  locationChange(CollectionLocationItems? locationSelectedItem) {
    context.read<CollectionViewBloc>().locationSelectedItem[currentIndex] = locationSelectedItem;
    locationController[currentIndex].text = locationSelectedItem?.locationName ?? "";
    _markItemAsChanged();
  }

  Widget buildDropDown(
      String title, TextEditingController editingController, Widget value) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;
    return Column(
      children: [
        const SizedBox(height: 2),
        Container(
          color: isLightMode ? HexColor.fromHex("#F0F0F0") : HexColor.fromHex("#202020"),
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ConstrainedBox(
                constraints: const BoxConstraints(
                  minWidth: 100, // Set the minimum width
                ),
                child: Text(
                  title,
                  style: TextStyle(
                      color: HexColor.fromHex("#8E8E93"),
                      fontSize: 15,
                      fontFamily: "SF Ui Text"),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: TextFormField(
                  keyboardType: TextInputType.number,
                  style: TextStyle(
                      fontSize: 16,
                      color: isLightMode ? Colors.black : Colors.white // Optionally set the font size
                  ),
                  controller: editingController,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  maxLength: 4,
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.all(0.0),
                    isDense: true,
                    hintText: "label_hint_enter_text_here".tr(),
                    hintStyle: TextStyle(
                      color: HexColor.fromHex("#8E8E93"),
                      fontSize: 15,
                      fontFamily: "SF Ui Text",
                    ),
                    fillColor: Colors.transparent, // Set the background color to transparent
                    filled:
                    true, // Ensure the field is filled to apply the background color
                    border: InputBorder.none, // Removes the border
                    errorMaxLines: 3,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    errorBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,
                    counterText: '',
                  ),

                  validator: (String? value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'validation_message_this_field_cannot_be_empty'.tr();
                    }
                    return null;
                  },
                  onChanged: (String? value) {
                    isAnyThingUpdate = true;
                    context.read<BottomNavigationBloc>().isPageCollectionAddEdit = true;
                  },

                  onTapOutside: (PointerDownEvent event) {
                    FocusManager.instance.primaryFocus?.unfocus();
                  },
                  // style: TextStyle(fontSize: 15),
                ),
              ),
              value
            ],
          ),
        ),
      ],
    );
  }

  Widget buildDatePicker(String title, Function(DateTime) onChanged) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;
    return Column(
      children: [
        const SizedBox(height: 2),
        Container(
          color: isLightMode ? HexColor.fromHex("#F0F0F0") : HexColor.fromHex("#202020"),
          padding: const EdgeInsets.fromLTRB(20, 9, 20, 9),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ConstrainedBox(
                constraints: const BoxConstraints(
                  minWidth: 100, // Set the minimum width
                ),
                child: Text(
                  title,
                  style: TextStyle(
                      color: HexColor.fromHex("#8E8E93"),
                      fontSize: 15,
                      fontFamily: "SF Ui Text"),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: CustomDatePicker(
                  initialDate: DateTime.now(),
                  firstDate: DateTime(1500),
                  lastDate: DateTime(2100),
                  onDateChanged: onChanged,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  deletePopUp(VoidCallback onDelete) {
    return showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text('alt_dlg_delete_image_title'.tr()),
        content: Text('alt_dlg_delete_image_description'.tr()),
        actions: <Widget>[
          CupertinoDialogAction(
            child: Text('cancel'.tr()),
            onPressed: () => Navigator.of(context).pop(),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () {
              Navigator.of(context).pop();
              // if (isVideoList[currentIndex]) {
              //   isVideoList[currentIndex] = false;
              //   videoFiles[currentIndex] = null;
              // }
              onDelete(); // Trigger the callback when the "Delete" button is pressed
            },
            child: Text('delete'.tr()),
          ),
        ],
      ),
    );
  }

  Widget buildDisabledView({required Widget child, bool isEnabled = true}) {
    return Opacity(
      opacity: isEnabled ? 1.0 : 0.5, // Reduce opacity when disabled
      child: AbsorbPointer(
        absorbing: !isEnabled,
        child: child,
      ),
    );
  }

  Future<DateTime?> _pickDate(
      BuildContext context,
      DateTime selectedDate,
      DateTime firstDate,
      DateTime lastDate,
      ValueChanged<DateTime> onDateChanged) async {
    var pickedDate = await DateUtil.showCustomDatePicker(context, initialDateStr: (selectedDate == null) ? null : selectedDate.toString());
    if (pickedDate != null && pickedDate != selectedDate) {
      onDateChanged(pickedDate); // Notify parent of the new date
    }
    return null;
  }
}