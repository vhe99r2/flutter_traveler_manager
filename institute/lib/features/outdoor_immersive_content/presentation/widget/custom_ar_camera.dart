import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class CustomArCamera extends StatefulWidget {
  const CustomArCamera({
    super.key,
    required this.onCameraError,
    required this.onCameraSuccess,
  });

  final Function(String error) onCameraError;
  final Function() onCameraSuccess;

  @override
  State<CustomArCamera> createState() => _CustomArCameraViewState();
}

class _CustomArCameraViewState extends State<CustomArCamera> {
  CameraController? controller;

  bool isCameraAuthorize = false;
  bool isCameraInitialize = false;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  @override
  void dispose() {
    super.dispose();
    controller?.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!isCameraAuthorize) {
      return const Center(
        child: Text('Need camera authorization'),
      );
    }
    if (!isCameraInitialize) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.blue,),
      );
    }
    if (isCameraAuthorize && isCameraInitialize) {
      return FittedBox(
        fit: BoxFit.cover,
        child: SizedBox(
          width: controller!.value.previewSize!.height,
          height: controller!.value.previewSize!.width,
          child: CameraPreview(controller!),
        ),
      );
    }
    return const Text('Camera error');
  }

  Future<void> _initializeCamera() async {
    try {
      await _requestCameraAuthorization();
      if (isCameraAuthorize) {
        final cameras = await availableCameras();
        controller = CameraController(
          cameras[0],
          ResolutionPreset.max,
          enableAudio: false,
        );
        await controller?.initialize();
        isCameraInitialize = true;
        widget.onCameraSuccess();
      }
    } catch (ex) {
      widget.onCameraError('On error when camera initialize');
      isCameraInitialize = false;
    } finally {
      setState(() {});
    }
  }

  Future<void> _requestCameraAuthorization() async {
    var isGranted = await Permission.camera.isGranted;
    if (!isGranted) {
      await Permission.camera.request();
      isGranted = await Permission.camera.isGranted;
      if (!isGranted) {
        widget.onCameraError('Camera need authorization permission');
      } else {
        isCameraAuthorize = true;
        setState(() {});
      }
    } else {
      isCameraAuthorize = true;
      setState(() {});
    }
  }
}
