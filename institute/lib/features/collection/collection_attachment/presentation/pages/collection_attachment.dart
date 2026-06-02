import 'dart:io';
import 'dart:math';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:tmo_institution/core/constant/images.dart';
import 'package:tmo_institution/core/util/show_snackbar.dart';
import 'package:tmo_institution/features/collection/collection_attachment/presentation/bloc/collection_attachment_bloc.dart';
import 'package:path/path.dart' as path;
import 'package:file_picker/file_picker.dart';
import 'package:tmo_institution/features/collection/collection_attachment/presentation/pages/collection_attachment_detail.dart';
import 'package:tmo_institution/widgets/common_class.dart';

import '../../../../../widgets/data_unavialble_widget.dart';

class CollectionAttachmentScreen extends StatefulWidget {
  static const String name = "CollectionAttachment";

  const CollectionAttachmentScreen({super.key});

  @override
  State<CollectionAttachmentScreen> createState() =>
      _CollectionAttachmentScreenState();
}

class _CollectionAttachmentScreenState
    extends State<CollectionAttachmentScreen> {
  final ImagePicker _picker = ImagePicker();
  bool isEditMode = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    isEditMode = context.read<CollectionAttachmentBloc>().editItem != null;
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CollectionAttachmentBloc, CollectionAttachmentState>(
      builder: (context, state) {
        if (state is CollectionAttachmentUpdated) {
          print("object");
        }
        if (state is CollectionAttachmentLoading) {
          // Show a loading indicator
          EasyLoading.show(status: 'Loading...'.tr());
        }
        return Scaffold(
          body: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                customHeader(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                  child: Text(
                    "attachment_header".tr(),
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                (context
                            .read<CollectionAttachmentBloc>()
                            .selectedFiles
                            .isEmpty &&
                        context
                            .read<CollectionAttachmentBloc>()
                            .organizationCollectionDocuments
                            .isEmpty)
                    ? const DataUnavialbleWidget()
                    : context.read<CollectionAttachmentBloc>().isGrid
                        ? gridView()
                        : listView(),
              ],
            ),
          ),
        );
      },
      listener: (BuildContext context, CollectionAttachmentState state) {
        if (state is CollectionAddAttachmentSuccess) {
          final collectionMediaBloc = context.read<CollectionAttachmentBloc>();
          if (state.addAttachmentResponse.data != null) {
            collectionMediaBloc.organizationCollectionDocuments
                .addAll(state.addAttachmentResponse.data ?? []);
          }

          EasyLoading.dismiss();
        } else if (state is CollectionAttachmenSuccess) {
          EasyLoading.dismiss();
        }
      },
    );
  }

  Widget listView() {
    // Fetch both selected files and online documents
    var selectedFiles = context.read<CollectionAttachmentBloc>().selectedFiles;
    var organizationDocuments = context
        .read<CollectionAttachmentBloc>()
        .organizationCollectionDocuments;

    return Expanded(
      child: Container(
        color: Theme.of(context).appBarTheme.backgroundColor,
        child: ListView.separated(
          // Count the total items in both lists
          itemCount: organizationDocuments.length + selectedFiles.length,
          itemBuilder: (context, index) {
            bool isDocument = index <
                organizationDocuments
                    .length; // Check if it's an online document

            // Set the fileName depending on whether it's an organization document or a selected file
            String fileName = isDocument
                ? path.basename(organizationDocuments[index].documentLink ??
                    'unknown_document'.tr())
                : path.basename(
                    selectedFiles[index - organizationDocuments.length].path);

            return GestureDetector(
              onTap: () async {
                if (isDocument) {
                  // Handle online document tap
                  var documentLink = organizationDocuments[index].documentLink;
                  if (documentLink != null) {
                    // Open the online document link or perform some action
                    print("Open document: $documentLink");
                    // Handle local file tap
                    var data = await context.pushNamed(
                      CollectionAttachmentDetailScreen.name,
                      extra: File(documentLink),
                    );
                    if (data is File) {
                      int? organizationCollectionImageIndex = context
                          .read<CollectionAttachmentBloc>()
                          .organizationCollectionDocuments
                          .indexWhere(
                              (image) => image.documentLink == data.path);

                      if (organizationCollectionImageIndex != -1) {
                        context.read<CollectionAttachmentBloc>().add(
                            DeleteFilesEvent(context
                                    .read<CollectionAttachmentBloc>()
                                    .organizationCollectionDocuments[
                                organizationCollectionImageIndex]));
                      }
                    }
                    if (data is File) {
                      context
                          .read<CollectionAttachmentBloc>()
                          .add(RemoveFileEvent(data));
                    }
                  }
                } else {
                  // Handle local file tap
                  var data = await context.pushNamed(
                    CollectionAttachmentDetailScreen.name,
                    extra: selectedFiles[index - organizationDocuments.length],
                  );
                  if (data is File) {
                    context
                        .read<CollectionAttachmentBloc>()
                        .add(RemoveFileEvent(data));
                  }
                }
              },
              child: Container(
                color: CommonClass.getColorForIndex(context, index),
                padding: const EdgeInsets.fromLTRB(25, 16, 25, 16),
                child: Text(
                  fileName,
                  style: Theme.of(context).textTheme.labelLarge,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            );
          },
          separatorBuilder: (context, index) {
            return const Divider(
              height: 2,
              color: Colors.transparent,
            );
          },
        ),
      ),
    );
  }

  Widget gridView() {
    // Combine the two lists but ensure organizationCollectionDocuments come first
    final combinedFiles = [
      ...context
          .read<CollectionAttachmentBloc>()
          .organizationCollectionDocuments,
      ...context.read<CollectionAttachmentBloc>().selectedFiles,
    ];

    // Fetch both selected files and online documents
    var selectedFiles = context.read<CollectionAttachmentBloc>().selectedFiles;
    var organizationDocuments = context
        .read<CollectionAttachmentBloc>()
        .organizationCollectionDocuments;

    return Expanded(
      child: GridView.builder(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
        itemCount: combinedFiles.length, // Total number of items
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // Number of columns
          crossAxisSpacing: 20, // Space between items horizontally
          mainAxisSpacing: 20,
          childAspectRatio: 0.8, // Adjust as needed for item size
        ),
        itemBuilder: (context, index) {
          double screenWidth = MediaQuery.of(context).size.width - 60;
          double iconSize = screenWidth / 2;

          bool isDocument = index <
              organizationDocuments.length; // Check if it's an online document
          String fileName = isDocument
              ? path.basename(organizationDocuments[index].documentLink ??
                  'unknown_document'.tr())
              : path.basename(
                  selectedFiles[index - organizationDocuments.length].path);

          return GestureDetector(
            onTap: () async {
              if (isDocument) {
                // Handle online document tap
                var documentLink = organizationDocuments[index].documentLink;
                if (documentLink != null) {
                  // Open the online document link or perform an action
                  print("Open document: $documentLink");
                  // Handle local file tap
                  var data = await context.pushNamed(
                    CollectionAttachmentDetailScreen.name,
                    extra: File(documentLink),
                  );
                  if (data is File) {
                    int? organizationCollectionImageIndex = context
                        .read<CollectionAttachmentBloc>()
                        .organizationCollectionDocuments
                        .indexWhere((image) => image.documentLink == data.path);

                    if (organizationCollectionImageIndex != -1) {
                      context.read<CollectionAttachmentBloc>().add(
                          DeleteFilesEvent(context
                                  .read<CollectionAttachmentBloc>()
                                  .organizationCollectionDocuments[
                              organizationCollectionImageIndex]));
                    }
                  }
                  if (data is File) {
                    context
                        .read<CollectionAttachmentBloc>()
                        .add(RemoveFileEvent(data));
                  }
                }
              } else {
                // Handle local file tap
                var data = await context.pushNamed(
                  CollectionAttachmentDetailScreen.name,
                  extra: selectedFiles[index - organizationDocuments.length],
                );
                if (data is File) {
                  context
                      .read<CollectionAttachmentBloc>()
                      .add(RemoveFileEvent(data));
                }
              }
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  decoration: const BoxDecoration(
                    color: Colors.transparent,
                  ),
                  child: ClipRRect(
                    child: SvgPicture.asset(
                      kPdfIcon, // Display the icon for PDFs
                      height: 80,
                      width: 80,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Flexible(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text(
                      textAlign: TextAlign.center,
                      fileName, // Adjusted to handle both types
                      style: Theme.of(context).textTheme.bodySmall,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                  ),
                ),
              ],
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
                final collectionAttachmentBloc =
                    context.read<CollectionAttachmentBloc>();
                final List<dynamic> attachmentItems = [
                  collectionAttachmentBloc.selectedFiles, // Local files
                  (collectionAttachmentBloc
                      .organizationCollectionDocuments), // Online images, or empty list if none
                  (collectionAttachmentBloc
                          .deleteOrganizationCollectionDocuments.isNotEmpty
                      ? collectionAttachmentBloc
                          .deleteOrganizationCollectionDocuments
                      : []), // Delete Online images
                ];
                context.pop(attachmentItems);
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
                  icon: Icon(
                      context.read<CollectionAttachmentBloc>().isGrid
                          ? Icons.view_list
                          : Icons.grid_view,
                      color: Colors.blue),
                  onPressed: () {
                    context.read<CollectionAttachmentBloc>().isGrid =
                        !(context.read<CollectionAttachmentBloc>().isGrid);
                    context
                        .read<CollectionAttachmentBloc>()
                        .add(ToggleViewEvent());
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.add, color: Colors.blue),
                  onPressed: () {
                    _pickFile();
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

  // Function to pick a file
  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom, // Restrict to custom file types
      allowedExtensions: ['pdf'], // Allow only PDF files
    );

    if (result != null) {

      if(result.files.single.path!.endsWith('.pdf')){
        File file = File(result.files.single.path!);
        context.read<CollectionAttachmentBloc>().add(AddFileEvent(file));
      }else{
        showSnackBar(context, "Invalid file type. Please select a pdf.");
      }


      // if (isEditMode) {
      //   BlocProvider.of<CollectionAttachmentBloc>(context)
      //       .add(UpdateFilesEvent([file]));
      // } else {

      // }
    }
  }
}
