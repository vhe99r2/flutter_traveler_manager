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
import 'package:tmo_institution/features/collection/collection_view/data/models/MediaItem.dart';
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
import 'package:tmo_institution/features/collection/collection_view/presentation/bloc/individual_collection_view_bloc.dart';
import 'package:tmo_institution/features/collection/collection_view/presentation/bloc/individual_collection_view_event.dart';
import 'package:tmo_institution/features/collection/collection_view/presentation/bloc/individual_collection_view_state.dart';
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

class IndividualCollectionViewScreen extends StatefulWidget {
  static const String name = "IndividualCollectionView";

  const IndividualCollectionViewScreen({super.key});

  @override
  _IndividualCollectionViewScreenState createState() => _IndividualCollectionViewScreenState();
}

class _IndividualCollectionViewScreenState extends State<IndividualCollectionViewScreen> {
  final _formKey = GlobalKey<FormState>();
    bool isVideo=false;
  // Media
  TextEditingController mediaController = TextEditingController();
  TextEditingController threeDimensionController = TextEditingController();
  TextEditingController barcodeController = TextEditingController();
  TextEditingController attachmentController = TextEditingController();

  // Registration
  TextEditingController nameController = TextEditingController();
  TextEditingController itemTypeController = TextEditingController();
  TextEditingController itemNumberController = TextEditingController();
  TextEditingController identifierController = TextEditingController();
  TextEditingController acquisitionController = TextEditingController();
  TextEditingController sourceController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  TextEditingController ownerController = TextEditingController();
  TextEditingController registerNoteController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  // Item Details
  TextEditingController creatorController = TextEditingController();
  TextEditingController itemTitleController = TextEditingController();
  TextEditingController dateCreatedController = TextEditingController();
  TextEditingController placeOfOriginController = TextEditingController();
  TextEditingController weightController = TextEditingController();
  TextEditingController materialsController = TextEditingController();
  TextEditingController itemDetailsNotesController = TextEditingController();

  // Dimensions
  TextEditingController heightController = TextEditingController();
  TextEditingController lengthController = TextEditingController();
  TextEditingController widthController = TextEditingController();
  TextEditingController dimensionNoteController = TextEditingController();
  TextEditingController weightDimensionController = TextEditingController(text: "KG");

// Collection Details
  TextEditingController subCollectionController = TextEditingController();
  TextEditingController categoryController = TextEditingController();
  TextEditingController conditionController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  TextEditingController collectionDetailsNoteController = TextEditingController();

  // Buffers for multi-item sets
  String? nameList;
  String? identifierList;
  String? acquisitionList;
  String? sourceList;
  String? dateList;
  String? ownerList;
  String? registerNoteList;
  String? descriptionList;
  String? creatorList;
  String? itemTitleList;
  String? dateCreatedList;
  String? placeOfOriginList;
  String? weightList;
  String? materialsList;
  String? itemDetailsNotesList;
  String? heightList;
  String? lengthList;
  String? widthList;
  String? dimensionNoteList;
  String? weightDimensionList = "KG";
  String? subCollectionList;
  String? categoryList;
  String? conditionList;
  String? locationList;
  String? collectionDetailsNoteList;
  String? threeDimensionList;
  String? barcodeList;
  String? attachmentList;

  List<String> dimensionUnits = ['CM', 'METERS', 'INCHES', 'FEET', 'PIXELS'];
  List<String> weightDimensionUnits = ['KG', 'LBS', 'OZ'];

  var currentIndex = 0;
  var selectedImageIndex = 0;
  var commonValue = "CM";
  var weightCommonValue = "KG";

  bool isEditMode = false;
  bool isAnyThingUpdate = false;
  bool isAnyThingUpdateForItem = false;

  bool isInitializing = true;
  List<MediaItem> selectedImages = [];
  List<File> videoThumbnails = [];

  List<File> selectedAttachments = [];
  File? mainImage;
  CreateBarcodeData? barcodeData = null;
  List<OrganizationCollectionImages> organizationCollectionImages = [];
  List<OrganizationCollectionImages> organizationCollectionObjects = [];
  List<OrganizationCollectionDocuments> organizationCollectionDocuments =[];
  DateTime selectedDate = DateTime.now();
  DateTime selectedDateCreated =DateTime.now();
  final ImagePicker _picker = ImagePicker();

// Move To
 CollectionMoveThisItemDataItems? moveThisItemsInOut = null;
  SourceDataItems? moveThisItemsSource = null;

