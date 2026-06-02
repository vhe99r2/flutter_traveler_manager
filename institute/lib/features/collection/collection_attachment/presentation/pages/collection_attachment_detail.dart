import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:go_router/go_router.dart';
import 'package:path/path.dart' as path;
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:tmo_institution/features/collection/collection_attachment/presentation/bloc/collection_attachment_bloc.dart';

class CollectionAttachmentDetailScreen extends StatefulWidget {
  static const String name = "CollectionAttachmentDetail";
  final File? showFile;

  const CollectionAttachmentDetailScreen({super.key, required this.showFile});

  @override
  State<CollectionAttachmentDetailScreen> createState() =>
      _CollectionAttachmentDetailScreenState();
}

class _CollectionAttachmentDetailScreenState
    extends State<CollectionAttachmentDetailScreen> {
  final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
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
            Expanded(
              child: Container(
                  height: 100,
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 30),
                  child: (widget.showFile != null &&
                          widget.showFile!.path.isNotEmpty)
                      ? isOnlineUrl(widget.showFile?.path ?? "")
                          ? SfPdfViewer.network(
                              widget.showFile?.path ?? "",
                              key: _pdfViewerKey,
                            )
                          : PDFView(
                              filePath: widget.showFile?.path,
                              enableSwipe: true,
                              swipeHorizontal: true,
                              autoSpacing: false,
                              pageFling: false,
                              onError: (error) {
                                print('Error while loading PDF: $error');
                              },
                              onPageError: (page, error) {
                                print('Error on page $page: $error');
                              },
                            )
                      : Center(child: Text("txt_no_pdf_selected".tr()))),
            ),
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
          SizedBox(
            width: 150,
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
                      'attachment_header'.tr(),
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
        title: Text('alt_dlg_delete_pdf_title'.tr()),
        content: Text('alt_dlg_delete_pdf_description'.tr()),
        actions: <Widget>[
          CupertinoDialogAction(
            child: Text('cancel'.tr()),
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
