import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:native_image_cropper/native_image_cropper.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';
import 'package:image/image.dart' as img;
import 'package:tmo_institution/widgets/collection/Image_picker_helper.dart'; // Add image package in pubspec.yaml

class CropImageScreen extends StatefulWidget {
  static const String name = "CropImageScreen";

  final File imageFile;
  final double aspectRatio;
  const CropImageScreen(
      {super.key, required this.imageFile, required this.aspectRatio});

  @override
  _CropImageScreenState createState() => _CropImageScreenState();
}

class _CropImageScreenState extends State<CropImageScreen> {
  late CropController _controller;
  final CropMode _mode = CropMode.rect;

  final ImageFormat _format = ImageFormat.jpg;
  Uint8List? imageBytes;

  @override
  void initState() {
    super.initState();
    _controller = CropController();
    _loadImageBytes(context);
  }

  Future<void> _loadImageBytes(context) async {
    imageBytes = await fileToUint8List(widget.imageFile);
    imageBytes = await resizeImageIfNeeded(
        imageBytes!, MediaQuery.of(context).size.width);
    setState(() {});
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final secondaryColor = Theme.of(context).colorScheme.secondary;

    if (imageBytes == null) {
      return Scaffold(
        appBar: AppBar(
          title: Text('label_header_crop_image'.tr()),
        ),
        body: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    var cropPreview = CropPreview(
      controller: _controller,
      bytes: imageBytes!,
      mode: _mode,
      maskOptions: MaskOptions(aspectRatio: widget.aspectRatio),
      dragPointBuilder: (size, position) => CropDragPoint(
        size: size,
        color: secondaryColor,
      ),
    );

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            customHeader(),
            Expanded(
              child: FittedBox(
                fit: BoxFit.contain,
                child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: cropPreview,
                ),
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: commonButton("label_header_change_image".tr(),
                        () async {
                      ImagePickerHelper().showActionSheet(context,
                          onImagesSelected: (images) async {
                        imageBytes = await fileToUint8List(images.first);
                        imageBytes = await resizeImageIfNeeded(
                            imageBytes!, MediaQuery.of(context).size.width);

                        cropPreview = CropPreview(
                          controller: _controller,
                          bytes: imageBytes!,
                          mode: _mode,
                          maskOptions:
                              MaskOptions(aspectRatio: widget.aspectRatio),
                          dragPointBuilder: (size, position) => CropDragPoint(
                            size: size,
                            color: secondaryColor,
                          ),
                        );
                        setState(() {});
                      });
                    }),
                  ),
                  Expanded(
                    child: commonButton("label_crop".tr(), () async {
                      final croppedFile = await _cropImage(context);
                      context.pop(croppedFile);
                    }),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Future<Uint8List> resizeImageIfNeeded(
      Uint8List imageBytes, double screenWidth) async {
    // Convert Uint8List to Image using the image package
    img.Image? originalImage = img.decodeImage(Uint8List.fromList(imageBytes));

    if (originalImage == null) {
      throw Exception('Invalid image data');
    }

    // Check if the image width is less than the screen width
    if (originalImage.width < screenWidth) {
      // Resize the image if needed (resize by width and maintain aspect ratio)
      double scaleFactor = screenWidth / originalImage.width;
      int newWidth = screenWidth.toInt();
      int newHeight = (originalImage.height * scaleFactor).toInt();

      // Resize the image
      originalImage =
          img.copyResize(originalImage, width: newWidth, height: newHeight);
    }

    // Convert the resized image back to Uint8List
    return Uint8List.fromList(
        img.encodeJpg(originalImage)); // or encodePng depending on your format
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
            child: Text("label_header_crop_image".tr()),
          ),
        ],
      ),
    );
  }

  Widget commonButton(
    String buttonTitle, // Make button title customizable
    VoidCallback onPressed, // Custom action for button press
    {
    EdgeInsets padding = const EdgeInsets.only(left: 20, right: 20, top: 20),
  }) {
    return Padding(
      padding: padding,
      child: SizedBox(
        width: double.infinity, // Make the button take full width
        child: TextButton(
          onPressed: onPressed, // Trigger the provided function on press
          style: TextButton.styleFrom(
            backgroundColor:
                HexColor.fromHex("#235DE3"), // Button background color
            foregroundColor: Colors.white, // Button text color
            padding: const EdgeInsets.symmetric(
              vertical: 12.0,
              horizontal: 16.0,
            ), // Button padding
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8), // Rounded corners
            ),
          ),
          child: Text(buttonTitle), // Set the button title dynamically
        ),
      ),
    );
  }

  Future<File> _cropImage(BuildContext context) async {
    final croppedBytes = await _controller.crop(format: _format);
    final uniqueFileName = _generateUniqueFileName("temp.jpg");
    return await uint8ListToFile(croppedBytes, uniqueFileName);
  }

  Future<File> uint8ListToFile(Uint8List uint8List, String fileName) async {
    final tempDir = await getTemporaryDirectory();
    final file = File(path.join(tempDir.path, fileName));
    await file.writeAsBytes(uint8List);
    return file;
  }

  String _generateUniqueFileName(String baseName) {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final randomString = Random().nextInt(10000).toString();
    final extension = path.extension(baseName);
    final fileNameWithoutExtension = path.basenameWithoutExtension(baseName);
    return "$fileNameWithoutExtension-$timestamp-$randomString$extension";
  }

  Future<Uint8List> fileToUint8List(File file) async {
    return await file.readAsBytes();
  }
}
