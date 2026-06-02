// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tmo_institution/features/collection/collection_create_3D/data/models/CreateThreeDImage/UploadImageForThreeDData.dart';
import 'package:tmo_institution/features/collection/collection_create_3D/domain/usecases/update_photo_usecases.dart';

import 'package:tmo_institution/features/collection/collection_create_3D/presentation/bloc/collection_create_three_dimension_bloc.dart';
import 'package:tmo_institution/features/collection/collection_create_3D/presentation/bloc/collection_create_three_dimension_state.dart';
import 'package:tmo_institution/widgets/data_unavialble_widget.dart';
import 'package:tmo_institution/widgets/site_create/site_create_bottom_dot.dart';

import '../../../../../core/error/failures.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../../../collection_3D/presentation/bloc/collection_three_dimension_event.dart';
import '../../../collection_item/data/models/OrganizationCollectionImages.dart';
import '../bloc/collection_create_three_dimension_event.dart';
import 'collection_create_three_dimension_upload.dart';

class CollectionCreateThreeDimensionScreen extends StatefulWidget {
  static const String name = "CollectionCreateThreeDimension";

  const CollectionCreateThreeDimensionScreen({super.key});

  @override
  State<CollectionCreateThreeDimensionScreen> createState() =>
      _CollectionCreateThreeDimensionScreenState();
}

