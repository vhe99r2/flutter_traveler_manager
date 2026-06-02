import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:path/path.dart' as path;
import 'package:flutter/material.dart';
import 'package:tmo_institution/features/collection/collection_barcode/presentation/bloc/collection_barcode_bloc.dart';

class CollectionBarcodeDetailScreen extends StatefulWidget {
  static const String name = "CollectionBarcodeDetail";
  final File? showFile;

  const CollectionBarcodeDetailScreen({super.key, required this.showFile});

  @override
  State<CollectionBarcodeDetailScreen> createState() =>
      _CollectionBarcodeDetailScreenState();
}

class _CollectionBarcodeDetailScreenState
    extends State<CollectionBarcodeDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final barcodeBloc = BlocProvider.of<CollectionBarcodeBloc>(context);
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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
                  child: Image.file(
                    widget.showFile!,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: () {
                    // barcodeBloc.add(RemoveFileEvent(widget.showFile!));
                    //deletePopUp();
                  },
                  child: Text(
                    'delete'.tr(),
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              ],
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
          SizedBox(
            width: 120,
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
                      'label_barcode_header'.tr(),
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
            child: Text('cancel'.tr()),
            onPressed: () => Navigator.of(context).pop(),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: Text('delete'.tr()),
          ),
        ],
      ),
    );
  }
}
