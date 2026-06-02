import 'dart:io';

import 'package:arcore_plugin/arcore_plugin.dart';
import 'package:arkit_plugin/arkit_plugin.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:oktoast/oktoast.dart';
import 'package:path_provider/path_provider.dart';
import 'package:tmo/core/extension/number_extension.dart';
import 'package:tmo/featuers/indoor_immersive_content/presentation/bloc/indoor_immersive_bloc.dart';
import 'package:tmo/featuers/save_photo_immersive_content/presentation/bloc/save_photo_immersive_content_bloc.dart';
import 'package:tmo/featuers/sitePreview/data/models/SiteDetailData.dart';
import 'package:tmo/widgets/audio_player_widget.dart';
import '../../../../core/constant/images.dart';
import 'package:vector_math/vector_math_64.dart' as vector;

import '../../../saved_item/data/models/SavePhotoItems.dart';
import '../../../sitePreview/data/models/OrganizationTmoSitePhoto.dart';

class SavePhotoImmersiveContentScreen extends StatefulWidget {
  static const String name = "SavePhotoImmersiveContent";

  const SavePhotoImmersiveContentScreen({super.key});

  @override
  State<SavePhotoImmersiveContentScreen> createState() => _SavePhotoImmersiveContentScreenState();
}

class _SavePhotoImmersiveContentScreenState extends State<SavePhotoImmersiveContentScreen> {
  bool _isExpanded = false;
  late ARKitController controller;
  ArCoreController? arCoreController;
  String? _placedNodeName;
  OrganizationTmoSitePhoto? photoData;
  bool isAudio = false;
  String fileName = "";
  String fileUriPath="";
  String? objectSelected;
  bool hasPlacedObject = false; // Track if object is already placed
  String? placedObjectName;
  int selectedIndex = 0;
  SavePhotoItems? savePhotoItems =null;

