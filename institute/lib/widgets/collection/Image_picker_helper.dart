import 'dart:io';
import 'dart:math';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
import 'package:mime/mime.dart';

class ImagePickerHelper {
  final ImagePicker _picker = ImagePicker();

  Future<void> showActionSheet(BuildContext context,
      {required Function(List<File>) onImagesSelected}) async {
    var remainLimit = 1;

    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) => CupertinoActionSheet(
        title: Text('alt_dlg_select_option'.tr()),
        actions: <CupertinoActionSheetAction>[
          CupertinoActionSheetAction(
            onPressed: () async {
              Navigator.pop(context);
              List<File> images = await _pickFromGallery(limit: remainLimit);
              onImagesSelected(images);
            },
            child: Text('alt_dlg_photo_library'.tr()),
          ),
          CupertinoActionSheetAction(
            onPressed: () async {
              Navigator.pop(context);
              List<File> images = await _pickFromCamera();
              onImagesSelected(images);
            },
            child: Text('alt_dlg_take_a_photo'.tr()),
          ),
          CupertinoActionSheetAction(
            onPressed: () async {
              Navigator.pop(context);
              List<File> images = await _pickFile();
              onImagesSelected(images);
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

  Future<List<File>> _pickFromGallery({int limit = 1}) async {
    List<XFile>? pickedFiles;

    if (limit == 1) {
      final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        pickedFiles = [pickedFile];
      }
    } else {
      pickedFiles = await _picker.pickMultiImage(limit: limit);
    }

    if (pickedFiles == null || pickedFiles.isEmpty) {
      return [];
    }

    List<File> selectedAssets =
        pickedFiles.map((pickedFile) => File(pickedFile.path)).toList();

    List<File> fileFutures = await Future.wait(
      selectedAssets.map((asset) async {
        return compressImage(filePath: asset.path);
      }).toList(),
    );

    return fileFutures;
  }

  Future<List<File>> _pickFromCamera() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.camera);

    if (pickedFile != null) {
      File image = File(pickedFile.path);
      File compressedImage = await compressImage(filePath: image.path);
      return [compressedImage];
    }

    return [];
  }

  Future<List<File>> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: [
        'png',
        'jpg',
        'jpeg',
        'gif',
        'bmp',
        'webp',
        'tiff',
        'heic'
      ],
    );

    if (result != null) {
      File file = await compressImage(filePath: result.files.single.path!);
      return [file];
    }

    return [];
  }

  Future<File> compressImage({
    required String filePath,
    int maxFileSizeMB = 2,
    int initialQuality = 90,
  }) async {
    File file = File(filePath);

    int quality = initialQuality;
    File? compressedFile = file;

    final dir = await getTemporaryDirectory();
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final randomString = Random().nextInt(10000);
    final targetPath = path.join(
        dir.absolute.path, "temp_compressed_$timestamp$randomString.jpg");

    while (compressedFile!.lengthSync() > maxFileSizeMB * 1024 * 1024 &&
        quality > 0) {
      compressedFile = File((await FlutterImageCompress.compressAndGetFile(
        file.path,
        targetPath,
        quality: quality,
      ))!
          .path);
      quality -= 10;
    }

    return compressedFile;
  }
}
