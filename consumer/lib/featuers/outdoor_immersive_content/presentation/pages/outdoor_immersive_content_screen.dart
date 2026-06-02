import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'package:vector_math/vector_math_64.dart' as vmath;
import '../../../../core/constant/images.dart';
import '../../../../core/services/notification_click_service.dart';
import '../../../../core/util/file_glb_utils.dart';
import '../../../../widgets/app_alert_dialog.dart';
import '../../../../widgets/audio_player_widget.dart';
import '../../../../widgets/model_viewer_widget.dart';
import '../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../../sitePreview/data/models/OrganizationTmoSitePhoto.dart';
import '../bloc/outdoor_immersive_content_bloc.dart';
import '../bloc/outdoor_immersive_content_event.dart';
import '../bloc/outdoor_immersive_content_state.dart';
import '../widget/custom_ar_viewer.dart';
import '../widget/image_annotation.dart';

class OutdoorImmersiveContentScreen extends StatefulWidget {
  static const String name = "OutdoorContent";
  final String? photoAlbumName;

  const OutdoorImmersiveContentScreen(this.photoAlbumName, {super.key});

  @override
  State<OutdoorImmersiveContentScreen> createState() =>
      _OutdoorImmersiveContentScreenState();
}

class _OutdoorImmersiveContentScreenState
    extends State<OutdoorImmersiveContentScreen> {
  bool _isExpanded = false;
  late OutdoorImmersiveContentBloc outdoorBloc;
  OrganizationTmoSitePhoto? photoData;
  String? _placedNodeName;
  Position _currentPosition = Position(
    latitude: 0,
    longitude: 0,
    timestamp: DateTime.now(),
    accuracy: 0,
    altitude: 0,
    heading: 0,
    speed: 0,
    speedAccuracy: 0,
    altitudeAccuracy: 0,
    headingAccuracy: 0,
    isMocked: false,
  );
  double _deviceAzimuth = 0.0;
  StreamSubscription<Position>? _posSub;
  StreamSubscription<MagnetometerEvent>? _magSub;
  StreamSubscription<AccelerometerEvent>? _accSub;
  StreamSubscription<CompassEvent>? _compassSub;
  MagnetometerEvent? _magEvent;
  AccelerometerEvent? _accEvent;
  double _smoothedAzimuth = 0.0;
  static const double _alpha = 0.2;
  static const double _updateInterval = 0.1;
  DateTime _lastUpdate = DateTime.now();
  bool _allAnnotationsAnchored = false;
  bool _isTargetMatched = false;
  bool _imageShownOnce = false;
  bool _showImageOnScreen = false;
  Timer? _imageDisplayTimer;
  bool isAudio = false;
  double _headingOffset = 0.0;
  bool _isAligned = false;
  double _alignmentOffset = 0.0;
  bool _isCalibrated = false;
  List<ImageAnnotation> annotations= [];
  void toggleExpansion() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
  }
  bool _isAudioLink(String url) {
    final audioExtensions = ['.mp3', '.wav', '.aac', '.ogg', '.m4a'];

    // Remove query parameters if present
    final cleanUrl = url.split('?').first.toLowerCase();

    return audioExtensions.any((ext) => cleanUrl.endsWith(ext));
  }

  bool _permissionsGranted = false;

  @override
  void initState() {
    super.initState();
    debugPrint("OutdoorImmersiveContentScreen: initState");
    if (Platform.isAndroid) {
      debugPrint("OutdoorImmersiveContentScreen: Stopping location tracking");
      context.read<BottomNavigationBloc>().add(StopLocationTracking());
    }
    _startSensorListener();
    _checkInitialPermissions();
    outdoorBloc = context.read<OutdoorImmersiveContentBloc>();
    photoData=context.read<OutdoorImmersiveContentBloc>().photoData;
    print("Outdoor Immersive Site Name : ${widget.photoAlbumName}");
    print("Outdoor Immersive Content Screen: ${photoData?.imageTitle}");
    //siteDetailData=context.read<OutdoorImmersiveContentBloc>().;
    isAudio=false;
    if (photoData?.audioFileLink != null &&
        photoData!.audioFileLink!.isNotEmpty &&
        _isAudioLink(photoData!.audioFileLink!)) {
      isAudio = true;
    }


    final lat1 = double.tryParse(photoData?.imageLatitude ?? '0') ?? 0.0;
    final lon1 = double.tryParse(photoData?.imageLongitude ?? '0') ?? 0.0;
    final bearingRad =  (photoData?.locationBearing ?? 0.0) * pi / 180;
     const double dist = 0.0009;

    annotations.add(ImageAnnotation(
      uid: 'macaw1',
      position: Position(
         longitude: lon1 + dist * sin(bearingRad) / cos(lat1 * pi / 180),
          latitude: lat1 + dist * cos(bearingRad),
        timestamp: DateTime.now(),
        accuracy: 5.0,
        altitude: 0.0,
        // Remove +180 for iOS here, always use the real bearing
        heading: photoData?.locationBearing ?? 0.0,
        speed: 0.0,
        speedAccuracy: 0.0,
        altitudeAccuracy: 5.0,
        headingAccuracy: 10.0,
        isMocked: false,
      ),
      imageUrl: photoData?.imageLink ?? "",
    ));
    outdoorBloc.add(LoadOutdoorContentEvent(annotations));

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_currentPosition.latitude != 0 && _currentPosition.longitude != 0) {
        for (var annotation
        in (outdoorBloc.state as OutdoorImmersiveContentLoaded?)
            ?.annotations ??
            []) {
          annotation.initializeBearingAndDistance(
            _currentPosition.latitude,
            _currentPosition.longitude,
          );
        }
        setState(() {
          _allAnnotationsAnchored = true;
        });
       // _posSub?.cancel();
      }
    });
  }

  Future<void> _checkInitialPermissions() async {
    final cameraStatus = await Permission.camera.status;
    final locationStatus = await Permission.location.status;
    debugPrint("OutdoorImmersiveContentScreen: Initial status cam=$cameraStatus, loc=$locationStatus");
    
    if (cameraStatus.isGranted && (locationStatus.isGranted || locationStatus.isLimited)) {
      if (mounted) {
        setState(() => _permissionsGranted = true);
      }
    } else {
      _requestAllPermissions();
    }
  }

  void _requestAllPermissions() async {
    debugPrint("OutdoorImmersiveContentScreen: Requesting permissions...");
    final cameraStatus = await Permission.camera.request();
    final locationStatus = await Permission.location.request();
    
    if (mounted) {
      setState(() {
        _permissionsGranted = cameraStatus.isGranted && (locationStatus.isGranted || locationStatus.isLimited);
      });
      debugPrint("OutdoorImmersiveContentScreen: Permissions result cam=${cameraStatus.isGranted}, loc=${locationStatus.isGranted}, locLim=${locationStatus.isLimited}");
      
      if (!_permissionsGranted) {
        if (cameraStatus.isPermanentlyDenied || locationStatus.isPermanentlyDenied) {
          _showPermissionRequiredDialog();
        }
      }
    }
  }

  void _showPermissionRequiredDialog() {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: const Text("Permissions Required"),
        content: const Text("Camera and Location permissions are essential for the AR experience. Please enable them in settings."),
        actions: [
          CupertinoDialogAction(
            onPressed: () {
              Navigator.of(context).pop();
              openAppSettings();
            },
            child: const Text("Open Settings"),
          ),
          CupertinoDialogAction(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text("Cancel"),
          ),
        ],
      ),
    );
  }

  double normalize(double angle) {
    return (angle % 360 + 360) % 360;
  }

  double getAngleDifference(double a, double b) {
    double diff = (a - b + 360) % 360;
    return diff > 180 ? 360 - diff : diff;
  }

  void calibrateWithStreetView(double streetViewBearing) {
    // Calculate alignment offset based on the actual location bearing stored in database
    _alignmentOffset = normalize(streetViewBearing - _deviceAzimuth);
    _isCalibrated = true;
  }

  double getCorrectedHeading() {
    // Simple corrected heading - no platform adjustment needed
    // Magnetometer fix handles both iOS and Android correctly
    return normalize(_deviceAzimuth + _alignmentOffset);
  }


  void _startSensorListener() {
    _compassSub = FlutterCompass.events?.listen((event) {
      if (event.heading != null && mounted) {
        setState(() {
          _deviceAzimuth = event.heading! < 0
              ? 360 + event.heading!
              : event.heading!;
        });
      }
    });
  }

  @override
  void dispose() {
    //_posSub?.cancel();
    //_magSub?.cancel();
  //  _accSub?.cancel();
  //  _imageDisplayTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return BlocBuilder<OutdoorImmersiveContentBloc,
        OutdoorImmersiveContentState>(
      builder: (context, state) {
        Widget arView = const SizedBox.shrink();
        if (state is OutdoorImmersiveContentLoading) {
          arView = const Center(child: CircularProgressIndicator());
        } else if (state is OutdoorImmersiveContentLoaded) {

        } else if (state is OutdoorImmersiveContentError) {
          //arView = Center(child: Text(state.message));
          arView = const Center(child: CircularProgressIndicator());
        }
        return Scaffold(
          backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
          body: SafeArea(
            child: Stack(
              children: [
                Positioned.fill(
                  child: _permissionsGranted 
                    ? CustomArViewer(
                        annotations:annotations,
                        maxVisibleDistance: 200,
                        annotationBuilder: (context, annotation) {
                          final imageAnn = annotation;
                          final isTarget = annotation.uid.startsWith('macaw1');
                          if (isTarget && _showImageOnScreen) return const SizedBox.shrink();

                  
                          if (_showImageOnScreen ) {
                            return const SizedBox.shrink();
                          } else {
                            final double scaleFactor = (1 - imageAnn.distanceFromUser / 1000).clamp(0.3, 1.0);
                            final double width = 150 * scaleFactor;
                            return Transform(
                              alignment: Alignment.center,
                              transform: Matrix4.identity()
                                ..setEntry(3, 3, 0.001),
                              child: Container(
                                width: width,
                                height: width,
                                decoration: BoxDecoration(
                                  color: Colors.transparent,
                                  border: Border.all(color: Colors.black, width: 15),
                                ),
                                child: ClipRect(
                                  child: isGlbFile(imageAnn.imageUrl)
                                      ? ModelViewerWidget(modelUrl: imageAnn.imageUrl)
                                      : Image.network(
                                    imageAnn.imageUrl,
                                    fit: BoxFit.fill,
                                    width: width,
                                    height: width,
                                    color: Colors.white.withOpacity(0.1), // 0.9 = 90% visible, 10% transparent
                                    colorBlendMode: BlendMode.modulate,
                                    errorBuilder: (context, error, stackTrace) {
                                      debugPrint("Error loading annotation image: $error");
                                      return const Icon(Icons.error, color: Colors.red);
                                    },
                                  ),
                                ),
                              ),
                            );
                          }
                        },
                        onTargetMatch: (isMatched) {
                          setState(() {
                            _isTargetMatched = isMatched;
                            if (isMatched && !_imageShownOnce) {
                              _showImageOnScreen = true;
                              _imageShownOnce = true;
                            }
                          });
                        },
                      )
                    : const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircularProgressIndicator(color: Colors.white),
                            SizedBox(height: 16),
                            Text(
                              "Waiting for permissions...",
                              style: TextStyle(color: Colors.white, fontSize: 16),
                            ),
                          ],
                        ),
                      ),
                ),

                // Show image on screen after 2 seconds
                if (_showImageOnScreen && state is OutdoorImmersiveContentLoaded && state.annotations.isNotEmpty)
                  Center(
                    child: Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.001)
                        ..rotateY(-0.1),
                      child: Container(
                        width: double.maxFinite,
                        height: MediaQuery.of(context).size.height * 0.3,
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          border: Border.all(color: Colors.transparent, width: 15),
                        ),
                        child: ClipRect(
                          child: isGlbFile(state.annotations.first.imageUrl)
                              ? ModelViewerWidget(modelUrl: state.annotations.first.imageUrl)
                              : Image.network(
                            state.annotations.first.imageUrl,
                            fit: BoxFit.contain,
                            color: Colors.white.withOpacity(0.89), // 0.9 = 90% visible, 10% transparent
                            colorBlendMode: BlendMode.modulate,
                            errorBuilder: (context, error, stackTrace) {
                              debugPrint("Error loading full screen image: $error");
                              return const Icon(Icons.error, color: Colors.red);
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Top bar
                    Container(
                      color: const Color(0xB5000000),
                      height: 100,
                      width: double.maxFinite,
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                                left: 10, right: 10, bottom: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: IconButton(
                                    onPressed:( () {
                                      if (context.canPop()) {
                                        startTrackerService();
                                        context.pop();
                                      }}),
                                    icon: const Icon(Icons.arrow_back_ios,
                                        color: Colors.white),
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    (widget.photoAlbumName?.isEmpty ?? true)
                                        ? "Site name not available"
                                        : widget.photoAlbumName!,
                                    maxLines: 1,
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                      fontSize: 18,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 48),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 20),
                                child: Text(
                                  photoData?.imageTitle ?? "Title Data",
                                  textAlign: TextAlign.center,
                                  maxLines: 1,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                    color: Colors.white,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Middle: Expansion content
                    Expanded(
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AnimatedSize(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                              alignment: Alignment.bottomCenter,
                              child: ConstrainedBox(
                                constraints: BoxConstraints(
                                  maxHeight: _isExpanded ? double.infinity : 0,
                                ),
                                child: Container(
                                  color: const Color(0xB5000000),
                                  width: double.maxFinite,
                                  height:
                                  MediaQuery.of(context).size.width * 0.5,
                                  child: SingleChildScrollView(
                                    padding: const EdgeInsets.all(20),
                                    child: Text(
                                      photoData?.description ??
                                          "AR Scene in which objects can be placed, uploaded and downloaded,"
                                              " thus creating an interactive AR experience that can be shared between multiple devices."
                                              " Currently, the example allows to upload the last placed object along with its anchor and download all anchors within a radius of "
                                              "100m along with all the attached objects (independent of which device originally placed the objects). As sharing the objects is "
                                              "done by using the Google Cloud Anchor Service and Firebase, this requires some additional setup, please read",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(color: Colors.white),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Bottom: Audio + Nav
                    Container(
                      color: const Color(0xB5000000),
                      width: double.maxFinite,
                      child: Column(
                        children: [
                          AudioPlayerWidget(
                            audioUrl: photoData?.audioFileLink ??
                                "",
                            iconSize: 28,
                            iconColor: Colors.white,
                            textColor: Colors.white,
                            leading: IconButton(
                              onPressed: toggleExpansion,
                              icon: SvgPicture.asset(
                                kDocFile,
                                width: 28,
                                height: 28,
                                color: _isExpanded ? Colors.white : null,
                              ),
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 5),
                                child: TextButton(
                                  onPressed: () {
                                    startTrackerService();
                                    context.pop();
                                  },
                                  child: Text(
                                    "Back",
                                    style: Theme.of(context).textTheme.bodyMedium
                                        ?.copyWith(color: Colors.white),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(right: 5),
                                child: TextButton(
                                  onPressed: () {
                                  startTrackerService();
                                    context.pop("next");
                                  },
                                  child: Text(
                                    "Next",
                                    style: Theme.of(context).textTheme.bodyMedium
                                        ?.copyWith(color: Colors.white),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void startTrackerService(){
    if (Platform.isAndroid) {
    GetIt.instance.get<NotificationClickService>().isLocationTracking=true;
    if(GetIt.instance.get<NotificationClickService>().isLogin!=null){
      context.read<BottomNavigationBloc>().add(StartGeolocationRequested());
    }
  }
  }
}