  void toggleExpansion() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
  }
  @override
  void dispose() {
    controller.dispose();
    arCoreController?.dispose();
    super.dispose();
  }


  void onARKitViewCreated(ARKitController controller) {
    this.controller = controller;
    print("Detected Image Anchorr");
    controller.onARTap = (hits) {
      final point = hits.firstWhere(
            (hit) => hit.type == ARKitHitTestResultType.featurePoint,
      );
      _onARTapHandler(point);
        };



    controller.onAddNodeForAnchor = (anchor) {
      if (anchor is ARKitPlaneAnchor) {
        print("✅ Plane detected: ${anchor.identifier}");
        _showPlaneDetectedMessage();
      }
    };


  }
  void _showPlaneDetectedMessage() {
   showToast("Please tap a surface");
  }

  void _onARTapHandler(ARKitTestResult point) {

    if (_placedNodeName!= null) {
      controller.remove(_placedNodeName!);
       _placedNodeName = null; // Set to null immediately or after new node is added
    }

    final position = vector.Vector3(
      point.worldTransform.getColumn(3).x,
      point.worldTransform.getColumn(3).y,
      point.worldTransform.getColumn(3).z,
    );
    final newNodeName = "my_placed_object_${DateTime.now().millisecondsSinceEpoch}";
    final node = _getNodeFromFlutterAsset(position, nodeName: newNodeName);

    controller.add(node);
    print(newNodeName);
    setState(() { // Use setState if _placedNodeName is used in your build method or for other stateful logic
      _placedNodeName = newNodeName; // Or node.name if your _getNodeFromFlutterAsset sets it and returns the node
    });

     // Update the placed node name
  }

  ARKitGltfNode _getNodeFromFlutterAsset(vector.Vector3 position , {required String nodeName}) {
    return ARKitGltfNode(
      name: nodeName,
      assetType: AssetType.documents,
      url: fileName,
      scale: vector.Vector3.all(0.05),
      position: position,
    );
  }

  void _onArCoreViewCreated(ArCoreController controller) {
    arCoreController = controller;
    arCoreController?.onNodeTap = (name) => onTapHandler(name);
    arCoreController?.onPlaneTap = _handleOnPlaneTap;
    arCoreController?.onPlaneDetected = (ArCorePlane plane) {
      print("✅ Plane detected: ${plane.centerPose}");
      _showPlaneDetectedMessage();
    };
  }

  void _addToucano(ArCoreHitTestResult plane) {

    if (hasPlacedObject && placedObjectName != null) {
      arCoreController?.removeNode(nodeName: placedObjectName!);
    }

    final toucanNode = ArCoreReferenceNode(
        name: "Toucano",
        objectUrl: photoData?.imageLink ?? "",
        position: plane.pose.translation,
        rotation: plane.pose.rotation,
        scale: vector.Vector3(0.05, 0.05, 0.05));

    arCoreController?.addArCoreNodeWithAnchor(toucanNode);
    hasPlacedObject = true;
    placedObjectName = "Toucano";
  }

  void _handleOnPlaneTap(List<ArCoreHitTestResult> hits) {
    final hit = hits.first;
    _addToucano(hit);
  }

  void onTapHandler(String name) {
    print("Flutter: onNodeTap");
    showDialog<void>(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        content: Row(
          children: <Widget>[
            Text('Remove $name?'),
            IconButton(
                icon: Icon(
                  Icons.delete,
                ),
                onPressed: () {
                  arCoreController?.removeNode(nodeName: name);
                  Navigator.pop(context);
                })
          ],
        ),
      ),
    );
  }

  // bool _isAudioLink(String url) {
  //   final audioExtensions = ['.mp3', '.wav', '.aac', '.ogg', '.m4a'];
  //   return audioExtensions.any((ext) => url.toLowerCase().endsWith(ext));
  // }
  bool _isAudioLink(String url) {
    final audioExtensions = ['.mp3', '.wav', '.aac', '.ogg', '.m4a'];

    // Remove query parameters if present
    final cleanUrl = url.split('?').first.toLowerCase();

    return audioExtensions.any((ext) => cleanUrl.endsWith(ext));
  }

  @override
  void initState() {
    super.initState();
    savePhotoItems= context.read<SavePhotoImmersiveContentBloc>().savePhotoItems;

    getFileName();
  }

  void getFileName() async {
    fileName= await _getFileName(savePhotoItems?.imageUrl ?? "");
  }


  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SavePhotoImmersiveContentBloc,SavePhotoImmersiveContentState>(builder: (context,state){
      return Scaffold(

        body:  Stack(
            children: [
              // Background image
              Positioned.fill(
                  child:Platform.isIOS?ARKitSceneView(
                    showFeaturePoints: true,
                    enableTapRecognizer: true,
                    planeDetection: ARPlaneDetection.horizontalAndVertical,
                    onARKitViewCreated: onARKitViewCreated,
                  ):ArCoreView(
                    onArCoreViewCreated: _onArCoreViewCreated,
                    enableTapRecognizer: true,
                  )),
              // Foreground content
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    color: const Color(0x82000000),
                    padding:  const EdgeInsets.only(top: 35),
                    height: 120,
                    width: double.maxFinite,
                    child: SizedBox(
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
                                  const Positioned(
                                    left: 0,
                                    child: Icon(
                                      Icons.arrow_back_ios,
                                      color: Colors.white,
                                      size: 18, // Adjust size as per your requirement
                                    ),
                                  ),
                                  Positioned(
                                    left: 14, // Offset text a bit to overlap with the icon
                                    child: Text(
                                      'vault'.tr(),
                                      style: const TextStyle(
                                        color: Colors.white,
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
                    )
                  ),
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
                                color: const Color(0x82000000),
                                width: double.maxFinite,
                                height: MediaQuery.of(context).size.width * 0.4,
                                child: SingleChildScrollView(
                                  child: Padding(
                                    padding: const EdgeInsets.all(20),
                                    child: Flexible(
                                      child: Text(
                                       savePhotoItems?.description ?? "",
                                        style:
                                        Theme.of(context).textTheme.displaySmall?.copyWith(color: Colors.white,fontSize: 17),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  Container(
                    color: const Color(0x82000000),
                    width: double.maxFinite,
                    child:
                        Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Column(
                            children: [

                              Text(
                                savePhotoItems?.siteYear != null
                                    ? savePhotoItems!.siteYear.toString()
                                    :DateTime.tryParse(savePhotoItems!.userSavedCreatedAt!)?.year.toString() ?? "",
                                style: Theme.of(context).textTheme.displaySmall?.copyWith(color: Colors.white, fontSize: 18,fontWeight: FontWeight.bold),
                              ),
                              2.heightBox,
                              Text(
                                savePhotoItems?.siteLocation ?? "",
                                style: Theme.of(context).textTheme.displaySmall?.copyWith(color: Colors.white, fontSize: 18),
                              ),
                              2.heightBox,
                              Text(
                                savePhotoItems?.title ?? "",
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.displaySmall?.copyWith(color: Colors.white, fontSize: 18),
                              ),
                              5.heightBox,
                              AudioPlayerWidget(
                                audioUrl: "",
                                iconSize: 28,
                                iconColor: Colors.white,
                                textColor: Colors.white,
                                leading: IconButton(
                                  onPressed: () {
                                    toggleExpansion();
                                  },
                                  icon: SvgPicture.asset(
                                    kDocFile,
                                    width: 28,
                                    height: 28,
                                    color: _isExpanded ? Colors.white : null,
                                  ),
                                ),
                              ),
                              10.heightBox,
                            ],
                          ),
                        ),
                  ),

                ],
              ),
            ],
          ),
      );
    }, listener: (context,state){

    });



  }


  Future<String> _getFileName(String url) async{
    try {
      // Parse the URL and get the path
      final uri = Uri.parse(url);
      final path = uri.path;
      fileUriPath= path;

      // Split the path by '/' and get the last segment
      final segments = path.split('/');
      final fileName = segments.last;

      final directory = await getApplicationSupportDirectory();
      final folderPath = '${directory.path}/.tmo_cache';
      final folder = Directory(folderPath);
      
      // Create the directory if it doesn't exist
      if (!await folder.exists()) {
        await folder.create(recursive: true);
      }
      
      final filePath = '$folderPath/$fileName';
      fileUriPath = filePath;
      return fileName.split('?').first;
    } catch (e) {
      print('Error parsing URL: $e');
      // Fallback: generate a unique filename
      return 'model_${DateTime.now().millisecondsSinceEpoch}.glb';
    }
  }
}
