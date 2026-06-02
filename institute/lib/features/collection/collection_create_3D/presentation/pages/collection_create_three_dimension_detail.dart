import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:path/path.dart' as path;
import 'package:flutter/material.dart';

class CollectionCreateThreeDimensionDetailScreen extends StatefulWidget {
  static const String name = "CollectionCreateThreeDimensionDetail";
  final File? showFile;

  const CollectionCreateThreeDimensionDetailScreen(
      {super.key, required this.showFile});

  @override
  State<CollectionCreateThreeDimensionDetailScreen> createState() =>
      _CollectionCreateThreeDimensionDetailScreenState();
}

class _CollectionCreateThreeDimensionDetailScreenState
    extends State<CollectionCreateThreeDimensionDetailScreen> {
  @override
  Widget build(BuildContext context) {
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
                          errorBuilder: (BuildContext context, Object exception,
                              StackTrace? stackTrace) {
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
                      deletePopUp();
                    },
                    child: Text(
                      'delete'.tr(),
                      style: const TextStyle(color: Colors.red),
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'btn_add_note'.tr(),
                      style: const TextStyle(color: Colors.blue),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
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
                    'label_create_three_dimension'.tr(),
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

  deletePopUp() {
    return showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text('alt_dlg_delete_image_title'.tr()),
        content: Text('alt_dlg_delete_image_description'.tr()),
        actions: <Widget>[
          CupertinoDialogAction(
            child: Text('dialog_btn_cancel'.tr()),
            onPressed: () => Navigator.of(context).pop(),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () {
              Navigator.of(context).pop();
              context.pop(widget.showFile!);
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
