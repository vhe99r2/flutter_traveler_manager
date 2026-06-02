// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/util/show_snackbar.dart';
import 'package:tmo_institution/features/collection/collection_3D/presentation/bloc/collection_three_dimension_bloc.dart';
import 'package:tmo_institution/features/collection/collection_3D/presentation/bloc/collection_three_dimension_event.dart';
import 'package:tmo_institution/features/collection/collection_3D/presentation/bloc/collection_three_dimension_state.dart';
import 'package:tmo_institution/features/collection/collection_3D_detail/presentation/pages/collection_three_dimension_detail.dart';
import 'package:tmo_institution/features/collection/collection_create_3D/presentation/pages/collection_create_three_dimension.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/OrganizationCollectionImages.dart';
import 'package:tmo_institution/widgets/collection/model_viewer_widget.dart';
import 'package:tmo_institution/widgets/data_unavialble_widget.dart';

class CollectionThreeDimensionScreen extends StatefulWidget {
  static const String name = "CollectionThreeDimension";

  const CollectionThreeDimensionScreen({super.key});

  @override
  State<CollectionThreeDimensionScreen> createState() =>
      _CollectionThreeDimensionScreenState();
}

class _CollectionThreeDimensionScreenState
    extends State<CollectionThreeDimensionScreen> {
  final ImagePicker _picker = ImagePicker();
  bool isEditMode = false;
  late final String nameOfItem;
  bool _initialized = false;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    isEditMode = context.read<CollectionThreeDimensionBloc>().editItem != null;
    print(
        "${context.read<CollectionThreeDimensionBloc>().organizationCollectionImages.length}");
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      final args = GoRouterState.of(context).extra as List;
      nameOfItem = args[4] as String;
      _initialized = true;
    }
    print("linr 50--->>> ${context.read<CollectionThreeDimensionBloc>().selectedFiles.length}");
    print(nameOfItem);
    ModalRoute.of(context)?.addScopedWillPopCallback(() async {
      // Handle iOS swipe back or back button press here
      print("User triggered back or swipe event");
      return true; // Allow the navigation
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CollectionThreeDimensionBloc,
        CollectionThreeDimensionState>(
      builder: (context, state) {
        if (state is CollectionThreeDimensionInitial) {}
        if (state is CollectionThreeDimensionLoading) {
          // Show a loading indicator
          EasyLoading.show(status: 'Loading...'.tr());
        }
        return Scaffold(
          body: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                customHeader(context),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                  child: Text(
                    "label_three_d_objects".tr(),
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                context
                        .read<CollectionThreeDimensionBloc>()
                        .threeDimensionCollection
                        .isEmpty
                    ? const DataUnavialbleWidget()
                    : gridView(context)
              ],
            ),
          ),
        );
      },
      listener: (BuildContext context, CollectionThreeDimensionState state) {
        if (state is CollectionAddPhotoThreeDimensionSuccess) {
          final collectionThreeDimensionBloc =
              context.read<CollectionThreeDimensionBloc>();
          if (state.addPhotoResponse.data != null) {
            collectionThreeDimensionBloc.threeDimensionCollection
                .addAll(state.addPhotoResponse.data ?? []);
          }

          EasyLoading.dismiss();
        } else if (state is CollectionThreeDimensionSuccess) {
          EasyLoading.dismiss();
        } else if(state is UploadThreeDimensionSuccess){
          EasyLoading.dismiss();
          context
              .read<CollectionThreeDimensionBloc>()
              .threeDimensionCollection
              .add(
            OrganizationCollectionImages(
                imageLink: state.response.data?.url),
          );
        }
        else if (state is CollectionThreeDimensionFailure) {
          EasyLoading.dismiss();
          try{
            if(state.failure is NetworkFailure){
              showSnackBarNoInternet(context);
            }
          }catch(e){

          }

        }
      },
    );
  }

  Widget gridView(BuildContext context) {
    final collectionThreeDimensionBloc =
        context.read<CollectionThreeDimensionBloc>();

    // Combine threeDimensionCollection first (online images), then selectedThreeDimensionFiles (local files)
    final List<OrganizationCollectionImages> threeDimensionItems =
        collectionThreeDimensionBloc.threeDimensionCollection;

    return Expanded(
      child: GridView.builder(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
        itemCount: threeDimensionItems
            .length, // Total number of images (online + local)
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // Number of columns
          crossAxisSpacing: 20, // Space between items horizontally
          mainAxisSpacing: 20, // Space between items vertically
        ),
        itemBuilder: (context, index) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: ModelViewerWidget(
                      modelUrl: threeDimensionItems[index].imageLink ?? ""),
                ),
              ),
              const SizedBox(height: 10),
              TextButton(
                  onPressed: () async {
                    final collectionThreeDimensionBloc =
                        context.read<CollectionThreeDimensionBloc>();
                    var selectedThreeDimension = collectionThreeDimensionBloc
                        .threeDimensionCollection[index];

                    var data = await context.pushNamed(
                        CollectionThreeDimensionDetailScreen.name,
                        extra: [
                          collectionThreeDimensionBloc.organizationCollectionImages,
                          collectionThreeDimensionBloc.threeDimensionCollection,
                          collectionThreeDimensionBloc.editItem,
                          selectedThreeDimension,
                          nameOfItem
                        ]);
                    if (data != null) {
                      var selectedThreeDimension =
                          (data as OrganizationCollectionImages);
                      collectionThreeDimensionBloc
                          .add(RemoveFileEvent(selectedThreeDimension));
                    }
                  },
                  child: Text(
                    'btn_three_d_objects_go_to_details'.tr(),
                    style: const TextStyle(color: Colors.blue),
                  ))
            ],
          );
        },
      ),
    );
  }

  Widget customHeader(BuildContext context) {
    return SizedBox(
      height: 54,
      child: Stack(
        children: [
          SizedBox(
            width: 80,
            child: TextButton(
              onPressed: () {
                if (mounted) {
                  final collectionThreeDimensionBloc =
                      context.read<CollectionThreeDimensionBloc>();
                  final List<dynamic> ThreeDimensionItems = [
                    (collectionThreeDimensionBloc.threeDimensionCollection),
                    collectionThreeDimensionBloc
                        .organizationCollectionImages, // Local files
                    // Online images, or empty list if none
                    (collectionThreeDimensionBloc
                            .delelteOrganizationCollectionImages.isNotEmpty
                        ? collectionThreeDimensionBloc
                            .delelteOrganizationCollectionImages
                        : []), // Delete Online images
                  ];
                  context.pop(ThreeDimensionItems);
                }
              },
              child: Stack(
                alignment: Alignment.centerLeft,
                children: [
                  const Positioned(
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
                      style: const TextStyle(
                        color: Colors.blue,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Row(
              mainAxisSize: MainAxisSize
                  .min, // Makes the row only as wide as its children
              children: [
                IconButton(
                  icon: (context
                              .read<CollectionThreeDimensionBloc>()
                              .threeDimensionCollection
                              .length !=
                          1)
                      ? const Icon(Icons.add, color: Colors.blue)
                      : Text(
                          "btn_save".tr(),
                          style: const TextStyle(color: Colors.blue),
                        ),
                  onPressed: () async {
                    if (context
                            .read<CollectionThreeDimensionBloc>()
                            .threeDimensionCollection
                            .length !=
                        1) {
                      _selectOption3DImage();
                    } else {


                      if (mounted) {
                        final collectionThreeDimensionBloc =
                            context.read<CollectionThreeDimensionBloc>();
                        final List<dynamic> ThreeDimensionItems = [
                          (collectionThreeDimensionBloc
                              .threeDimensionCollection),
                          collectionThreeDimensionBloc
                              .organizationCollectionImages, // Local files
                          // Online images, or empty list if none
                          (collectionThreeDimensionBloc
                                  .delelteOrganizationCollectionImages
                                  .isNotEmpty
                              ? collectionThreeDimensionBloc
                                  .delelteOrganizationCollectionImages
                              : []), // Delete Online images
                        ];
                        context.pop(ThreeDimensionItems);
                      }
                    }

                    // Add your onPressed action here
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  bool isOnlineUrl(String url) {
    return url.startsWith('http://') || url.startsWith('https://');
  }

  _selectOption3DImage(){
    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) => CupertinoActionSheet(
        title: Text('select_3d_object'.tr()),
        actions: <CupertinoActionSheetAction>[
          CupertinoActionSheetAction(
            onPressed: () {

              Navigator.pop(context);
              createFromPhoto();
            },
            child: Text('create_a_3D_object_from_a_photo.'.tr()),
          ),
          CupertinoActionSheetAction(
            onPressed: () {
              Navigator.pop(context);
             // _pickFromGallery();
              _pickFile();
            },
            child: Text('select_from_gallery'.tr()),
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
   void createFromPhoto() async{

    print("length-->>  ${context
        .read<CollectionThreeDimensionBloc>()
        .selectedFiles.length}");
     var threeDimentionData = await context.pushNamed(
         CollectionCreateThreeDimensionScreen.name,
         extra: [
           (context
               .read<CollectionThreeDimensionBloc>()
               .selectedFiles),
           context
               .read<CollectionThreeDimensionBloc>()
               .organizationCollectionImages,
           context
               .read<CollectionThreeDimensionBloc>()
               .editItem
         ]);
     if (threeDimentionData is List &&
         threeDimentionData.isNotEmpty) {
       var selectedLocalThreeDimention =
           threeDimentionData.first;

       if (selectedLocalThreeDimention != null) {
         context
             .read<CollectionThreeDimensionBloc>()
             .threeDimensionCollection
             .add(
           OrganizationCollectionImages(
               imageLink: selectedLocalThreeDimention),
         );
       }
     }
     setState(() {});
   }

  // Function to pick a file
  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.any,
    );

    if (result != null && result.files.single.path != null) {
      final file = File(result.files.single.path!);
      final ext = file.path.split('.').last.toLowerCase();
      if (!['glb', 'gltf', 'obj'].contains(ext)) {
        showSnackBar(context, "Unsupported 3D file format");
        return;
      }

      context
          .read<CollectionThreeDimensionBloc>()
          .add(Upload3dFilesEvent(file));
    }
  }



}