class _CollectionCreateThreeDimensionScreenState
    extends State<CollectionCreateThreeDimensionScreen> {
  final ImagePicker _picker = ImagePicker();
  bool isEditMode = false;
  Set<int> selectedFileIndices = {};
  File? selectedFile;
  int? selectedId;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    isEditMode =
        context.read<CollectionCreateThreeDimensionBloc>().editItem != null;

    print("uploaded--   ${context.read<CollectionCreateThreeDimensionBloc>().organizationCollectionImages.length}");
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
  Widget build(BuildContext context1) {
    return BlocConsumer<CollectionCreateThreeDimensionBloc,
        CollectionCreateThreeDimensionState>(
      builder: (context, state) {
        if (state is CollectionCreateThreeDimensionInitial) {}
        if (state is CollectionCreateThreeDimensionLoading) {
          // Show a loading indicator
          EasyLoading.show(status: 'Loading...'.tr());
        }
        return Scaffold(
          body: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                customHeader(),
                const SizedBox(height: 15),
                Center(
                  child: Text("label_txt_select_photos_for_three_d_file".tr(),
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontSize: 16, fontWeight: FontWeight.normal),
                      textAlign: TextAlign.center),
                ),
                const SizedBox(height: 25),
                const SizedBox(height: 16),
                (context
                            .read<CollectionCreateThreeDimensionBloc>()
                            .selectedFiles
                            .isEmpty &&
                        context
                            .read<CollectionCreateThreeDimensionBloc>()
                            .organizationCollectionImages
                            .isEmpty)
                    ? const DataUnavialbleWidget()
                    : gridView(context),
                SiteBottomDot(
                    currentIndex: 0,
                    totalCount: 2,
                    onBack: () {
                      context.pop();
                    },
                    onNext: () {
                      if (selectedFile != null) {
                        context.read<CollectionCreateThreeDimensionBloc>().add(
                            UpdateFilesForThreeDEvent(
                                AddPhotoThreeDParams(files: selectedFile)));
                      } else if (selectedId != null) {
                        context.read<CollectionCreateThreeDimensionBloc>().add(
                            UpdateFilesForThreeDEvent(
                                AddPhotoThreeDParams(imageId: selectedId)));
                      } else {
                        showSnackBar(context, "validation_select_image".tr());
                      }
                    }),
              ],
            ),
          ),
        );
      },
      listener: (BuildContext context,
          CollectionCreateThreeDimensionState state) async {
        EasyLoading.dismiss();
        if (state is CollectionCreateThreeDimensionLoading) {
          EasyLoading.show(status: "Loading...".tr());
        } else if (state is CollectionAddPhotoCreateThreeDimensionSuccess) {
          var threeUrl = await context.pushNamed(
              CollectionCreateThreeDimensionReviewScreen.name,
              queryParameters: {"taskId": state.addPhotoResponse.data!.taskId});
          if (threeUrl != null) {
            List<String> link = [];
            link.add(threeUrl as String);
            context.pop(link);
          }

          EasyLoading.dismiss();
        } else if (state is CollectionCreateThreeDimensionSuccess) {
          EasyLoading.dismiss();
        } else if (state is CollectionCreateThreeDimensionFailure) {
          EasyLoading.dismiss();
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBarNoInternet(context);
          }
        }
      },
    );
  }

  Widget gridView(BuildContext context) {
    final collectionCreateThreeDimensionBloc =
        context.read<CollectionCreateThreeDimensionBloc>();
    print(
        " selected file ${collectionCreateThreeDimensionBloc.selectedFiles.length}");
    print(
        " organizationCollectionImages ${collectionCreateThreeDimensionBloc.organizationCollectionImages.length}");

    // Combine organizationCollectionImages first (online images), then selectedFiles (local files)
    final List<dynamic> CreateThreeDimensionItems = [
      ...(collectionCreateThreeDimensionBloc
          .organizationCollectionImages), // Online images
      ...collectionCreateThreeDimensionBloc.selectedFiles // Local files
    ];

    return Expanded(
      child: GridView.builder(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
        itemCount: CreateThreeDimensionItems
            .length, // Total number of images (online + local)
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, // Number of columns
          crossAxisSpacing: 20, // Space between items horizontally
          mainAxisSpacing: 20, // Space between items vertically
        ),
        itemBuilder: (context, index) {
          bool isOnlineImage = index <
              (collectionCreateThreeDimensionBloc
                      .organizationCollectionImages.length ??
                  0);
          String? imageUrl;
          File? localFile;

          // if (collectionCreateThreeDimensionBloc.selectedFiles.isEmpty) {
          //   // Online image from organizationCollectionImages
          //   imageUrl = collectionCreateThreeDimensionBloc
          //       .organizationCollectionImages[index].imageLink;
          // } else {
          //   // Local image from selectedFiles
          //   localFile = collectionCreateThreeDimensionBloc.selectedFiles[index -
          //       (collectionCreateThreeDimensionBloc
          //               .organizationCollectionImages.length ??
          //           0)];
          // }
          if (isOnlineImage) {
            // Online image from organizationCollectionImages
            imageUrl = collectionCreateThreeDimensionBloc
                .organizationCollectionImages[index].imageLink;
          } else {
            // Local image from selectedFiles
            localFile = collectionCreateThreeDimensionBloc.selectedFiles[index -
                (collectionCreateThreeDimensionBloc
                        .organizationCollectionImages.length ??
                    0)];
          }

          print("url $imageUrl    file${localFile?.path}");
          bool isSelected = selectedFileIndices
              .contains(index); // Check if this file is selected

          return GestureDetector(
            onTap: () {
              setState(() {
                if (isSelected) {
                  selectedFile = null;
                  selectedId = null;
                  selectedFileIndices
                      .remove(index); // Deselect if already selected
                } else {
                  selectedFileIndices.clear();
                  if (CreateThreeDimensionItems[index]
                      is OrganizationCollectionImages) {
                    var data = CreateThreeDimensionItems[index]
                        as OrganizationCollectionImages;
                    selectedId = data.id?.toInt();
                  } else {
                    selectedFile = CreateThreeDimensionItems[index] as File;
                  }
                  selectedFileIndices.add(index);
                  // Select if not already selected
                }
              });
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
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: isOnlineImage
                        ? Image.network(
                            imageUrl ?? "",
                            fit: BoxFit.cover,
                            errorBuilder: (BuildContext context,
                                Object exception, StackTrace? stackTrace) {
                              return Text('Error'.tr());
                            },
                          )
                        : Image.file(
                            localFile!,
                            fit: BoxFit.cover,
                          ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: SizedBox(
                      width: 30, // Set the width of the Checkbox container
                      height: 30, // Set the height of the Checkbox container

                      child: Checkbox(
                        value: isSelected,
                        side: WidgetStateBorderSide.resolveWith((states) {
                          if (!states.contains(WidgetState.selected)) {
                            return const BorderSide(
                              color: Colors.blue, // Blue border when unselected
                              width: 2.0, // Border width
                            );
                          }
                          return const BorderSide(
                            color:
                                Colors.transparent, // No border when selected
                          );
                        }),
                        activeColor: Colors.blue, // Blue fill when selected

                        onChanged: (bool? value) {
                          setState(() {
                            if (value == true) {
                              selectedFileIndices.clear();
                              if (CreateThreeDimensionItems[index]
                                  is OrganizationCollectionImages) {
                                var data = CreateThreeDimensionItems[index]
                                    as OrganizationCollectionImages;
                                selectedId = data.id?.toInt();
                              } else {
                                selectedFile =
                                    CreateThreeDimensionItems[index] as File;
                              }
                              selectedFileIndices.add(index); // Select the file
                            } else {
                              selectedId = null;
                              selectedFile = null;
                              selectedFileIndices
                                  .remove(index); // Deselect the file
                            }
                          });
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget customHeader() {
    return SizedBox(
      height: 54,
      child: Stack(
        children: [
          SizedBox(
            width: 80,
            child: TextButton(
                onPressed: () {
                  context.pop();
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
                )),
          ),
          Center(
            child: Text(
                isEditMode
                    ? "label_txt_edit_three_d_object".tr()
                    : "label_txt_create_three_d_object".tr(),
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  bool isOnlineUrl(String url) {
    return url.startsWith('http://') || url.startsWith('https://');
  }
}
