// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';
import 'dart:math';
import 'package:easy_localization/easy_localization.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:tmo_institution/core/util/show_snackbar.dart';
import 'package:tmo_institution/features/collection/collection_media/presentation/bloc/collection_media_bloc.dart';
import 'package:tmo_institution/features/collection/collection_media_detail/presentation/pages/collection_media_detail.dart';
import 'package:tmo_institution/widgets/common_class.dart';
import '../../../../../widgets/data_unavialble_widget.dart';

class CollectionMediaScreen extends StatefulWidget {
  static const String name = "CollectionMedia";

  const CollectionMediaScreen({super.key});

  @override
  State<CollectionMediaScreen> createState() => _CollectionMediaScreenState();
}

class _CollectionMediaScreenState extends State<CollectionMediaScreen> {
  final ImagePicker _picker = ImagePicker();
  bool isEditMode = false;
  bool isSetOfItem=false;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    isEditMode = context.read<CollectionMediaBloc>().editItem != null;
    isSetOfItem=context.read<CollectionMediaBloc>().editItem?.itemType?.id==2?true:false;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    ModalRoute.of(context)?.addScopedWillPopCallback(() async {
      // Handle iOS swipe back or back button press here
      print("User triggered back or swipe event");
      return true; // Allow the navigation
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CollectionMediaBloc, CollectionMediaState>(
      builder: (context, state) {
        if (state is CollectionMediaInitial) {}
        if (state is CollectionMediaLoading) {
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
                  padding: EdgeInsets.fromLTRB(16, 0, 16, 0),
                  child: Text(
                    "label_header_media".tr(),
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                (context.read<CollectionMediaBloc>().selectedFiles.isEmpty &&
                        context
                            .read<CollectionMediaBloc>()
                            .organizationCollectionImages
                            .isEmpty)
                    ? const DataUnavialbleWidget()
                    : context.read<CollectionMediaBloc>().isGrid
                        ? gridView(context)
                        : listView(context)
              ],
            ),
          ),
        );
      },
      listener: (BuildContext context, CollectionMediaState state) {
        if (state is CollectionMediaUpdated) {
          print("CollectionMediaUpdated");
        } else if (state is CollectionAddPhotoMediaSuccess) {
          final collectionMediaBloc = context.read<CollectionMediaBloc>();
          if (state.addPhotoResponse.data != null) {
            collectionMediaBloc.organizationCollectionImages
                .addAll(state.addPhotoResponse.data ?? []);
          }

          EasyLoading.dismiss();
        } else if (state is CollectionMediaSuccess) {
          EasyLoading.dismiss();
        } else if (state is CollectionMediaDeleteSuccess) {
          EasyLoading.dismiss();
        } else if (state is CollectionMediaFailure) {
          EasyLoading.dismiss();
        }
      },
    );
  }

  // Widget listView(BuildContext context) {
  //   final collectionMediaBloc = context.read<CollectionMediaBloc>();
  //
  //   // Combine organizationCollectionImages first (online images), then selectedFiles (local files)
  //   final List<dynamic> mediaItems = [
  //     ...(collectionMediaBloc.organizationCollectionImages), // Online images
  //     ...collectionMediaBloc.selectedFiles // Local files
  //   ];
  //
  //   return Expanded(
  //     child: Container(
  //       color: Theme.of(context).appBarTheme.backgroundColor,
  //       child: ListView.separated(
  //         itemCount:
  //             mediaItems.length, // Total number of images (online + local)
  //         itemBuilder: (context, index) {
  //           bool isOnlineImage = index < (collectionMediaBloc.organizationCollectionImages.length);
  //           String? imageUrl;
  //           File? localFile;
  //           String imageName;
  //           String? videoThumbnail;
  //
  //           if (isOnlineImage) {
  //             // Online image from organizationCollectionImages
  //             imageUrl = collectionMediaBloc
  //                 .organizationCollectionImages[index].imageLink;
  //             videoThumbnail = collectionMediaBloc.organizationCollectionImages[index].videoThumbnail;
  //             imageName = imageUrl?.split('/').last ?? 'Unknown Image';
  //           } else {
  //             // Local image from selectedFiles
  //             localFile = collectionMediaBloc.selectedFiles[index -
  //                 (collectionMediaBloc.organizationCollectionImages.length ??
  //                     0)];
  //             imageName = path.basename(localFile.path);
  //           }
  //           var currectImageUrlCheck =
  //               isOnlineImage ? imageUrl : (localFile?.path ?? "");
  //           return GestureDetector(
  //             onTap: () async {
  //               if (mounted) {
  //                 var selectedMedia =
  //                     isOnlineImage ? File(imageUrl ?? "") : localFile;
  //                 if (selectedMedia?.path.isEmpty ?? true) {
  //                   _showActionSheet(context);
  //                   return;
  //                 }
  //                 var mediaData = await context
  //                     .pushNamed(CollectionMediaDetailScreen.name, extra: [
  //                   context.read<CollectionMediaBloc>().selectedFiles,
  //                   context
  //                       .read<CollectionMediaBloc>()
  //                       .organizationCollectionImages,
  //                   context.read<CollectionMediaBloc>().editItem,
  //                   selectedMedia
  //                 ]);
  //
  //                 if (mediaData != null) {
  //                   var selectedLocalImages = (mediaData as File);
  //                   context
  //                       .read<CollectionMediaBloc>()
  //                       .add(RemoveFileEvent(selectedLocalImages));
  //                 }
  //               }
  //             },
  //             child: Container(
  //               color: CommonClass.getColorForIndex(context, index),
  //               padding: const EdgeInsets.fromLTRB(25, 16, 25, 16),
  //               child: Row(
  //                 children: [
  //                   (currectImageUrlCheck?.isEmpty ?? true)
  //                       ? emptyView(50)
  //                       : ClipRRect(
  //                           child: isOnlineImage
  //                               ? subImages(imageUrl, 50)
  //                               : subImages(localFile?.path ?? "", 50)),
  //                   const SizedBox(width: 20),
  //                   Expanded(
  //                     child: Text(
  //                       imageName,
  //                       style: Theme.of(context).textTheme.labelLarge,
  //                       overflow: TextOverflow.ellipsis,
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           );
  //         },
  //         separatorBuilder: (context, index) {
  //           return const Divider(height: 1);
  //         },
  //       ),
  //     ),
  //   );
  // }
  Widget listView(BuildContext context) {
    final collectionMediaBloc = context.read<CollectionMediaBloc>();

    // Combine organizationCollectionImages first (online images), then selectedFiles (local files)
    final List<dynamic> mediaItems = [
      ...(collectionMediaBloc.organizationCollectionImages), // Online images
      ...collectionMediaBloc.selectedFiles // Local files
    ];

    return Expanded(
      child: Container(
        color: Theme.of(context).appBarTheme.backgroundColor,
        child: ListView.separated(
          itemCount: mediaItems.length, // Total number of images (online + local)
          itemBuilder: (context, index) {
            bool isOnlineImage = index < collectionMediaBloc.organizationCollectionImages.length;
            String? imageUrl;
            File? localFile;
            String imageName;
            String? videoThumbnail;

            if (isOnlineImage) {
              // Online image from organizationCollectionImages
              imageUrl = collectionMediaBloc.organizationCollectionImages[index].imageLink;
              videoThumbnail = collectionMediaBloc.organizationCollectionImages[index].videoThumbnail;
              imageName = imageUrl?.split('/').last ?? 'Unknown Image';
            } else {
              // Local image from selectedFiles
              localFile = collectionMediaBloc.selectedFiles[index - collectionMediaBloc.organizationCollectionImages.length];
              imageName = path.basename(localFile.path);
            }
            var currentImageUrlCheck = isOnlineImage ? imageUrl : (localFile?.path ?? "");

            return GestureDetector(
              onTap: () async {
                if (mounted) {
                  var selectedMedia = isOnlineImage ? File(imageUrl ?? "") : localFile;
                  if (selectedMedia?.path.isEmpty ?? true) {
                    _showActionSheet(context);
                    return;
                  }
                  var mediaData = await context.pushNamed(CollectionMediaDetailScreen.name, extra: [
                    context.read<CollectionMediaBloc>().selectedFiles,
                    context.read<CollectionMediaBloc>().organizationCollectionImages,
                    context.read<CollectionMediaBloc>().editItem,
                    selectedMedia
                  ]);

                  if (mediaData != null) {
                    var selectedLocalImages = (mediaData as File);
                    context.read<CollectionMediaBloc>().add(RemoveFileEvent(selectedLocalImages));
                  }
                }
              },
              child: Container(
                color: CommonClass.getColorForIndex(context, index),
                padding: const EdgeInsets.fromLTRB(25, 16, 25, 16),
                child: Row(
                  children: [
                    (currentImageUrlCheck?.isEmpty ?? true)
                        ? emptyView(50)
                        : SizedBox(
                      width: 50,
                      height: 50,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Stack(
                          children: [
                            isOnlineImage
                                ? subImages(imageUrl, 50, videoThumbnail: videoThumbnail)
                                : subImages(localFile?.path ?? "", 50),
                            if (videoThumbnail != null && videoThumbnail.isNotEmpty)
                              Positioned(
                                top: 5,
                                right: 5,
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
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Text(
                        imageName,
                        style: Theme.of(context).textTheme.labelLarge,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
          separatorBuilder: (context, index) {
            return const Divider(height: 1);
          },
        ),
      ),
    );
  }
  Widget gridView(BuildContext context) {
    final collectionMediaBloc = context.read<CollectionMediaBloc>();

    // Combine organizationCollectionImages first (online images), then selectedFiles (local files)
    final List<dynamic> mediaItems = [
      ...(collectionMediaBloc.organizationCollectionImages), // Online images
      ...collectionMediaBloc.selectedFiles // Local files
    ];

    return Expanded(
      child: GridView.builder(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
        itemCount: mediaItems.length, // Total number of images (online + local)
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // Number of columns
          crossAxisSpacing: 20, // Space between items horizontally
          mainAxisSpacing: 20, // Space between items vertically
        ),
        itemBuilder: (context, index) {
          bool isOnlineImage = index < collectionMediaBloc.organizationCollectionImages.length;
          String? imageUrl;
          File? localFile;
          String? videoThumbnail;

          if (isOnlineImage) {
            // Online image from organizationCollectionImages
            imageUrl = collectionMediaBloc.organizationCollectionImages[index].imageLink;
            videoThumbnail = collectionMediaBloc.organizationCollectionImages[index].videoThumbnail;
          } else {
            // Local image from selectedFiles
            localFile = collectionMediaBloc.selectedFiles[index - collectionMediaBloc.organizationCollectionImages.length];
          }
          var currentImageUrlCheck = isOnlineImage ? imageUrl : (localFile?.path ?? "");

          return GestureDetector(
            onTap: () async {
              if (mounted) {
                var selectedMedia = isOnlineImage ? File(imageUrl ?? "") : localFile;
                if (selectedMedia?.path.isEmpty ?? true) {
                  _showActionSheet(context);
                  return;
                }
                var mediaData = await context.pushNamed(CollectionMediaDetailScreen.name, extra: [
                  context.read<CollectionMediaBloc>().selectedFiles,
                  context.read<CollectionMediaBloc>().organizationCollectionImages,
                  context.read<CollectionMediaBloc>().editItem,
                  selectedMedia
                ]);

                if (mediaData != null) {
                  var selectedLocalImages = (mediaData as File);
                  context.read<CollectionMediaBloc>().add(RemoveFileEvent(selectedLocalImages));
                }
              }
            },
            child: Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: (currentImageUrlCheck?.isEmpty ?? true)
                  ? emptyView(150)
                  : ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Stack(
                  children: [
                    isOnlineImage
                        ? subImages(imageUrl, null, videoThumbnail: videoThumbnail)
                        : subImages(localFile?.path ?? "", null),
                    if (videoThumbnail != null && videoThumbnail.isNotEmpty)
                      Positioned(
                        top: 5,
                        right: 5,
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
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
  // Widget gridView(BuildContext context) {
  //   final collectionMediaBloc = context.read<CollectionMediaBloc>();
  //
  //   // Combine organizationCollectionImages first (online images), then selectedFiles (local files)
  //   final List<dynamic> mediaItems = [
  //     ...(collectionMediaBloc.organizationCollectionImages), // Online images
  //     ...collectionMediaBloc.selectedFiles // Local files
  //   ];
  //
  //   return Expanded(
  //     child: GridView.builder(
  //       padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
  //       itemCount: mediaItems.length, // Total number of images (online + local)
  //       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
  //         crossAxisCount: 2, // Number of columns
  //         crossAxisSpacing: 20, // Space between items horizontally
  //         mainAxisSpacing: 20, // Space between items vertically
  //       ),
  //       itemBuilder: (context, index) {
  //         bool isOnlineImage = index <
  //             (collectionMediaBloc.organizationCollectionImages.length ?? 0);
  //         String? imageUrl;
  //         File? localFile;
  //
  //         if (isOnlineImage) {
  //           // Online image from organizationCollectionImages
  //           imageUrl = collectionMediaBloc
  //               .organizationCollectionImages[index].imageLink;
  //         } else {
  //           // Local image from selectedFiles
  //           localFile = collectionMediaBloc.selectedFiles[index -
  //               (collectionMediaBloc.organizationCollectionImages.length ?? 0)];
  //         }
  //         var currectImageUrlCheck =
  //             isOnlineImage ? imageUrl : (localFile?.path ?? "");
  //         return GestureDetector(
  //           onTap: () async {
  //             if (mounted) {
  //               var selectedMedia =
  //                   isOnlineImage ? File(imageUrl ?? "") : localFile;
  //
  //               if (selectedMedia?.path.isEmpty ?? true) {
  //                 _showActionSheet(context);
  //                 return;
  //               }
  //               var mediaData = await context
  //                   .pushNamed(CollectionMediaDetailScreen.name, extra: [
  //                 context.read<CollectionMediaBloc>().selectedFiles,
  //                 context
  //                     .read<CollectionMediaBloc>()
  //                     .organizationCollectionImages,
  //                 context.read<CollectionMediaBloc>().editItem,
  //                 selectedMedia
  //               ]);
  //
  //               if (mediaData != null) {
  //                 var selectedLocalImages = (mediaData as File);
  //                 context
  //                     .read<CollectionMediaBloc>()
  //                     .add(RemoveFileEvent(selectedLocalImages));
  //               }
  //             }
  //           },
  //           child: Container(
  //             decoration: BoxDecoration(
  //               boxShadow: [
  //                 BoxShadow(
  //                   color: Colors.black.withOpacity(0.2),
  //                   spreadRadius: 2,
  //                   blurRadius: 5,
  //                   offset: const Offset(0, 3),
  //                 ),
  //               ],
  //             ),
  //             child: (currectImageUrlCheck?.isEmpty ?? true)
  //                 ? emptyView(150)
  //                 : ClipRRect(
  //                     borderRadius: BorderRadius.circular(12),
  //                     child: isOnlineImage
  //                         ? subImages(imageUrl, null)
  //                         : subImages(localFile?.path ?? "", null)),
  //           ),
  //         );
  //       },
  //     ),
  //   );
  // }

  // subImages(String? imageUrl, double? size) {
  //   return (isOnlineUrl(imageUrl ?? ""))
  //       ? Image.network(
  //           imageUrl ?? "",
  //           fit: BoxFit.cover,
  //           width: size ?? double.infinity,
  //           height: size ?? double.infinity,
  //           errorBuilder: (BuildContext context, Object exception,
  //               StackTrace? stackTrace) {
  //             return const Text('Error');
  //           },
  //         )
  //       : Image.file(
  //           File(imageUrl ?? ""),
  //           fit: BoxFit.cover,
  //           width: size ?? double.infinity,
  //           height: size ?? double.infinity,
  //         );
  // }
  subImages(String? imageUrl, double? size, {String? videoThumbnail}) {
    // Check if there's a video thumbnail available
    final String? displayUrl = (videoThumbnail != null && videoThumbnail.isNotEmpty)
        ? videoThumbnail
        : imageUrl;

    return (isOnlineUrl(displayUrl ?? ""))
        ? Image.network(
      displayUrl ?? "",
      fit: BoxFit.cover,
      width: size ?? double.infinity,
      height: size ?? double.infinity,
      errorBuilder: (BuildContext context, Object exception,
          StackTrace? stackTrace) {
        return const Text('Error');
      },
    )
        : Image.file(
      File(displayUrl ?? ""),
      fit: BoxFit.cover,
      width: size ?? double.infinity,
      height: size ?? double.infinity,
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
                  final collectionMediaBloc =
                      context.read<CollectionMediaBloc>();
                  final List<dynamic> mediaItems = [
                    collectionMediaBloc.selectedFiles, // Local files
                    (collectionMediaBloc
                        .organizationCollectionImages), // Online images, or empty list if none
                    (collectionMediaBloc
                            .delelteOrganizationCollectionImages.isNotEmpty
                        ? collectionMediaBloc
                            .delelteOrganizationCollectionImages
                        : []), // Delete Online images
                  ];
                  context.pop(mediaItems);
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
                  icon: Icon(
                      context.read<CollectionMediaBloc>().isGrid
                          ? Icons.view_list
                          : Icons.grid_view,
                      color: Colors.blue),
                  onPressed: () {
                    context.read<CollectionMediaBloc>().isGrid =
                        !(context.read<CollectionMediaBloc>().isGrid);
                    context.read<CollectionMediaBloc>().add(ToggleViewEvent());
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.add, color: Colors.blue),
                  onPressed: () {
                    if(isSetOfItem&&context.read<CollectionMediaBloc>().selectedFiles.isNotEmpty||context.read<CollectionMediaBloc>().organizationCollectionImages.isNotEmpty){
                       showSnackBar(context, 'validation_msg_you_cant_upload_media_set_of_item'.tr());
                       return;
                    }
                    if(context.read<CollectionMediaBloc>().selectedFiles.isEmpty &&
                        context.read<CollectionMediaBloc>().organizationCollectionImages.isEmpty){
                      _showActionSheet(context);
                      return;
                    }

                    if(!isSetOfItem)
                    _showActionSheet(context);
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

  Widget emptyView(double size) {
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
            onPressed: () {
              _showActionSheet(context);
            },

          ),
        ),
      ),
    );
  }

  // Function to show CupertinoActionSheet
  void _showActionSheet(BuildContext context) {
    var itemCount = context.read<CollectionMediaBloc>().itemCount;
    final collectionMediaBloc = context.read<CollectionMediaBloc>();
    var selectedImages = collectionMediaBloc.selectedFiles;

    if ((selectedImages.where((item) => item.path.isNotEmpty).length +
            collectionMediaBloc.organizationCollectionImages
                .where((item) => item.imageLink?.isNotEmpty ?? true)
                .length) >=
        itemCount) {
      showSnackBar(
          context, 'validation_msg_you_upload_media_item_count_limit'.tr());
      return;
    }
    var remainLimit = itemCount -
        (selectedImages.where((item) => item.path.isNotEmpty).length +
            collectionMediaBloc.organizationCollectionImages
                .where((item) => item.imageLink?.isNotEmpty ?? true)
                .length);

    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) => CupertinoActionSheet(
        title: Text('alt_dlg_select_option'.tr()),
        actions: <CupertinoActionSheetAction>[
          CupertinoActionSheetAction(
            onPressed: () {
              Navigator.pop(context);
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
          child: Text('dialog_btn_cancel'.tr()),
        ),
      ),
    );
  }

  // Function to pick images from gallery
  Future<void> _pickFromGallery({limit = 1}) async {
    List<XFile>? pickedFiles;

    if (limit == 1) {
      // Single image picker
      final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
          pickedFiles = [pickedFile];
        // Convert to list for uniformity
      }
    } else {
      // Multi-image picker
      pickedFiles = await _picker.pickMultiImage(limit: limit);
    }

    if (pickedFiles == null || pickedFiles.isEmpty) {
      return; // User cancelled or no image selected
    }

    List<File> selectedAssets =
        pickedFiles.map((pickedFile) => File(pickedFile.path)).toList();

    List<File> fileFutures = await Future.wait(
      selectedAssets.map((asset) async {
        return compressImage(filePath: asset.path);
      }).toList(),
    );
    var selectedImages = fileFutures;
    // for (int i = 0; i < selectedAssets.length; i++) {
    //   selectedImages.add(selectedAssets[i]);
    // }

    // if (isEditMode && selectedImages.isNotEmpty) {
    //   BlocProvider.of<CollectionMediaBloc>(context)
    //       .add(UpdateFilesEvent(fileFutures));
    // } else {
    for (int i = 0; i < selectedImages.length; i++) {
      context.read<CollectionMediaBloc>().add(AddFileEvent(selectedImages[i]));
    }
    // }
  }

  // Function to take a photo using the camera
  Future<void> _pickFromCamera() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.camera);

    if (pickedFile != null) {
      File image = File(pickedFile.path);
      File compressedImage = await compressImage(filePath: image.path);

      // if (isEditMode) {
      //   BlocProvider.of<CollectionMediaBloc>(context)
      //       .add(UpdateFilesEvent([compressedImage]));
      // } else {
      context.read<CollectionMediaBloc>().add(AddFileEvent(compressedImage));
      // }
    }
  }

  // Function to pick a file
  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom, // Restrict to custom file types
      allowedExtensions: [
        'png',
        'jpg',
        'jpeg',
      ], // Allow only PDF files
    );

    if (result != null) {
      File file = await compressImage(filePath: result.files.single.path!);
      // if (isEditMode) {
      //   BlocProvider.of<CollectionMediaBloc>(context)
      //       .add(UpdateFilesEvent([file]));
      // } else {
      context.read<CollectionMediaBloc>().add(AddFileEvent(file));
      // }
    }
  }

  Future<File> compressImage({
    required String filePath,
    int maxFileSizeMB = 2,
    int initialQuality = 90,
  }) async {
    File file = File(filePath);

    // Start compression with initial quality
    int quality = initialQuality;
    File? compressedFile = file;

    // Create a temporary file path for the compressed image with a unique name
    final dir = await getTemporaryDirectory();
    final timestamp = DateTime.now().millisecondsSinceEpoch; // Unique timestamp
    final randomString = Random().nextInt(10000); // Optional randomness
    final targetPath = path.join(
        dir.absolute.path, "temp_compressed_$timestamp$randomString.jpg");

    // Compress until the file is less than the max file size or quality is too low
    while (compressedFile!.lengthSync() > maxFileSizeMB * 1024 * 1024 &&
        quality > 0) {
      compressedFile = File((await FlutterImageCompress.compressAndGetFile(
        file.path,
        targetPath,
        quality: quality,
      ))!
          .path);
      // Decrease quality for next attempt if needed
      quality -= 10;
    }

    return compressedFile;
  }

  bool isOnlineUrl(String url) {
    return url.startsWith('http://') || url.startsWith('https://');
  }
}
