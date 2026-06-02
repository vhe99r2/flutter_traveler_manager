import 'dart:async';
import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:path/path.dart' as path;
import 'package:flutter/material.dart';
import 'package:tmo_institution/core/util/show_snackbar.dart';
import 'package:tmo_institution/features/collection/collection_media_detail/presentation/bloc/collection_media_detail_bloc.dart';
import 'package:tmo_institution/features/collection/collection_media_detail/presentation/bloc/collection_media_detail_event.dart';
import 'package:tmo_institution/features/collection/collection_media_detail/presentation/bloc/collection_media_detail_state.dart';

class CollectionMediaDetailScreen extends StatefulWidget {
  static const String name = "CollectionMediaDetail";
  final File? showFile;

  const CollectionMediaDetailScreen({super.key, required this.showFile});

  @override
  State<CollectionMediaDetailScreen> createState() =>
      _CollectionMediaDetailScreenState();
}

class _CollectionMediaDetailScreenState
    extends State<CollectionMediaDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CollectionMediaDetailBloc, CollectionMediaDetailState>(
      builder: (context, state) {
        if (state is CollectionMediaDetailInitial) {}
        if (state is CollectionMediaDetailLoading) {
          // Show a loading indicator
          EasyLoading.show(status: 'Loading...'.tr());
        }
        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                customHeader(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Text(
                    path.basename(widget.showFile?.path ?? ""),
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: (widget.showFile != null &&
                              isOnlineUrl(widget.showFile!.path))
                          ? Image.network(
                              widget.showFile!
                                  .path, // Assuming path contains the URL for online images
                              fit: BoxFit.cover,
                              errorBuilder: (BuildContext context,
                                  Object exception, StackTrace? stackTrace) {
                                return Text('Error'.tr());
                              },
                            )
                          : Image.file(
                              widget.showFile!,
                              fit: BoxFit.cover,
                            ),
                    ),
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(5, 0, 5, 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: () {
                          deletePopUp(context);
                        },
                        child: Text(
                          'delete'.tr(),
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'btn_add_note'.tr(),
                          style: TextStyle(color: Colors.blue),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
      listener: (BuildContext context, CollectionMediaDetailState state) {
        if (state is CollectionAddPhotoMediaDetailSuccess) {
          final collectionMediaBloc = context.read<CollectionMediaDetailBloc>();
          if (state.addPhotoResponse.data != null) {
            collectionMediaBloc.organizationCollectionImages
                .addAll(state.addPhotoResponse.data ?? []);
          }
        } else if (state is CollectionMediaDetailDeleteSuccess) {
          EasyLoading.dismiss();
          context.pop(widget.showFile!);
        } else if (state is CollectionMediaDetailFailure) {
          showSnackBar(context, state.failure.props.first as String);

          EasyLoading.dismiss();
        }
      },
    );
  }

  Widget customHeader() {
    return SizedBox(
      height: 54,
      child: Stack(
        children: [
          TextButton(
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
                    'label_header_media'.tr(),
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
        ],
      ),
    );
  }

  deletePopUp(BuildContext mainContext) {
    return showCupertinoDialog(
      context: mainContext,
      builder: (context) => CupertinoAlertDialog(
        title: Text('alt_dlg_delete_image_title'.tr()),
        content: Text('alt_dlg_delete_image_description'.tr()),
        actions: <Widget>[
          CupertinoDialogAction(
            child: Text('cancel'.tr()),
            onPressed: () => Navigator.of(mainContext).pop(),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () {
              int? organizationCollectionImageIndex = mainContext
                  .read<CollectionMediaDetailBloc>()
                  .organizationCollectionImages
                  .indexWhere(
                      (image) => image.imageLink == widget.showFile!.path);

              if (organizationCollectionImageIndex != -1) {
                final bloc = mainContext.read<CollectionMediaDetailBloc>();

                // Check if the bloc is still open before adding the event
                if (!bloc.isClosed) {
                  bloc.add(DeleteFilesEvent(bloc.organizationCollectionImages[
                      organizationCollectionImageIndex]));
                } else {
                  print(
                      "delete image ----> ${mainContext.read<CollectionMediaDetailBloc>().isClosed}");
                }
              }
              // Check if the file exists in selectedFiles
              if (mainContext
                  .read<CollectionMediaDetailBloc>()
                  .selectedFiles
                  .contains(widget.showFile)) {
                final bloc = mainContext.read<CollectionMediaDetailBloc>();

                // Check if the bloc is still open before adding the event
                if (!bloc.isClosed) {
                  bloc.add(RemoveFileEvent(widget.showFile!));
                  Timer(const Duration(microseconds: 100), () {
                    mainContext.pop();
                  });
                }
              }

              Navigator.of(context).pop();
            },
            child: Text('delete'.tr()),
          ),
        ],
      ),
    );
  }

  bool isOnlineUrl(String url) {
    return url.startsWith('http://') || url.startsWith('https://');
  }
}