  @override
  void initState() {
    super.initState();
    isInitializing = true;
    itemCountSetToVar();

    var editItemData = context.read<IndividualCollectionViewBloc>().editItemData;
    if (editItemData != null) {
      context.read<IndividualCollectionViewBloc>().add(IndividualGetCollectionDetailEvent());
    }
    itemTypeChange(context.read<IndividualCollectionViewBloc>().itemTypeSelectedItem);
    context.read<IndividualCollectionViewBloc>().collectionName = context.read<IndividualCollectionViewBloc>().nameController;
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
        child: BlocConsumer<IndividualCollectionViewBloc, IndividualCollectionViewState>(
          builder: (context, state) {
            if (state is IndividualCollectionViewPopupLoading) {
              EasyLoading.show(status: 'Loading...'.tr());
            } else if (state is IndividualSelectedFilesItemState) {
              selectedImages = state.newFiles;
              mediaController.text = selectedImages.isEmpty && organizationCollectionImages.isEmpty ? ""
                  : "${selectedImages.where((item) => item.displayFile.path.isNotEmpty).length + (organizationCollectionImages.where((item) => item.imageLink?.isNotEmpty ?? true)).length} images";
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
                                          context.read<IndividualCollectionViewBloc>().collectionName,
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
                                                  extra: context.read<IndividualCollectionViewBloc>().itemTypeSelectedItem);
                                              print(data);
                                              if (data != null) {
                                                if (!mounted) return;
                                                context.read<IndividualCollectionViewBloc>().add(IndividualItemTypeSelectedEvent(CollectionItemTypeListDataItem.fromJson(data)));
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
                                            final currentCount = context.read<IndividualCollectionViewBloc>().itemCount;
                                            var data = await context.pushNamed(
                                                CollectionItemNumberListScreen.name,
                                                extra: [
                                                  nameController,
                                                  nameController.text
                                                ]);

                                            if (data != null && data is List && data.length >= 2) {
                                              int? firstData = data[0] as int?;
                                              int? secondData = data[1] as int;

                                              if (secondData != currentCount) {
                                                context.read<IndividualCollectionViewBloc>().itemCount = secondData;
                                                itemCountSetToVar();
                                                itemNumberController.text = "1 of 1";
                                                setState(() {});
                                              }
                                              if (firstData != null && secondData != null) {
                                                if (!mounted) return;
                                                if (context.read<IndividualCollectionViewBloc>().collectionDataItems.length > currentIndex &&
                                                    context.read<IndividualCollectionViewBloc>().collectionDataItems[currentIndex] == null &&
                                                    context.read<IndividualCollectionViewBloc>().collectionDataItems[firstData] == null) {
                                                  showSnackBar(context, 'validation_msg_unsave_change_progess_leaving'.tr());
                                                  return;
                                                }
                                                currentIndex = 0; // Assign the first integer to currentIndex
                                                _formKey.currentState?.reset();
                                                // Check and update the mainImage based on currentIndex
                                                if (selectedImages.isNotEmpty && currentIndex - organizationCollectionImages.length >= 0) {
                                                //  mainImage = selectedImages[currentIndex - organizationCollectionImages.length];
                                                }
                                                if (context.read<IndividualCollectionViewBloc>().itemCount != secondData) {
                                                  context.read<IndividualCollectionViewBloc>().itemCount = secondData;
                                                  itemCountSetToVar();
                                                }
                                                var itemCount = context.read<IndividualCollectionViewBloc>().itemCount;
                                                itemNumberController.text = "1 of 1";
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
                                      buildItem('label_hint_name'.tr(), nameController,),
                                      buildItem('label_add_colletion_filed_identifier'.tr(), identifierController,),
                                      buildItem('label_add_colletion_filed_acquisition_method'.tr(), acquisitionController,
                                          isEditable: false, onTap: () async {
                                            var data = await context.pushNamed(
                                                CollectionAcquisitionScreen.name,
                                                extra: context.read<IndividualCollectionViewBloc>().acquisitionSelectedItem);
                                            if (data != null) {
                                              if (!mounted) return;
                                              context.read<IndividualCollectionViewBloc>().add(IndividualAcquisitionSelectedEvent(CollectionAcquisitionDataItems.fromJson(data)));
                                              acquisitionChange(CollectionAcquisitionDataItems.fromJson(data));
                                            }
                                          }),
                                      buildItem(
                                        'label_add_colletion_filed_source'.tr(),
                                        sourceController,
                                        isEditable: false,
                                        onTap: () async {
                                          var data = await context.pushNamed(
                                              SourceMainScreen.name,
                                              extra: [context.read<IndividualCollectionViewBloc>().sourceSelectedItem, "Source"]);
                                          if (data != null) {
                                            context.read<IndividualCollectionViewBloc>().add(IndividualSourceSelectedEvent(SourceDataItems.fromJson(data)));
                                            sourceChange(SourceDataItems.fromJson(data));
                                          }
                                        },
                                      ),
                                      buildItem(
                                        'label_date_added'.tr(),
                                        dateController,
                                        isEditable: false,
                                        onTap: () async {
                                          _pickDate(
                                              context,
                                              selectedDate,
                                              DateTime(1500),
                                              DateTime(2100), (changeDate) {
                                            final DateFormat formatter = DateFormat("dd MMM yyyy");
                                            dateController.text = formatter.format(changeDate);
                                            selectedDate = changeDate;
                                          });
                                        },
                                      ),
                                      buildNotesItem('description'.tr(),
                                          descriptionController,
                                          maxLines: 4, maxLength: 255),
                                      buildItem('label_owner'.tr(),
                                        ownerController,
                                        isEditable: false,
                                        onTap: () async {
                                          var data = await context.pushNamed(
                                              SourceMainScreen.name,
                                              extra: [
                                                context.read<IndividualCollectionViewBloc>().ownerSelectedItem,
                                                "Owner"
                                              ]);
                                          if (data != null) {
                                            context.read<IndividualCollectionViewBloc>().add(IndividualOwnerSelectedEvent(SourceDataItems.fromJson(data)));
                                            ownerChange(SourceDataItems.fromJson(data));
                                          }
                                        },
                                      ),
                                      buildNotesItem('label_add_colletion_filed_notes'.tr(), registerNoteController,),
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
                                           var mediaData = await context.pushNamed(
                                               CollectionMediaScreen.name,
                                               extra: [
                                                 selectedImages.map((item) => item.displayFile).toList(),
                                                 10,
                                                 organizationCollectionImages,
                                                 context.read<IndividualCollectionViewBloc>().editItem
                                               ]);
                                           if (mediaData != null && mediaData is List && mediaData.isNotEmpty) {
                                             var selectedLocalFiles = mediaData.first;
                                             if (selectedLocalFiles is List<File>) {
                                               selectedImages = selectedLocalFiles.map((file) => MediaItem(displayFile: file, isVideo: false)).toList();
                                               if (selectedImages.isNotEmpty) {
                                                 mainImage ??= selectedImages.first.displayFile;
                                               }
                                               BlocProvider.of<IndividualCollectionViewBloc>(context).add(IndividualAddFilesEvent(selectedImages));
                                             }
                                             if (mediaData.length >= 2) {
                                               organizationCollectionImages = List<OrganizationCollectionImages>.from(mediaData[1]);
                                             }
                                             if (mediaData.length >= 3) {
                                               if (mediaData[2] is List<OrganizationCollectionImages>) {
                                                 context.read<IndividualCollectionViewBloc>().delelteOrganizationCollectionImages.addAll(List<OrganizationCollectionImages>.from(mediaData[2]));
                                               }
                                             }
                                             if (mounted) {
                                               setState(() {});
                                             }
                                           }
                                           mediaController.text = selectedImages.isEmpty && organizationCollectionImages.isEmpty ? ""
                                               : "${selectedImages.where((item) => item.displayFile.path.isNotEmpty).length + (organizationCollectionImages.where((item) => item.imageLink?.isNotEmpty ?? true)).length} images";
                                           setMainImage();
                                        },
                                      ),
                                      buildItem('label_add_colletion_filed_three_d_object'.tr(),
                                          threeDimensionController,
                                          isEditable: false, onTap: () async {
                                            // bool isInSelectedFiles = selectedImages.any((file) => file.displayFile.path == mainImage?.path);
                                            // bool isInOrganizationCollectionImages = organizationCollectionImages.any(
                                            //       (image) => image.imageLink == mainImage?.path,);
                                            // List<File> localFiles = [];
                                            // List<OrganizationCollectionImages>currentorganizationCollectionImages = [];
                                            // // if (mainImage!.path.contains("http") || mainImage!.path.contains("https")) {
                                            // //   currentorganizationCollectionImages.add(organizationCollectionImages[currentIndex]);
                                            // //
                                            // // } else {
                                            // //   localFiles.addAll(selectedImages);
                                            // // }

                                            // Get all non-video local images and GIFs for the item
                                            List<File> localFiles = selectedImages
                                                .where((item) => !item.isVideo && item.displayFile.path.isNotEmpty)
                                                .map((item) => item.displayFile)
                                                .toList();

                                            // Get all non-video online images and GIFs for the item
                                            List<OrganizationCollectionImages> currentorganizationCollectionImages = organizationCollectionImages
                                                .where((img) => img.videoThumbnail == null || img.videoThumbnail!.isEmpty)
                                                .toList();

                                            List<OrganizationCollectionImages>
                                            orgObjects = ((organizationCollectionObjects[currentIndex].imageLink ?? "") == "") ? [] : [
                                              (organizationCollectionObjects[currentIndex])];
                                            print("dddd---->   ${localFiles.length}");

                                            final nameOfItem = context.read<IndividualCollectionViewBloc>().editItem?.organizationChildCollection?[currentIndex]
                                                ?.name ?? nameController.text;
                                            
                                            //  var threeDimentionData = await context.pushNamed(
                                            //      CollectionThreeDimensionScreen.name,
                                            //      extra: [
                                            //        selectedImages.map((item) => item.displayFile).toList(),
                                            //        organizationCollectionImages,
                                            //        orgObjects,
                                            //        context.read<IndividualCollectionViewBloc>().editItem,
                                            //        nameOfItem,
                                            //      ]);
                                             var threeDimentionData = await context.pushNamed(
                                                  CollectionThreeDimensionScreen.name,
                                                  extra: [
                                                    localFiles,
                                                    currentorganizationCollectionImages,
                                                    orgObjects,
                                                    context.read<IndividualCollectionViewBloc>().editItem,
                                                    nameOfItem,
                                                  ]);

                                            var selectedLocalThreeDimention = (threeDimentionData as List).first;
                                            threeDimensionController.text = "";
                                            if ((selectedLocalThreeDimention is List<OrganizationCollectionImages>) && selectedLocalThreeDimention.isNotEmpty) {
                                              threeDimensionController.text = selectedLocalThreeDimention.isEmpty ? "" : "${selectedLocalThreeDimention.length} File";
                                              context.read<IndividualCollectionViewBloc>().add(IndividualAddThreeDUrlEvent(selectedLocalThreeDimention));
                                            }
                                            setState(() {});
                                          }, isValidationCheck: false),
                                      buildItem('label_add_colletion_filed_barcode'.tr(),
                                          barcodeController,
                                          isEditable: false, onTap: () async {
                                            var createBarcodeData = await context.pushNamed(
                                                CollectionBarcodeListScreen.name,
                                                extra: barcodeData);
                                            if (createBarcodeData != null) {
                                              print("object  ${(createBarcodeData as CreateBarcodeData).barcodeLink}");
                                              barcodeChange(createBarcodeData);
                                            } else {
                                              barcodeChange(null);
                                              print("object----  deleted");
                                            }
                                          }, isValidationCheck: false),
                                      buildItem('label_add_colletion_filed_misc_attachment'.tr(),
                                        attachmentController,
                                        isEditable: false,
                                        isValidationCheck: false,
                                        onTap: () async {
                                          var attachmentData = await context.pushNamed(
                                              CollectionAttachmentScreen.name,
                                              extra: [
                                                selectedAttachments,
                                                organizationCollectionDocuments,
                                                context.read<IndividualCollectionViewBloc>().editItem
                                              ]);
                                          var selectedLocalAttachment = (attachmentData as List).first;
                                          if ((selectedLocalAttachment
                                          is List<File>) && selectedLocalAttachment.isNotEmpty) {
                                            selectedAttachments = selectedLocalAttachment;
                                            context.read<IndividualCollectionViewBloc>().add(IndividualAddAttachmentFilesEvent(selectedLocalAttachment));
                                            setState(() {});
                                          }
                                          if (attachmentData.length >= 2) {
                                            setState(() {});
                                            organizationCollectionDocuments = attachmentData[1];
                                          }
                                          attachmentController.text = selectedLocalAttachment.isEmpty &&
                                              organizationCollectionDocuments.isEmpty ? ""
                                              : "${selectedLocalAttachment.length + organizationCollectionDocuments.length} Attachments";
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
                                        creatorController,
                                      ),
                                      buildItem('label_item_title'.tr(),
                                        itemTitleController,
                                      ),
                                      buildItem('label_item_date_created'.tr(),
                                        dateCreatedController,
                                        isEditable: false,
                                        onTap: () async {
                                          _pickDate(
                                              context,
                                              selectedDateCreated,
                                              DateTime(1500),
                                              DateTime(2100), (changeDate) {
                                            final DateFormat formatter = DateFormat("dd MMM yyyy");

                                            dateCreatedController.text = formatter.format(changeDate);
                                            selectedDateCreated = changeDate;
                                          });
                                        },
                                      ),
                                      buildItem('label_item_place_of_origin'.tr(),
                                        placeOfOriginController,
                                      ),
                                      buildDropDown('label_item_weight'.tr(),
                                          weightController,
                                          CustomDropdownButton(
                                            selectedValue: weightDimensionController.text,
                                            items: weightDimensionUnits,
                                            onChanged: (newValue) {
                                              weightDimensionController.text = newValue;
                                              // context.read<IndividualCollectionViewBloc>().add(
                                              //     WeightIndividualDimensionsSelectedEvent(newValue));
                                              print('Selected value: $newValue');
                                            },
                                          )),
                                      buildItem('label_item_materials'.tr(),
                                        materialsController,
                                      ),
                                      buildNotesItem('label_add_colletion_filed_notes'.tr(),
                                        itemDetailsNotesController,
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.fromLTRB(20, 19, 0, 14),
                                        child: Text("label_add_colletion_filed_dimensions".tr(),
                                          style: Theme.of(context).textTheme.bodyMedium,
                                        ),
                                      ),
                                      buildDropDown('label_add_colletion_filed_height'.tr(),
                                          heightController,
                                          CustomDropdownButton(
                                            selectedValue: commonValue,
                                            items: dimensionUnits,
                                            onChanged: (newValue) {
                                              context.read<IndividualCollectionViewBloc>().add(IndividualDimensionsSelectedEvent(newValue));
                                              print('Selected value: $newValue');
                                            },
                                          )),
                                      buildDropDown('label_add_colletion_filed_length'.tr(),
                                          lengthController,
                                          CustomDropdownButton(
                                            selectedValue: commonValue,
                                            items: dimensionUnits,
                                            onChanged: (newValue) {
                                              context.read<IndividualCollectionViewBloc>().add(IndividualDimensionsSelectedEvent(newValue));
                                              print('Selected value: $newValue');
                                            },
                                          )),
                                      buildDropDown('label_add_colletion_filed_width'.tr(),
                                          widthController,
                                          CustomDropdownButton(
                                            selectedValue: commonValue,
                                            items: dimensionUnits,
                                            onChanged: (newValue) {
                                              context.read<IndividualCollectionViewBloc>().add(IndividualDimensionsSelectedEvent(newValue));
                                              print('Selected value: $newValue');
                                            },
                                          )),
                                      buildNotesItem('label_add_colletion_filed_notes'.tr(),
                                        dimensionNoteController,
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.fromLTRB(20, 19, 0, 14),
                                        child: Text("label_collection_details".tr(),
                                          style: Theme.of(context).textTheme.bodyMedium,
                                        ),
                                      ),
                                      buildItem('label_header_sub_collection'.tr(),
                                        subCollectionController,
                                        isEditable: false,
                                        onTap: () async {
                                          var data = await context.pushNamed(
                                              SubCollectionScreen.name,
                                              extra: context.read<IndividualCollectionViewBloc>().selectSubCollectionItem);
                                          if (data != null) {
                                            context.read<IndividualCollectionViewBloc>().selectSubCollectionItem = SubCollectionListDataItems.fromJson(data);
                                            context.read<IndividualCollectionViewBloc>().add(IndividualSubCollectionSelectedEvent(SubCollectionListDataItems.fromJson(data)));
                                            subCollectionController.text = SubCollectionListDataItems.fromJson(data).subcollection ?? "";
                                          }
                                        },
                                      ),
                                      buildItem(
                                        'label_header_category'.tr(),
                                        categoryController,
                                        isEditable: false,
                                        onTap: () async {
                                          var data = await context.pushNamed(
                                              CategoryListScreen.name,
                                              extra: context.read<IndividualCollectionViewBloc>().selectedCategoryData);
                                          if (data != null) {
                                            context.read<IndividualCollectionViewBloc>().selectedCategoryData= CreateCategoryData.fromJson(data);
                                            context.read<IndividualCollectionViewBloc>().add(IndividualCategorySelectedEvent(CreateCategoryData.fromJson(data)));
                                          }
                                        },
                                      ),
                                      buildItem(
                                        'label_header_condition'.tr(),
                                        conditionController,
                                        isEditable: false,
                                        onTap: () async {
                                          var data = await context.pushNamed(
                                              ConditionListScreen.name,
                                              extra: context.read<IndividualCollectionViewBloc>().selectedConditionData);
                                          if (data != null) {
                                            context.read<IndividualCollectionViewBloc>().selectedConditionData = ConditionListDataItem.fromJson(data);
                                            context.read<IndividualCollectionViewBloc>().add(IndividualConditionSelectedEvent(ConditionListDataItem.fromJson(data)));
                                            conditionController.text = ConditionListDataItem.fromJson(data).condition ?? "";
                                          }
                                        },
                                      ),
                                      buildItem(
                                        'label_add_colletion_filed_location'.tr(),
                                        locationController,
                                        isEditable: false,
                                        onTap: () async {
                                          var data = await context.pushNamed(
                                              LocationListScreen.name,
                                              extra: context.read<IndividualCollectionViewBloc>().locationSelectedItem);
                                          if (data != null) {
                                            context.read<IndividualCollectionViewBloc>().locationSelectedItem = CollectionLocationItems.fromJson(data);
                                            context.read<IndividualCollectionViewBloc>().add(IndividualLocationSelectedEvent(CollectionLocationItems.fromJson(data)));
                                            locationController.text = CollectionLocationItems.fromJson(data).locationName ?? "";
                                          }
                                        },
                                      ),
                                      buildNotesItem(
                                          'label_add_colletion_filed_notes'.tr(),
                                          collectionDetailsNoteController,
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
                                          rightText: moveThisItemsInOut?.statusType ?? "",
                                          onTap: () async {
                                            var data = await context.pushNamed(
                                                CollectionMoveThisItemScreen.name,
                                                extra: [
                                                  moveThisItemsInOut,
                                                  moveThisItemsSource
                                                ]);

                                            if (data != null && data is List && data.length >= 2) {
                                              moveThisItemsInOut = data[0] as CollectionMoveThisItemDataItems;
                                              if (moveThisItemsInOut?.statusType == "IN") {
                                                context.read<IndividualCollectionViewBloc>().locationSelectedItem = (data[1] as CollectionLocationItems);
                                                context.read<IndividualCollectionViewBloc>().add(IndividualLocationSelectedEvent((data[1] as CollectionLocationItems)));
                                                locationController.text = (data[1] as CollectionLocationItems).locationName ?? "";
                                              } else {
                                                moveThisItemsSource = data[1] as SourceDataItems;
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
                                              context.read<IndividualCollectionViewBloc>().editItemData?.id,
                                              context.read<IndividualCollectionViewBloc>().collectionDataItems[currentIndex]?.id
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
            if (state is IndividualGetCollectionDataSuccess) {
              context.read<IndividualCollectionViewBloc>().editItem = state.collectionDataItems;
              context.read<IndividualCollectionViewBloc>().organizationCollectionId = context.read<IndividualCollectionViewBloc>().editItemData?.id ?? 0;

              var organizationChildCollection = (context.read<IndividualCollectionViewBloc>().editItem?.organizationChildCollection == null ||
                  (context.read<IndividualCollectionViewBloc>().editItem?.organizationChildCollection?.isEmpty ?? false))
                  ? [context.read<IndividualCollectionViewBloc>().editItem] : context.read<IndividualCollectionViewBloc>().editItem?.organizationChildCollection;

              context.read<IndividualCollectionViewBloc>().itemCount = organizationChildCollection?.length ?? 0;
              itemCountSetToVar();
              itemTypeChange(state.collectionDataItems.itemType);
              setEditData();
              currentIndex = 0;
              selectedImageIndex = 0;
              setMainImage();
              if (itemTypeController.text.toLowerCase() == "set of items".toLowerCase()) {
                context.read<IndividualCollectionViewBloc>().collectionName = context.read<IndividualCollectionViewBloc>().editItemData?.name ?? "";
              }
            } else if (state is IndividualSelectedFilesItemState) {
              selectedImages = state.newFiles;
              mediaController.text = selectedImages.isEmpty && organizationCollectionImages.isEmpty ? ""
                  : "${selectedImages.where((item) => item.displayFile.path.isNotEmpty).length + (organizationCollectionImages.where((item) => item.imageLink?.isNotEmpty ?? true)).length} images";
            } else if (state is IndividualSelectedAttachmentsFilesItemState) {
              selectedAttachments = state.newFiles;
              attachmentController.text = selectedAttachments.isEmpty &&
                  organizationCollectionDocuments.isEmpty ? ""
                  : "${selectedAttachments.length + organizationCollectionDocuments.length} Attachments";
            } else if (state is IndividualSelectedThreeDUrlItemState) {
              organizationCollectionObjects[currentIndex] = state.threeDUrls.first;
              threeDimensionController.text = ((organizationCollectionObjects[currentIndex].imageLink ?? "") == "") ? "" : "1 File";
            } else if (state is IndividualSelectedAcquisitionItemState) {
              acquisitionChange(state.selectedAcquisition);
            } else if (state is IndividualSelectedItemTypeItemState) {
              itemTypeChange(state.selectedItemType);
            } else if (state is IndividualSelectedSourceItemState) {
              sourceChange(state.selectedSource);
            } else if (state is IndividualSelectedOwnerItemState) {
              ownerChange(state.selectedOwner);
            } else if (state is IndividualSelectedDimensionsState) {
              commonValue = state.dimensionValue;
            } else if (state is IndividualSelectedSubCollectionItemState) {
              subCollectionChange(state.selected);
            } else if (state is IndividualSelectedCategoryItemState) {
              categoryChange(state.selected);
            } else if (state is IndividualSelectedConditionItemState) {
              conditionChange(state.selected);
            } else if (state is IndividualSelectedLocationItemState) {
              locationChange(state.selectedLocation);
            } else if (state is IndividualSelectedLocationItemState) {
              context.read<IndividualCollectionViewBloc>().locationSelectedItem = state.selectedLocation;
            } else if (state is IndividualCollectionUpdateDataSuccess) {
              EasyLoading.dismiss();
              context.read<BottomNavigationBloc>().isPageCollectionAddEdit = false;
              print("collection IMage id: ${state.collectionDataItems!.collectionImageId}");

              onBack();
              showSnackBar(context, 'Updated successfully!');
            } else if (state is IndividualCollectionViewPopupFailure) {
              EasyLoading.dismiss();
              print("State--->> ${state.failure.props.first}");
              if (state.failure is ExceptionFailure) {
                showSnackBar(context, state.failure.props.first.toString());
                //EasyLoading.showError(state.failure.props.first.toString());
              } else if (state.failure is NetworkFailure) {
                showSnackBarNoInternet(context,);
              }
            } else if (state is IndividualCollectionViewPopupSuccess) {
              EasyLoading.dismiss();
              context.read<BottomNavigationBloc>().isPageCollectionAddEdit = false;
              // Hide the loading indicator and show success message
              context.pop("Created");
              // Close the loading indicator
              showSnackBar(context, 'collection_created_successfully'.tr());
            } else if (state is IndividualCollectionAddPhotoDataSuccess) {
              if (state.addPhotoResponse.data != null) {
                organizationCollectionImages.addAll(state.addPhotoResponse.data ?? []);
                mediaController.text = selectedImages.isEmpty && organizationCollectionImages.isEmpty ? ""
                    : "${selectedImages.where((item) => item.displayFile.path.isNotEmpty).length + (organizationCollectionImages.where((item) => item.imageLink?.isNotEmpty ?? true)).length} images";
              }
              EasyLoading.dismiss();
            } else if (state is IndividualThumbnailAddSuccess) {
              EasyLoading.dismiss();
              print('Thumbnail uploaded successfully');
            } else if (state is IndividualCollectionDeletePhotoDataSuccess) {
              context.read<IndividualCollectionViewBloc>().delelteOrganizationCollectionImages.add(state.deleteFile);
              int organizationIndex = organizationCollectionImages.indexWhere(
                      (obj) => obj.id == state.deleteFile.id);
              
              if (organizationIndex != -1) {
                organizationCollectionImages.removeAt(organizationIndex);
                
                // Adjust selectedImageIndex if necessary
                int totalImages = organizationCollectionImages.length + selectedImages.length;
                if (selectedImageIndex >= totalImages) {
                  selectedImageIndex = totalImages > 0 ? totalImages - 1 : 0;
                }
                
                setMainImage();
                mediaController.text = totalImages == 0 ? "" : "$totalImages images";
              }
              EasyLoading.dismiss();
            }
          },
        ));
  }
  void setMainImage() {
    setState(() {
      mainImage = null;
      isVideo=false;
      int localIndex = selectedImageIndex - organizationCollectionImages.length;

      if (selectedImageIndex >= 0 && selectedImageIndex < organizationCollectionImages.length) {
        if (organizationCollectionImages[selectedImageIndex].imageLink?.isNotEmpty == true) {
          mainImage = File(organizationCollectionImages[selectedImageIndex].imageLink!);
          if (organizationCollectionImages[selectedImageIndex].videoThumbnail?.isNotEmpty == true) {
            mainImage = File(organizationCollectionImages[selectedImageIndex].videoThumbnail!);
             isVideo=true;
          }
        }
      } else if (localIndex >= 0 && localIndex < selectedImages.length) {
        if (selectedImages[localIndex].displayFile.path.isNotEmpty) {
          mainImage = selectedImages[localIndex].displayFile;
          isVideo=selectedImages[localIndex].isVideo;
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
                selectedImageIndex = 0;
                setMainImage();
                var itemCount = mainContext.read<IndividualCollectionViewBloc>().itemCount;
                _formKey.currentState?.reset();
                setState(() {});
                itemNumberController.text = "1 of 1";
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
    final bloc = context.read<IndividualCollectionViewBloc>();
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
    
   _saveToBuffers(currentIndex);
   currentIndex = newIndex;
   selectedImageIndex = 0;
    
    setState(() {
      isInitializing = true;
      var itemCount = context.read<IndividualCollectionViewBloc>().itemCount;
      print("${currentIndex + 1} of ${itemCount.toString()}");
      _formKey.currentState?.reset();
      itemNumberController.text = "${currentIndex + 1} of ${itemCount.toString()}";
      
      _loadFromBuffers(currentIndex);
      setMainImage();

      Future.delayed(Duration(milliseconds: 100), () {
        isInitializing = false;
        isAnyThingUpdateForItem = false;
        isAnyThingUpdate = false;
      });
    });

    return true;
  }

  void _loadFromBuffers(int index) {
    nameController.text = nameList ?? "";
    identifierController.text = identifierList ?? "";
    acquisitionController.text = acquisitionList ?? "";
    sourceController.text = sourceList ?? "";
    dateController.text = dateList ?? "";
    ownerController.text = ownerList ?? "";
    registerNoteController.text = registerNoteList ?? "";
    descriptionController.text = descriptionList ?? "";
    creatorController.text = creatorList ?? "";
    itemTitleController.text = itemTitleList ?? "";
    dateCreatedController.text = dateCreatedList ?? "";
    placeOfOriginController.text = placeOfOriginList ?? "";
    weightController.text = weightList ?? "";
    materialsController.text = materialsList ?? "";
    itemDetailsNotesController.text = itemDetailsNotesList ?? "";
    heightController.text = heightList ?? "";
    lengthController.text = lengthList ?? "";
    widthController.text = widthList ?? "";
    dimensionNoteController.text = dimensionNoteList ?? "";
    weightDimensionController.text = weightDimensionList ?? "KG";
    subCollectionController.text = subCollectionList ?? "";
    categoryController.text = categoryList ?? "";
    conditionController.text = conditionList ?? "";
    locationController.text = locationList ?? "";
    collectionDetailsNoteController.text = collectionDetailsNoteList ?? "";
    threeDimensionController.text = threeDimensionList ?? "";
    barcodeController.text = barcodeList ?? "";
    attachmentController.text = attachmentList ?? "";
  }

  void _saveToBuffers(int index) {
    nameList = nameController.text;
    identifierList = identifierController.text;
    acquisitionList = acquisitionController.text;
    sourceList = sourceController.text;
    dateList = dateController.text;
    ownerList = ownerController.text;
    registerNoteList = registerNoteController.text;
    descriptionList = descriptionController.text;
    creatorList = creatorController.text;
    itemTitleList = itemTitleController.text;
    dateCreatedList = dateCreatedController.text;
    placeOfOriginList = placeOfOriginController.text;
    weightList = weightController.text;
    materialsList = materialsController.text;
    itemDetailsNotesList = itemDetailsNotesController.text;
    heightList = heightController.text;
    lengthList = lengthController.text;
    widthList = widthController.text;
    dimensionNoteList = dimensionNoteController.text;
    weightDimensionList = weightDimensionController.text;
    subCollectionList = subCollectionController.text;
    categoryList = categoryController.text;
    conditionList = conditionController.text;
    locationList = locationController.text;
    collectionDetailsNoteList = collectionDetailsNoteController.text;
    threeDimensionList = threeDimensionController.text;
    barcodeList = barcodeController.text;
    attachmentList = attachmentController.text;
  }

  itemCountSetToVar() {
    var itemCount = context.read<IndividualCollectionViewBloc>().itemCount;

    itemNumberController.text = "1 of 1";
    // Ensure existing data is preserved and new slots are added
    // void ensureListLength<T>(
    //     T list, int requiredLength, T Function() createElement) {
    //   while (list.length < requiredLength) {
    //     list.add(createElement());
    //   }
    // }



    // Buffers for controllers removed from ensureListLength since they are single fields

    // ensureListLength(selectedDateCreated, itemCount, () => DateTime.now());
    // ensureListLength(moveThisItemsInOut, itemCount, () => null);
    // ensureListLength(moveThisItemsSource, itemCount, () => null);


    // selectedAttachments = List.generate(itemCount, (index) => []);
   /// ensureListLength(selectedDate, itemCount, () => DateTime.now());
  //  ensureListLength(barcodeData, itemCount, () => null);

    // Custom object initialization

    while (organizationCollectionObjects.length < itemCount) {
      organizationCollectionObjects.add(OrganizationCollectionImages());
    }
  /*  while (organizationCollectionDocuments.length < itemCount) {
      organizationCollectionDocuments.add(List.generate(0, (i) => OrganizationCollectionDocuments()));
    }*/

    // IndividualCollectionViewBloc-related data
    // var bloc = context.read<IndividualCollectionViewBloc>();
    // ensureListLength(bloc.acquisitionSelectedItem, itemCount, () => null);
    // ensureListLength(bloc.sourceSelectedItem, itemCount, () => null);
    // ensureListLength(bloc.ownerSelectedItem, itemCount, () => null);
    // ensureListLength(bloc.selectSubCollectionItem, itemCount, () => null);
    // ensureListLength(bloc.selectedCategoryData, itemCount, () => null);
    // ensureListLength(bloc.selectedConditionData, itemCount, () => null);
    // ensureListLength(bloc.locationSelectedItem, itemCount, () => null);
    // ensureListLength(bloc.collectionDataItems, itemCount, () => null);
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
            extra: context.read<IndividualCollectionViewBloc>().selectSubCollectionItem);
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
                        : (context.read<IndividualCollectionViewBloc>().collectionDataItems!= null)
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
    final items = context.read<IndividualCollectionViewBloc>().collectionDataItems;

    // Count the number of null objects in the list
    int nullCount = items.where((item) => item == null).length;
    int nullIndex = items.indexWhere((item) => item == null);
    return nullCount == 1 && nullIndex == currentIndex;
  }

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
                    isVideo = selectedImages[localIndex].isVideo;
                  }
                }

                int localIndex = index - organizationCollectionImages.length;
                var currentImageUrlCheck = (index >= selectedImages.length + (organizationCollectionImages.length))
                    ? "" : isOnlineImage
                    ? imageUrl : (localIndex >= 0 && localIndex < selectedImages.length)
                    ? selectedImages[localIndex].displayFile.path : "";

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
                        print("Index $index and selectedImageIndex: $selectedImageIndex and isanythingupdated $isAnyThingUpdateForItem");
                        setState(() {
                          selectedImageIndex = index;
                          setMainImage();
                        });
                        // await trySwitchIndex(index);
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
                                  color: selectedImageIndex == index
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
                                    : subImages((localIndex >= 0 && localIndex < selectedImages.length)
                                    ? selectedImages[localIndex].displayFile.path : "", 65),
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
                                deletePopUp(() {
                                  setState(() {
                                    // Code to handle the delete action
                                    if (isOnlineImage) {
                                      context.read<IndividualCollectionViewBloc>().add(IndividualDeleteFilesEvent(organizationCollectionImages[index]));
                                      organizationCollectionImages.removeAt(index);
                                    } else {
                                      int localIndex = index - organizationCollectionImages.length;
                                      if (localIndex >= 0 && localIndex < selectedImages.length) {
                                        selectedImages.removeAt(localIndex);
                                        // Also cleanup related video buffers if applicable
                                      }
                                    }

                                    // Adjust selectedImageIndex if it's now out of bounds
                                    int totalImages = organizationCollectionImages.length + selectedImages.length;
                                    if (selectedImageIndex >= totalImages) {
                                      selectedImageIndex = totalImages > 0 ? totalImages - 1 : 0;
                                    }

                                    setMainImage();

                                    // Update media count display
                                    mediaController.text = totalImages == 0 ? "" : "$totalImages images";
                                  });
                                  context.read<IndividualCollectionViewBloc>().add(IndividualAddFilesEvent(selectedImages));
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
                _showActionSheet(context);
            },
          ),
        ),
      ),
    );
  }

  setEditData() {
    isInitializing = true;
    var organizationChildCollection = [context.read<IndividualCollectionViewBloc>().editItem];

    context.read<IndividualCollectionViewBloc>().collectionDataItems = organizationChildCollection!;

    for (var i = 0; i < context.read<IndividualCollectionViewBloc>().collectionDataItems.length; i++) {
      context.read<IndividualCollectionViewBloc>().collectionDataItems[i]?.setOrganizationCollectionId = context.read<IndividualCollectionViewBloc>().organizationCollectionId;
    }

    for (var editIndex = 0; editIndex < (organizationChildCollection.length ?? 0); editIndex++) {
      var editItem = organizationChildCollection[editIndex];
      if (editItem != null) {
        isEditMode = true;
        final DateFormat formatter = DateFormat("dd MMM yyyy");
        DateTime collectionDate = editItem.collectionDate != null &&
            editItem.collectionDate!.isNotEmpty
            ? DateTime.parse(editItem.collectionDate!)
            : DateTime.now();
        selectedDate = collectionDate;

        //Media
        if ((editItem.organizationCollectionImages?.isNotEmpty ?? false) && editItem.organizationCollectionImages?.first != null) {
          organizationCollectionImages.addAll(editItem.organizationCollectionImages!);
        }

        if ((editItem.organizationCollectionObjects?.isNotEmpty ?? false) && editItem.organizationCollectionObjects?.first != null) {
         // organizationCollectionObjects = editItem.organizationCollectionObjects!=null?? OrganizationCollectionImages();
        }

        threeDimensionList= ((organizationCollectionObjects[editIndex].imageLink ?? "") == "") ? "" : "1 File";
        
        // Barcode
        barcodeList = editItem.organizationCollectionBarcodes != null ? "1 ${"label_barcode_header".tr()}" : "";
        barcodeData = editItem.organizationCollectionBarcodes;

        organizationCollectionDocuments = editItem.organizationCollectionDocuments ?? [];
        attachmentList= editItem.organizationCollectionDocuments!.isEmpty ? ""
            : "${editItem.organizationCollectionDocuments!.length} ${"attachment_header".tr()}";

        //Registration
        nameList = editItem.name ?? "";
        acquisitionList = editItem.acquisition?.name ?? "";
        context.read<IndividualCollectionViewBloc>().acquisitionSelectedItem = editItem.acquisition;
        
        identifierList = editItem.identifier ?? "";
        sourceList = "${editItem.sourceOrganization?.firstName ?? ""} ${editItem.sourceOrganization?.lastName ?? ""}";
        context.read<IndividualCollectionViewBloc>().sourceSelectedItem = editItem.sourceOrganization;

        dateList = formatter.format(selectedDate);
        descriptionList = editItem.description ?? "";
        
        ownerList = "${editItem.owner?.firstName ?? ""} ${editItem.owner?.lastName ?? ""}";
        context.read<IndividualCollectionViewBloc>().ownerSelectedItem = editItem.owner;
        
        registerNoteList = editItem.collectionNotes ?? "";

        // Dimensions
        heightList = editItem.collectionHeight.toString();
        widthList = editItem.collectionWidth.toString();
        lengthList = editItem.collectionLength.toString();
        dimensionNoteList = editItem.dimensionNotes ?? "";
        weightDimensionList = editItem.weightUnit ?? "KG";

        //Item Deatils
        creatorList = editItem.itemCreator ?? "";
        itemTitleList = editItem.itemTitle ?? "";
        dateCreatedList = editItem.itemDateCreated != null && editItem.itemDateCreated!.isNotEmpty
            ? formatter.format(DateTime.parse(editItem.itemDateCreated!)) : "";
        placeOfOriginList = editItem.itemPlaceOfOrigin ?? "";
        weightList = editItem.itemWeight ?? "";
        materialsList = editItem.itemMaterials ?? "";
        itemDetailsNotesList = editItem.itemDetailNotes ?? "";

        // Collection Detail
        if (editItem.organizationSubcollection == null) {
        //  subCollectionList = context.read<IndividualCollectionViewBloc>().selectSubCollectionItem?.subcollection ?? "";
          subCollectionChange(context.read<IndividualCollectionViewBloc>().selectSubCollectionItem);
        } else {
          subCollectionChange(editItem.organizationSubcollection);
        }

        context.read<IndividualCollectionViewBloc>().selectedCategoryData = editItem.organizationCollectionCategory;
        categoryList = editItem.organizationCollectionCategory?.category ?? "";
        
        context.read<IndividualCollectionViewBloc>().selectedConditionData = editItem.condition;
        conditionList = editItem.condition?.condition ?? "";
        
        context.read<IndividualCollectionViewBloc>().locationSelectedItem = editItem.organizationLocation;
        locationList = editItem.organizationLocation?.locationName ?? "";
        
        collectionDetailsNoteList = editItem.collectionDetailNotes ?? "";

        moveThisItemsSource = editItem.moveTo;
        print("move to value ${moveThisItemsSource}");
        moveThisItemsInOut = editItem.itemStatusType;
      } else {
        //  subCollectionList = context.read<IndividualCollectionViewBloc>().selectSubCollectionItem?.subcollection ?? "";
         subCollectionChange(context.read<IndividualCollectionViewBloc>().selectSubCollectionItem);
      }
    }
    
    currentIndex = 0;
    _loadFromBuffers(currentIndex);
    
    mediaController.text = selectedImages.isEmpty && organizationCollectionImages.isEmpty ? ""
        : "${selectedImages.where((item) => item.displayFile.path.isNotEmpty).length + (organizationCollectionImages.where((item) => item.imageLink?.isNotEmpty ?? true)).length} images";

    isAnyThingUpdate = false;
    isAnyThingUpdateForItem = false;
    context.read<BottomNavigationBloc>().isPageCollectionAddEdit = false;
    isInitializing = false;
  }

// Function to show CupertinoActionSheet
  void _showActionSheet(BuildContext context) {
    var maxMediaLimit = 10;
    if ((selectedImages.where((item) => item.displayFile.path.isNotEmpty).length + (organizationCollectionImages.where((item) => item.imageLink?.isNotEmpty ?? true)).length) >= maxMediaLimit) {
      showSnackBar(context, 'validation_msg_you_upload_media_item_count_limit'.tr());
      return;
    }
    var remainLimit = maxMediaLimit - (selectedImages.where((item) => item.displayFile.path.isNotEmpty).length + (organizationCollectionImages.where((item) => item.imageLink?.isNotEmpty ?? true)).length);

    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) => CupertinoActionSheet(
        title: Text('alt_dlg_select_option'.tr()),
        actions: <CupertinoActionSheetAction>[
          CupertinoActionSheetAction(
            onPressed: () {
              Navigator.pop(context);
              // _pickFromGallery(limit: remainLimit);
              _pickFromGallery();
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

  Future<void> _pickFromGallery() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile == null) return;


    print("pickedFile.path----- ${ pickedFile.path}");
    final compressedFile = await compressImage(filePath: pickedFile.path);

    selectedNewImageAdd(compressedFile);
    isAnyThingUpdate = true;
    isAnyThingUpdateForItem = true;
    context.read<BottomNavigationBloc>().isPageCollectionAddEdit = true;

    if (mounted) {
      setState(() {});
      context.read<IndividualCollectionViewBloc>().add(IndividualAddFilesEvent(selectedImages));
      setMainImage();
    }
  }

  // Function to take a photo using the camera
  Future<void> _pickFromCamera() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.camera);
    // await _picker.pickVideo(source: ImageSource.camera,maxDuration: const Duration(seconds: 10));

    if (pickedFile != null) {
      File image = File(pickedFile.path);
      File compressedImage = await compressImage(filePath: image.path);
      isAnyThingUpdate = true;
      isAnyThingUpdateForItem = true;
      context.read<BottomNavigationBloc>().isPageCollectionAddEdit = true;
      if (mounted) {
        setState(() {});

        selectedNewImageAdd(compressedImage);
        context.read<IndividualCollectionViewBloc>().add(IndividualAddFilesEvent(selectedImages));
        // }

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
        // Save thumbnail for displaying in UI

        print("current index at time of video : ${currentIndex}");

        isAnyThingUpdateForItem = true;
        print(video);
        if (thumbnail != null) {
          selectedNewImageAdd(thumbnail, isVideo: true, rawVideoFile: video);
          context.read<IndividualCollectionViewBloc>().currentThumbnail = thumbnail;
        }
        context.read<IndividualCollectionViewBloc>().add(IndividualAddFilesEvent(selectedImages));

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
    if (mainImage != null && mainImage!.path.isEmpty) {
      showSnackBar(context, "validation_select_image".tr());
      return;
    }
    // if (selectedImages.length > currentIndex &&
    //     selectedImages[currentIndex].displayFile.path.isEmpty) {
    //   showSnackBar(context, "validation_select_image".tr());
    //   return;
    // }
    if ((selectedAttachments.length + organizationCollectionDocuments.length) > 10) {
      showSnackBar(context, "you_can_select_up_to_attachment_only".tr());
      return;
    }
    if (_formKey.currentState!.validate()) {
    //  _saveToBuffers(currentIndex);
      EasyLoading.show(status: 'Saving...'.tr());
      try {
        List<File> allFiles = [];


          // if (mainImage != null && (!isOnlineUrl(mainImage?.path ?? ""))) {
          //   allFiles.add(mainImage!);
          // }
           for(int i=0;i<selectedImages.length;i++){
             if(selectedImages[i].isVideo ){
               allFiles.add(selectedImages[i].rawVideoFile!);
             }else{
               allFiles.add(selectedImages[i].displayFile);
             }
           }

        allFiles.addAll(selectedAttachments);
        // var param = CreateCollectionParams(
        //     name: nameController.text,
        //     organizationCollectionCategoryId: context.read<IndividualCollectionViewBloc>().selectedCategoryData!.id?.toInt() ?? 0,
        //     organizationSubcollectionId: context.read<IndividualCollectionViewBloc>().selectSubCollectionItem!.id?.toInt() ?? 0,
        //     collectionDate: DateUtil.formatDateToISO(selectedDate),
        //     description: descriptionController.text,
        //     collectionNote: registerNoteController.text,
        //     conditionId: context.read<IndividualCollectionViewBloc>().selectedConditionData!.id?.toString() ?? "",
        //     organizationLocationId: context.read<IndividualCollectionViewBloc>().locationSelectedItem!.id?.toInt() ?? 0,
        //     notes: registerNoteController.text,
        //     itemSource: context.read<IndividualCollectionViewBloc>().sourceSelectedItem!.firstName ?? "",
        //     object3dFileLink: organizationCollectionObjects[currentIndex].imageLink ?? "",
        //     barcodeLink: barcodeData?.id.toString() ?? "",
        //     identifier: identifierController.text,
        //     acquisitionId: context.read<IndividualCollectionViewBloc>().acquisitionSelectedItem!.id?.toString() ?? "",
        //     ownerId: context.read<IndividualCollectionViewBloc>().ownerSelectedItem!.id?.toString() ?? "",
        //     collectionHeight: heightController.text,
        //     collectionLength: lengthController.text,
        //     collectionWidth: widthController.text,
        //     collectionHeightDimension: commonValue,
        //     collectionLengthDimension: commonValue,
        //     collectionWidthDimension: commonValue,
        //     collectionDetailNotes: collectionDetailsNoteController.text,
        //     dimensionNotes: dimensionNoteController.text,
        //     itemCreator: creatorController.text,
        //     itemTitle: itemTitleController.text,
        //     weightUnit: weightDimensionController.text,
        //     itemDateCreated: DateUtil.formatDateToISO(selectedDateCreated),
        //     itemPlaceOfOrigin: placeOfOriginController.text,
        //     itemWeight: weightController.text,
        //     itemMaterials: materialsController.text,
        //     itemDetailNotes: itemDetailsNotesController.text,
        //     itemTypeId: context.read<IndividualCollectionViewBloc>().itemTypeSelectedItem!.id?.toString() ?? "",
        //     parentCollectionId: context.read<IndividualCollectionViewBloc>().parentSetListDataItem?.id?.toString() ?? "",
        //     sourceOrganizationId: context.read<IndividualCollectionViewBloc>().sourceSelectedItem!.id.toString() ?? "",
        //     itemStatusId: moveThisItemsInOut?.id.toString(),
        //     isVideo: false, // Add this
        //     files: allFiles,
        //     moveTo: '${moveThisItemsInOut == null ? "" : moveThisItemsInOut?.statusType == "IN" ? "IN" : moveThisItemsSource?.id.toString() ?? ""}'
        // );
        print("All files to upload: ${allFiles.length}");
        var paramEdit = UpdateCollectionParams(
          id: context.read<IndividualCollectionViewBloc>().organizationCollectionId ?? 0, //context.read<IndividualCollectionViewBloc>().editItem?.id ?? 0,
          name: nameController.text,
          organizationCollectionCategoryId: context.read<IndividualCollectionViewBloc>().selectedCategoryData!.id?.toInt() ?? 0,
          organizationSubcollectionId: context.read<IndividualCollectionViewBloc>().selectSubCollectionItem!.id?.toInt() ?? 0,
          collectionDate: DateUtil.formatDateToISO(selectedDate),
          description: descriptionController.text,
          object3dFileLink: organizationCollectionObjects[currentIndex].imageLink ?? "",
          barcodeLink: barcodeData?.id.toString() ?? "",
          collectionNote: registerNoteController.text,
          conditionId: context.read<IndividualCollectionViewBloc>().selectedConditionData!.id?.toInt(),
          organizationLocationId: context.read<IndividualCollectionViewBloc>().locationSelectedItem!.id?.toInt() ?? 0,
          itemSource: context.read<IndividualCollectionViewBloc>().sourceSelectedItem!.firstName ?? "",
          identifier: identifierController.text,
          acquisitionId: context.read<IndividualCollectionViewBloc>().acquisitionSelectedItem!.id?.toString() ?? "",
          ownerId: context.read<IndividualCollectionViewBloc>().ownerSelectedItem!.id!.toInt(),
          collectionHeight: double.parse(heightController.text.trim().toString()),
          collectionLength: double.parse(lengthController.text.trim()),
          collectionWidth: double.parse(widthController.text.trim()),
          collectionHeightDimension: commonValue,
          collectionLengthDimension: commonValue,
          collectionWidthDimension: commonValue,
          collectionDetailNotes: collectionDetailsNoteController.text,
          dimensionNotes: dimensionNoteController.text,
          itemCreator: creatorController.text,
          itemTitle: itemTitleController.text,
          weightUnit: weightDimensionController.text,
          itemDateCreated: DateUtil.formatDateToISO(selectedDateCreated),
          itemPlaceOfOrigin: placeOfOriginController.text,
          itemWeight: weightController.text,
          itemMaterials: materialsController.text,
          itemDetailNotes: itemDetailsNotesController.text,
          itemTypeId: context.read<IndividualCollectionViewBloc>().itemTypeSelectedItem!.id,
          parentCollectionId: null,
          sourceOrganizationId: context.read<IndividualCollectionViewBloc>().sourceSelectedItem!.id?.toInt(),
          docDeletedFiles: context.read<IndividualCollectionViewBloc>().deleteOrganizationCollectionDocuments,
          imageDeletedFiles: context.read<IndividualCollectionViewBloc>().delelteOrganizationCollectionImages,
          files: allFiles,
          itemStatusId: moveThisItemsInOut?.id.toString(),
          moveTo: moveThisItemsInOut == null ? null : moveThisItemsInOut?.statusType == "IN" ? 0 : moveThisItemsSource?.id,
            isVideo:  false,
        );
          context.read<IndividualCollectionViewBloc>().add(IndividualUpdateCollectionDataEvent(paramEdit));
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

  // Function to pick a file
  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom, // Restrict to custom file types
      allowedExtensions: ['png', 'jpg', 'jpeg', 'gif', 'bmp', 'webp', 'tiff', 'heic'], // Allow only PDF files
    );

    if (result != null) {
      File file = await compressImage(filePath: result.files.single.path!);
      if (mounted) {
        setState(() {});
        selectedNewImageAdd(file);
        context.read<IndividualCollectionViewBloc>().add(IndividualAddFilesEvent(selectedImages));
        setMainImage();
      }
    }
  }


  // Function to pick a video file
  Future<void> _pickVideoFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.video, // Restrict to custom file types, // Allow only PDF files
    );
    if (result != null) {
      File file = File(result.files.single.path!);
     final trimVideoPathResult =  await context.pushNamed(TrimmerView.name,extra: {"videoFile":file});

        if(trimVideoPathResult!=null){
          print("File path---->${trimVideoPathResult}");
          File trimVideoFile = trimVideoPathResult as File;
          File? thumbnail = await generateVideoThumbnail(trimVideoFile);
          isAnyThingUpdate = true;
          isAnyThingUpdateForItem = true;
          context.read<BottomNavigationBloc>().isPageCollectionAddEdit = true;
          if (mounted) {
            setState(() {});
            isAnyThingUpdateForItem = true;
            //print(video);
            if (thumbnail != null) {
              selectedNewImageAdd(thumbnail, isVideo: true, rawVideoFile: trimVideoFile);
              context.read<IndividualCollectionViewBloc>().currentThumbnail = thumbnail;
            }
            context.read<IndividualCollectionViewBloc>().add(IndividualAddFilesEvent(selectedImages));
            setMainImage();
          }


        }

     // File file = await compressImage(filePath: result.files.single.path!);
     //  if (mounted) {
     //    setState(() {});
     //    selectedNewImageAdd(file);
     //    context.read<IndividualCollectionViewBloc>().add(IndividualAddFilesEvent(selectedImages));
     //    setMainImage();
     //  }
    }
  }

  selectedNewImageAdd(File newImage, {bool isVideo = false, File? rawVideoFile}) {
    if (mainImage?.path.isEmpty ?? false) {
      mainImage = null;
    }
    for (var i = 0; i < organizationCollectionImages.length; i++) {
      if (organizationCollectionImages[i].imageLink?.isEmpty ?? false) {
        organizationCollectionImages[i].setImageLink = newImage.path;
        // isAnyThingUpdateForItem = true;
        return;
      }
    }

    print("new image path ${newImage.path}");
    for (var i = 0; i < selectedImages.length; i++) {
      if (selectedImages[i].displayFile.path.isEmpty) {
        selectedImages[i] = MediaItem(displayFile: newImage, isVideo: isVideo, rawVideoFile: rawVideoFile);
        return;
      }
    }
    selectedImages.add(MediaItem(displayFile: newImage, isVideo: isVideo, rawVideoFile: rawVideoFile));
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
    barcodeController.text = data != null ? "1 ${"label_barcode_header".tr()}" : "";
    barcodeList = barcodeController.text;
    isAnyThingUpdateForItem = true;
    setState(() {
      barcodeData = data;
    });
  }

  itemTypeChange(CollectionItemTypeListDataItem? itemTypeSelectedItem) {
    context.read<IndividualCollectionViewBloc>().itemTypeSelectedItem =
        itemTypeSelectedItem;
    itemTypeController.text = itemTypeSelectedItem?.name ?? "";
    _markItemAsChanged();
  }

  acquisitionChange(CollectionAcquisitionDataItems? acquisitionSelectedItem) {
    context.read<IndividualCollectionViewBloc>().acquisitionSelectedItem = acquisitionSelectedItem;
    acquisitionController.text = acquisitionSelectedItem?.name ?? "";
    acquisitionList = acquisitionController.text;
    _markItemAsChanged();
  }

  sourceChange(SourceDataItems? sourceSelectedItem) {
    context.read<IndividualCollectionViewBloc>().sourceSelectedItem = sourceSelectedItem;
    sourceController.text = "${sourceSelectedItem?.firstName ?? ""} ${sourceSelectedItem?.lastName ?? ""}";
    sourceList = sourceController.text;
    _markItemAsChanged();
  }

  ownerChange(SourceDataItems? ownerSelectedItem) {
    context.read<IndividualCollectionViewBloc>().ownerSelectedItem = ownerSelectedItem;
    ownerController.text = "${ownerSelectedItem?.firstName ?? ""} ${ownerSelectedItem?.lastName ?? ""}";
    ownerList = ownerController.text;
    _markItemAsChanged();
  }

  aquisitionChange(CollectionAcquisitionDataItems? aquisitionSelectedItem) {
    context.read<IndividualCollectionViewBloc>().acquisitionSelectedItem = aquisitionSelectedItem;
    acquisitionController.text = aquisitionSelectedItem?.name ?? "";
    acquisitionList = acquisitionController.text;
    _markItemAsChanged();
  }

  subCollectionChange(SubCollectionListDataItems? selectSubCollectionItem) {
    context.read<IndividualCollectionViewBloc>().selectSubCollectionItem = selectSubCollectionItem;
    subCollectionController.text = selectSubCollectionItem?.subcollection ?? "";
    subCollectionList = subCollectionController.text;
    _markItemAsChanged();
  }

  categoryChange(CreateCategoryData? selectedCategoryData) {
    context.read<IndividualCollectionViewBloc>().selectedCategoryData = selectedCategoryData;
    categoryController.text = selectedCategoryData?.category ?? "";
    categoryList = categoryController.text;
    _markItemAsChanged();
  }

  conditionChange(ConditionListDataItem? selectedConditionData) {
    context.read<IndividualCollectionViewBloc>().selectedConditionData = selectedConditionData;
    conditionController.text = selectedConditionData?.condition ?? "";
    conditionList = conditionController.text;
    _markItemAsChanged();
  }

  locationChange(CollectionLocationItems? locationSelectedItem) {
    context.read<IndividualCollectionViewBloc>().locationSelectedItem = locationSelectedItem;
    locationController.text = locationSelectedItem?.locationName ?? "";
    locationList = locationController.text;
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
              // if (isVideoList[in]) {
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

