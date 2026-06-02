import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class ArCameraFixed extends StatefulWidget {
  const ArCameraFixed({
    super.key,
    required this.onCameraError,
    required this.onCameraSuccess,
    this.onCameraInitialized,
  });

  final Function(String error) onCameraError;
  final Function() onCameraSuccess;
  final Function(CameraController controller)? onCameraInitialized;

  @override
  State<ArCameraFixed> createState() => _ArCameraFixedState();
}

class _ArCameraFixedState extends State<ArCameraFixed> with WidgetsBindingObserver {
  CameraController? controller;

  bool isCameraAuthorize = false;
  bool isCameraInitialize = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initializeCamera();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    controller?.dispose();
    super.dispose();
  }

  bool _isInitializing = false;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    debugPrint("ArCameraFixed Lifecycle State: $state");
    
    // If we're not authorized yet, let initState handle the first call.
    // However, we still need to dispose if backgrounded.
    if (state == AppLifecycleState.inactive || state == AppLifecycleState.paused) {
      controller?.dispose();
      controller = null;
      if (mounted) {
        setState(() {
          isCameraInitialize = false;
        });
      }
    } else if (state == AppLifecycleState.resumed) {
      if (isCameraAuthorize) {
        _initializeCamera();
      }
    }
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
        child: CircularProgressIndicator(),
      );
    }
    if (isCameraAuthorize && isCameraInitialize) {
      return SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: _buildCameraPreview(),
      );
    }
    return const Text('Camera error');
  }

  Widget _buildCameraPreview() {
    if (controller == null || !controller!.value.isInitialized) {
      return const Center(child: CircularProgressIndicator());
    }

    final screenSize = MediaQuery.of(context).size;
    final screenWidth = screenSize.width;
    final screenHeight = screenSize.height;

    final previewSize = controller!.value.previewSize!;

    final isLandscape = screenWidth > screenHeight;

    double cameraWidth, cameraHeight;
    if (isLandscape) {
      cameraWidth = previewSize.height;
      cameraHeight = previewSize.width;
    } else {
      cameraWidth = previewSize.width;
      cameraHeight = previewSize.height;
    }

    final scaleX = screenWidth / cameraWidth;
    final scaleY = screenHeight / cameraHeight;
    final scale = scaleX > scaleY ? scaleX : scaleY;

    return Center(
      child: SizedBox(
        width: screenWidth,
        height: screenHeight,
        child: ClipRect(
          child: Transform.scale(
            scale: scale,
            child: Center(
              child: SizedBox(
                width: cameraWidth,
                height: cameraHeight,
                child: CameraPreview(controller!),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _initializeCamera() async {
    debugPrint("ArCameraFixed: _initializeCamera (isInitializing=$_isInitializing)");
    if (_isInitializing) return;
    _isInitializing = true;
    
    try {
      if (mounted) {
        setState(() {
          isCameraInitialize = false;
          // Assume authorized since parent only builds us when granted
          isCameraAuthorize = true;
        });
      }
      
      if (isCameraAuthorize) {
        // Retry logic for iOS delay
        List<CameraDescription> cameras = [];
        int fetchRetries = 0;
        
        while (cameras.isEmpty && fetchRetries < 3) {
          debugPrint("ArCameraFixed: Delaying 500ms before availableCameras() (Attempt ${fetchRetries + 1})");
          await Future.delayed(const Duration(milliseconds: 500));
          cameras = await availableCameras();
          if (cameras.isEmpty) {
            debugPrint("ArCameraFixed: No cameras found, retrying...");
            fetchRetries++;
          }
        }
        
        debugPrint("ArCameraFixed: Available cameras count: ${cameras.length}");
        if (cameras.isEmpty) {
          throw Exception('No cameras available after retries');
        }

        bool initSuccess = false;
        int initRetries = 0;
        
        while (!initSuccess && initRetries < 3) {
          try {
            debugPrint("ArCameraFixed: Attempting ResolutionPreset.medium (Attempt ${initRetries + 1})");
            controller = CameraController(
              cameras[0],
              ResolutionPreset.medium,
              enableAudio: false,
            );
            await controller?.initialize();
            debugPrint("ArCameraFixed: Camera initialization SUCCESS (medium)");
            initSuccess = true;
          } catch (e) {
            debugPrint('ArCameraFixed: Medium resolution failed, trying low: $e');
            try {
              controller = CameraController(
                cameras[0],
                ResolutionPreset.low,
                enableAudio: false,
              );
              await controller?.initialize();
              debugPrint("ArCameraFixed: Camera initialization SUCCESS (low)");
              initSuccess = true;
            } catch (lowE) {
              debugPrint('ArCameraFixed: Low resolution also failed: $lowE');
              initRetries++;
              if (initRetries < 3) {
                debugPrint("ArCameraFixed: Waiting 1 second before next init attempt...");
                await Future.delayed(const Duration(milliseconds: 1000));
              } else {
                throw Exception('Camera failed to initialize after 3 attempts');
              }
            }
          }
        }

        if (!mounted) return;
        
        setState(() {
          isCameraInitialize = true;
        });
        widget.onCameraSuccess();

        if (widget.onCameraInitialized != null) {
          widget.onCameraInitialized!(controller!);
        }
      }
    } catch (ex) {
      debugPrint('Error when camera initialize: $ex');
      widget.onCameraError('Error when camera initialize: $ex');
      if (mounted) {
        setState(() {
          isCameraInitialize = false;
        });
      }
    } finally {
      _isInitializing = false;
    }
  }
}
