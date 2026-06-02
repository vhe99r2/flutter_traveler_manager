import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';
import 'package:path/path.dart' as path;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/core/util/file_glb_utils.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/CreateSiteParams.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/presentation/bloc/site_edit_image_details_bloc.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/presentation/bloc/site_edit_image_details_event.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/presentation/bloc/site_edit_image_details_state.dart';
import 'package:tmo_institution/features/sites/site_select_audio/presentation/pages/site_select_audio_screen.dart';
import 'package:tmo_institution/widgets/LocationServicesComponent.dart';
import 'package:tmo_institution/widgets/collection/model_viewer_widget.dart';
import 'package:tmo_institution/widgets/common_class.dart';
import 'package:tmo_institution/widgets/site_create/model_viewer_video_widget.dart';
import 'package:tmo_institution/widgets/site_create/site_create_bottom_dot.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../widgets/street_view_dialog.dart';

class SiteEditImageDetailsViewScreen extends StatefulWidget {
  static const String name = "SiteEditImageDetailsView";

  const SiteEditImageDetailsViewScreen({super.key});

  @override
  _SiteEditImageDetailsViewScreenState createState() =>
      _SiteEditImageDetailsViewScreenState();
}

class _SiteEditImageDetailsViewScreenState
    extends State<SiteEditImageDetailsViewScreen> {
  final _formKey = GlobalKey<FormState>();
  bool isEditMode = false;

  final TextEditingController _imageTitleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _audioNameController = TextEditingController();
  final TextEditingController _peopleController = TextEditingController();
  final TextEditingController _yearController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _objectsController = TextEditingController();
  final TextEditingController _themesController = TextEditingController();

  bool mainImageSite = true;
  bool allowUserDownload = false;
  bool generateQRCode = false;
  bool isImmersiveContent = false;
  bool isOutdoorLocation = false;
  // LatLng? selectedLatLng = const LatLng(30.690524, 76.753909);
  LatLng? selectedLatLng = const LatLng(30.6747856, 76.56558);
  double? selectedBearing = 0.0;
  double selectedTilt = 0.0;
  double selectedZoom = 10.0;

  LatLng? currentLatLng = null;
  LatLng? onMapSelectedLastLocation = null;
  LocationSelectionType selectionLocationType = LocationSelectionType.currentGPS;

  @override
  void initState() {
    super.initState();
    getCurrentLocation();
    selectedLatLng = currentLatLng;
    context.read<SiteEditImageDetailsBloc>().siteName = context.read<SiteEditImageDetailsBloc>().paramsObj?.photoAlbumName ?? "";
    isOutdoorLocation = context.read<SiteEditImageDetailsBloc>().paramsObj!.albumLocation==0 ? true : false;
    setEditData();
  }

  @override
  void dispose() {
    //context.read<SiteEditImageDetailsViewBloc>().close(); // Dispose of the Bloc here
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SiteEditImageDetailsBloc editBloc = context.read<SiteEditImageDetailsBloc>();
    CreateSiteOrganizationCollectionImages? selectedImage = editBloc.paramsObj!.organizationCollectionImages?[editBloc.editImageIndex];

    // Check if this is a video (imageSource 4 or 5)
    bool isVideoMedia = selectedImage?.imageSource == 4 || selectedImage?.imageSource == 5;
    return BlocConsumer<SiteEditImageDetailsBloc, SiteEditImageDetailsState>(
      builder: (context, state) {
        SiteEditImageDetailsBloc editBloc =
            context.read<SiteEditImageDetailsBloc>();
        String? mainImage = editBloc.paramsObj!.organizationCollectionImages?[editBloc.editImageIndex].imageLink ?? "";

        String? videoLink = editBloc.paramsObj!.organizationCollectionImages?[editBloc.editImageIndex].videoLink ?? "";

        if (state is SiteEditImageDetailsPopupLoading) {
          // Show a loading indicator
          EasyLoading.show(status: 'Loading...'.tr());
        } else if (state is GetSiteEditImageDetailsDataSuccess) {
        } else if (state is GetCurrentLocationState) {
          //selectedLatLng = state.currentLatlng;
        }
        return Scaffold(
          body: SafeArea(
            child: Form(
              key: _formKey,
              child: Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).appBarTheme.backgroundColor,
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                  ),
                  child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        customHeader(context),
                        Expanded(
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                Container(
                                  height: 200,
                                  padding:
                                      const EdgeInsets.fromLTRB(18, 10, 18, 10),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(5),
                                    child: SizedBox(
                                      width: MediaQuery.of(context).size.width - 40,
                                      height: MediaQuery.of(context).size.width - 100,
                                      child: videoLink.isEmpty
                                          ? isGlbFile(mainImage)
                                              ? SizedBox(
                                                  width: 50,
                                                  height: 50,
                                                  child: ModelViewerWidget(
                                                      modelUrl: mainImage),
                                                )
                                              : Image.network(
                                                  mainImage,
                                                  fit: BoxFit.cover,
                                                )
                                          : ModelViewerVideoWidget(
                                              modelUrl: videoLink,
                                              onTap: () {
                                                setState(() {});
                                              },
                                              widgetHeight:
                                                  MediaQuery.of(context).size.width - 100,
                                            ),
                                    ),
                                  ),
                                ),
                                buildDescription("image_title".tr(),
                                    _imageTitleController, 56,
                                    maxLines: 1, showValidator: true),
                                buildDescription(
                                  "description".tr(),
                                  _descriptionController,
                                  112,
                                  maxLength: 750,
                                  showValidator: true,
                                ),
                                Stack(
                                  children: [
                                    buildDescription(
                                      "audio".tr(),
                                      _audioNameController,
                                      hintText: "",
                                      56,
                                      maxLines: 1,
                                      isEditable: true,
                                      trailingWidget: TextButton(
                                        onPressed: () async {
                                          var passData = [
                                            context.read<SiteEditImageDetailsBloc>().paramsObj,
                                            context.read<SiteEditImageDetailsBloc>().editImageIndex
                                          ];
                                          var data = await context.pushNamed(
                                              SiteSelectAudioViewScreen.name,
                                              extra: passData);
                                          if (data != null) {
                                            context.read<SiteEditImageDetailsBloc>().paramsObj = data as CreateSiteParams;
                                            SiteEditImageDetailsBloc editBloc = context.read<SiteEditImageDetailsBloc>();
                                            CreateSiteOrganizationCollectionImages?selectedImage = editBloc.paramsObj!.organizationCollectionImages?[editBloc.editImageIndex];
                                            _audioNameController.text = path.basename(selectedImage?.audioFileLink ?? "");
                                          }
                                        },
                                        child: Text(
                                          "add_audio".tr(),
                                          style: const TextStyle(
                                              color: Colors.blue),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                buildToggle(
                                    "main_image_for_site".tr(), mainImageSite,
                                    (value) {
                                  setState(() {
                                    mainImageSite = value;
                                  });
                                }, enabled: !isVideoMedia),
                                buildToggle("allow_user_download".tr(),
                                    allowUserDownload, (value) {
                                  setState(() {
                                    allowUserDownload = value;
                                  });
                                },  enabled: !isVideoMedia),

                                buildToggle(
                                  "Immersive Content",
                                  isImmersiveContent,
                                      (value) async {
                                    SiteEditImageDetailsBloc editBloc = context.read<SiteEditImageDetailsBloc>();
                                    String? mainImage = editBloc.paramsObj!.organizationCollectionImages?[editBloc.editImageIndex].imageLink ?? "";

                                    // Only check when trying to enable (value is true)

                                    if (value && !isGlbFile(mainImage)&&!isOutdoorLocation) {
                                      showSnackBar(context, "Immersive content is only available for 3D models (.glb files)");
                                      return; // Prevent the toggle from changing
                                    }

                                    if (value) {
                                      // Ensure QR code is enabled for immersive content
                                      if ( !isOutdoorLocation && !generateQRCode) {
                                        setState(() {
                                          generateQRCode = true;
                                          isImmersiveContent = true;
                                        });
                                        await showImmersiveContentPopup();
                                      } else {
                                        await showImmersiveContentPopup();
                                        setState(() {
                                          isImmersiveContent = true;
                                        });
                                      }
                                    } else {
                                      setState(() {
                                        isImmersiveContent = false;
                                      });
                                    }
                                  }, enabled: !isVideoMedia
                                ),
                                if (!isOutdoorLocation)
                                  buildToggle(
                                    "generate_qr_code".tr(),
                                    generateQRCode,
                                    (value) async {
                                      if (value) {
                                        // Enabling QR code
                                        setState(() {
                                          generateQRCode = value;
                                          if (value && isImmersiveContent) {
                                            // If turning QR on while immersive is on, keep immersive on
                                            isImmersiveContent = true;
                                          }
                                        });
                                      } else {
                                        // Disabling QR code - show confirmation
                                        final shouldDisable = await showCupertinoDialog<bool>(
                                          context: context,
                                          builder: (context) => CupertinoAlertDialog(
                                            title: Text('Disable QR Code'.tr()),
                                            // content: Text('Disabling QR Code will turn it off for ALL media items in this site. Continue?'.tr()),
                                            content: Text('Disabling the QR Code will remove immersive content and QR access from all media items in this site. Continue?'.tr()),
                                            actions: <Widget>[
                                              CupertinoDialogAction(
                                                child: Text('Cancel'.tr()),
                                                onPressed: () => Navigator.of(context).pop(false),
                                              ),
                                              CupertinoDialogAction(
                                                isDestructiveAction: true,
                                                child: Text('Disable'.tr()),
                                                onPressed: () => Navigator.of(context).pop(true),
                                              ),
                                            ],
                                          ),
                                        ) ?? false;

                                        if (shouldDisable) {
                                          setState(() {
                                            generateQRCode = value;
                                            if (!value && isImmersiveContent) {
                                              // If turning QR off while immersive is on, turn immersive off
                                              isImmersiveContent = false;
                                            }
                                          });
                                        }
                                      }
                                    },
                                  ),
                                if (isOutdoorLocation && selectedLatLng != null)
                                  Column(
                                    children: [
                                      // if (isImmersiveContent) _buildContentDirection(),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                                        child: LocationServicesComponent(
                                          onClickCurrentLocation: () async {
                                            setState(() {
                                              selectedLatLng = currentLatLng;
                                              selectionLocationType = LocationSelectionType.currentGPS;
                                            });
                                          },
                                          onClickMapCenter: (value) {
                                            setState(() {
                                              selectedLatLng = value;
                                              onMapSelectedLastLocation = value;
                                              selectionLocationType = LocationSelectionType.selectedFromMap;
                                            });
                                          },
                                          selectedLatlng: selectedLatLng,
                                          selectionType: selectionLocationType ?? LocationSelectionType.currentGPS,
                                          onClickMapLocationSelected: () {
                                            setState(() {
                                              selectionLocationType = LocationSelectionType.none;
                                            });
                                          },
                                        ),
                                      ),
                                      if (isImmersiveContent) _buildContentDirection(),

                                    ],
                                  ),
                                buildDescription("label_header_location".tr(),
                                    _locationController, 56,
                                    maxLines: 1,
                                    showValidator: true
                                ),
                                buildDescriptionNumber("label_year".tr(),
                                    _yearController, 56,
                                    maxLines: 1,
                                    showValidator: true
                                ),
                                buildDescription(
                                    "analytics_array_label_people".tr(),
                                    _peopleController,
                                    56,
                                    maxLines: 1,
                                    showValidator: true,
                                defaultValue: 'Unknown'),

                                buildDescription(
                                    "objects".tr(), _objectsController, 56,
                                    maxLines: 1,
                                    showValidator: true,
                                  hintText: "For ex: Buildings, Trees, etc",),
                                buildDescription(
                                    "themes".tr(), _themesController, 56,
                                    maxLines: 1,
                                    showValidator: true,
                                defaultValue: 'Unknown'),
                              ],
                            ),
                          ),
                        ),
                        SiteBottomDot(
                            currentIndex: 4,
                            totalCount: 6,
                            onBack: () {
                              saveAndBack();
                            },
                            onNext: () {
                              saveAndBack();
                            }),
                      ])),
            ),
          ),
        );
      },
      listener: (context, state) {
        if (state is SiteEditImageDetailsUpdateDataSuccess) {
          EasyLoading.dismiss();
          context.pop("EditImageDetailsd");
        } else if (state is SiteEditImageDetailsPopupFailure) {
          EasyLoading.dismiss();
          print("State--->> ${state.failure.props.first}");
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
            //EasyLoading.showError(state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBar(context, "error_message_no_internet_available");
          }
        } else if (state is GetSelectedLocationState) {
          selectedLatLng = state.selectedtLatlng;
          onMapSelectedLastLocation=state.selectedtLatlng;
        } else if (state is GetCurrentLocationState) {
          currentLatLng = state.currentLatlng;
          if(onMapSelectedLastLocation==null){
            selectedLatLng= state.currentLatlng;
            onMapSelectedLastLocation=state.currentLatlng;
          }
          print("Current  location lat lng-- ${state.currentLatlng.latitude}   ${state.currentLatlng.longitude}");
           selectedLatLng = state.currentLatlng;
          // if(currentLatLng==null){
          //   currentLatLng=state.currentLatlng;
          //   if(!isEditMode){
          //     selectedLatLng= state.currentLatlng;
          //   }
          // }
          // currentLatLng=state.currentLatlng;
          // if(onMapSelectedLastLocation==null){
          //   onMapSelectedLastLocation=state.currentLatlng;
          // }
        } else if (state is SiteEditImageDetailsPopupSuccess) {
          EasyLoading.dismiss();
          // Hide the loading indicator and show success EditImageDetails
          context.pop("EditImageDetailsd");
          // Close the loading indicator
        }
      },
    );
  }
  // Widget _buildContentDirection() {
  //   final isDark = Theme.of(context).brightness == Brightness.dark;
  //   final textColor = isDark ? Colors.grey[300] : Colors.black;
  //
  //   return Padding(
  //     padding: const EdgeInsets.fromLTRB(18, 16, 18, 0),
  //     child: Row(
  //       children: [
  //         Text(
  //           "Content Direction",
  //           style: Theme.of(context).textTheme.labelSmall?.copyWith(
  //             fontSize: 17,
  //             // color: textColor,
  //           ),
  //         ),
  //         10.widthBox,
  //         IconButton(
  //           icon: const Icon(Icons.edit_location_alt, color: Colors.blue),
  //           onPressed: () {
  //             showCustomDialog();
  //           },
  //         ),
  //       ],
  //     ),
  //   );
  // }
  Widget _buildContentDirection() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.grey[300] : Colors.black;

    // Determine if direction has been set (bearing or tilt changed from initial 0.0)
    final bool isDirectionSet = selectedBearing != 0.0 || selectedTilt != 0.0;

    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 0),
      child: Row(
        children: [
          Text(
            "Content Direction",
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              fontSize: 17,
            ),
          ),
          10.widthBox,
          IconButton(
            icon: isDirectionSet
                ? const Icon(Icons.check_circle, color: Colors.green)
                : const Icon(Icons.edit_location_alt, color: Colors.blue),
            onPressed: () {
              showCustomDialog();
            },
          ),
        ],
      ),
    );
  }
  saveAndBack() {
    if (_formKey.currentState!.validate()) {
      final paramsObj = context.read<SiteEditImageDetailsBloc>().paramsObj!;
      final changedData = paramsObj.organizationCollectionImages?[
      context.read<SiteEditImageDetailsBloc>().editImageIndex];

      // Store previous QR code state
      final previousQrState = changedData?.qrGeneration ?? false;

      // Update current item
      changedData?.imageTitle = _imageTitleController.text;
      changedData?.description = _descriptionController.text;
      changedData?.isTitleImage = mainImageSite;
      changedData?.isSaveEnabled = allowUserDownload;
      changedData?.qrGeneration = generateQRCode;
      changedData?.isImmersiveContent = isImmersiveContent;
      changedData?.people = _peopleController.text;
      changedData?.year = _yearController.text.isNotEmpty ? int.tryParse(_yearController.text) : null;
      changedData?.location = _locationController.text;
      changedData?.objects = _objectsController.text;
      changedData?.themes = _themesController.text;
      if (isOutdoorLocation && selectedLatLng != null) {
        changedData?.imageLatitude = selectedLatLng?.latitude.toString();
        changedData?.imageLongitude = selectedLatLng?.longitude.toString();
        changedData?.locationBearing = selectedBearing;
      }

      // Check if QR code state changed
      if (generateQRCode != previousQrState) {
        if (generateQRCode) {
          // QR was enabled - enable for all items
          _enableQrForAllItems(paramsObj);
        } else {
          // QR was disabled - disable for all items
          _disableQrForAllItems(paramsObj);
        }
      }

      context.pop(paramsObj);
    }
  }
  void _enableQrForAllItems(CreateSiteParams paramsObj) {
    bool shouldShowMessage = false;

    // Check if any items had QR disabled before
    for (var item in paramsObj.organizationCollectionImages ?? []) {
      if (item.qrGeneration == false) {
        shouldShowMessage = true;
        break;
      }
    }

    // Enable QR for all items
    for (var item in paramsObj.organizationCollectionImages ?? []) {
      item.qrGeneration = true;
    }

    if (shouldShowMessage) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showCupertinoDialog(
          context: context,
          builder: (context) => CupertinoAlertDialog(
            title: Text('QR Code Enabled'.tr()),
            content: Text('QR Code has been enabled for all media items in this site.'.tr()),
            actions: <Widget>[
              CupertinoDialogAction(
                child: Text('OK'.tr()),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        );
      });
    }
  }

  void _disableQrForAllItems(CreateSiteParams paramsObj) {
    bool shouldShowMessage = false;

    // Check if any items had QR enabled before
    for (var item in paramsObj.organizationCollectionImages ?? []) {
      if (item.qrGeneration == true) {
        shouldShowMessage = true;
        break;
      }
    }

    // Disable QR for all items
    for (var item in paramsObj.organizationCollectionImages ?? []) {
      item.qrGeneration = false;
      // Also disable immersive content since it requires QR
      item.isImmersiveContent = false;
    }

    if (shouldShowMessage) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showCupertinoDialog(
          context: context,
          builder: (context) => CupertinoAlertDialog(
            title: Text('QR Code Disabled'.tr()),
            content: Text('QR Code has been disabled for all media items in this site.'.tr()),
            actions: <Widget>[
              CupertinoDialogAction(
                child: Text('OK'.tr()),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        );
      });
    }
  }

  Future<void> showImmersiveContentPopup() async {
    SiteEditImageDetailsBloc editBloc =
        context.read<SiteEditImageDetailsBloc>();
    String? mainImage = editBloc.paramsObj!.organizationCollectionImages?[editBloc.editImageIndex].imageLink ?? "";

    await showCupertinoDialog(
      context: context,
      builder: (BuildContext context) {
        return CupertinoAlertDialog(
          title: const Text("Immersive Content"),
          content: isOutdoorLocation
              ? const Text("Outdoor immersive content requires setting view direction")
              : const Text("Indoor Immersive Content\nRequires a QR code"),
          actions: [
            CupertinoDialogAction(
              isDefaultAction: true,
              onPressed: () {
                Navigator.of(context).pop();
                if (isOutdoorLocation) {
                  // showCustomDialog();
                }
              },
              child: const Text("OK"),
            ),
          ],
        );
      },
    );
  }
  Widget buildToggle(
      String title, bool switchValue, ValueChanged<bool> onChanged,
      {bool enabled = true}) {

    // Get the current image data
    SiteEditImageDetailsBloc editBloc = context.read<SiteEditImageDetailsBloc>();
    CreateSiteOrganizationCollectionImages? selectedImage = editBloc.paramsObj!.organizationCollectionImages?[editBloc.editImageIndex];

    // Check if this is a video (imageSource 4 or 5)
    bool isVideo = selectedImage?.imageSource == 4 || selectedImage?.imageSource == 5;

    // Disable toggle if it's for main image or download and the media is video
    bool shouldDisable = isVideo && (title == "main_image_for_site".tr() || title == "allow_user_download".tr());

    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 0),
      child: Row(children: [
        Text(
          title,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            fontSize: 17,
            color: shouldDisable ? Colors.grey : (enabled ? null : Colors.grey),
          ),
        ),
        const Spacer(),
        Opacity(
          opacity: shouldDisable ? 0.5 : (enabled ? 1.0 : 0.5),
          child: CupertinoSwitch(
            value: switchValue,
            onChanged: shouldDisable ? null : (enabled ? onChanged : null),
          ),
        ),
      ]),
    );
  }
  void showCustomDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          alignment: Alignment.bottomCenter,
          insetPadding: EdgeInsets.only(bottom: 55),
          child: StreetViewDialog(
            initialLatitude: selectedLatLng?.latitude ?? 0.0,
            initialLongitude: selectedLatLng?.longitude ?? 0.0,
            initialBearing: selectedBearing!,
            initialTilt: selectedTilt,
            initialZoom: selectedZoom,
            onLocationSelected: (double latitude, double longitude,
                double bearing, double tilt,double zoom) {
              print("Selected location lat lng-- $latitude   $longitude");
              // Handle the selected location
              setState(() {
                selectedBearing= bearing;
                selectedTilt= tilt;
                selectedZoom= zoom;
             // selectedLatLng = LatLng(latitude, longitude);
            //  onMapSelectedLastLocation= LatLng(latitude, longitude);
              });
            },
          ),
          // <- your custom widget
        );
      },
    );
  }


  Widget customHeader(BuildContext context) {
    final siteName = context.read<SiteEditImageDetailsBloc>().siteName;
    final displayName = isEditMode ? "${"edit".tr()} $siteName" : siteName;

    return SizedBox(
      height: 54,
      child: Stack(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: SizedBox(
              width: 90,
              child: TextButton(
                onPressed: saveAndBack,
                child: Row(
                  children: [
                    const Icon(
                      Icons.arrow_back_ios,
                      color: Colors.blue,
                      size: 18,
                    ),
                    const SizedBox(width: 2),
                    Flexible(
                      child: Text(
                        'btn_text_back'.tr(),
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.blue,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.center,
            child: Container(
              padding: const EdgeInsets.fromLTRB(90, 0, 20, 0),
              child: Text(
                displayName,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildDescription(
    String title,
    TextEditingController controller,
    double desHeight, {
    int maxLines = 4,
    Widget? trailingWidget,
    bool isEditable = true,
    String hintText = 'hint_enter_text',
    bool showValidator = false,
    int maxLength = 100,
    String? defaultValue,
  }) {
    if (defaultValue != null && controller.text.trim().isEmpty) {
      controller.text = defaultValue;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 17),
              ),
              const SizedBox(height: 5),
              TextFormField(
                maxLines: maxLines,
                maxLength: maxLength,
                controller: controller,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                enabled: isEditable,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(fontSize: 17),
                onChanged: (value) {},
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.all(15),
                  hintText: hintText.tr(),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  suffixIcon: trailingWidget,
                  counterText: '',
                ),
                validator: (value) {
                  if (showValidator) {
                    if (value == null || value.trim().isEmpty) {
                      return 'validation_message_this_field_cannot_be_empty'.tr();
                    }
                  }
                  return null;
                },
                onTapOutside: (PointerDownEvent event) {
                  FocusManager.instance.primaryFocus?.unfocus();
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildDescriptionNumber(
      String title, TextEditingController controller, double desHeight,
      {int maxLines = 4,
      Widget? trailingWidget,
      bool isEditable = true,
      String hintText = 'hint_enter_text',
      bool showValidator = false,
      int maxLength = 4}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 17),
              ),
              const SizedBox(height: 5),
              TextFormField(
                maxLines: maxLines,
                maxLength: 4,
                controller: controller,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                enabled: isEditable,
                keyboardType: TextInputType.number, // Accept numbers only
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                style: Theme.of(context).textTheme.titleSmall?.copyWith(fontSize: 17),
                onChanged: (value) {},
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.all(15),
                  hintText: hintText.tr(),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  suffixIcon: trailingWidget,
                  counterText: '',
                ),
                validator: (value) {
                  if (showValidator) {
                    if (value == null || value.trim().isEmpty) {
                      return 'validation_message_this_field_cannot_be_empty'.tr();
                    }
                  }
                  return null;
                },
                onTapOutside: (PointerDownEvent event) {
                  FocusManager.instance.primaryFocus?.unfocus();
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  setEditData() {
    SiteEditImageDetailsBloc editBloc = context.read<SiteEditImageDetailsBloc>();
    CreateSiteOrganizationCollectionImages? selectedImage = editBloc.paramsObj!.organizationCollectionImages?[editBloc.editImageIndex];

    isEditMode = editBloc.paramsObj?.id != null;
    // if((!isEditMode)&&(selectedLatLng==null)){
    //   getCurrentLocation();
    // }
    _imageTitleController.text = selectedImage?.imageTitle ?? "";
    _descriptionController.text = selectedImage?.description ?? "";
    mainImageSite = selectedImage?.isTitleImage ?? false;
    allowUserDownload = selectedImage?.isSaveEnabled ?? false;
    generateQRCode = selectedImage?.qrGeneration ?? false;
    isImmersiveContent = selectedImage?.isImmersiveContent ?? false;
    _peopleController.text = selectedImage?.people ?? "";
    _locationController.text = selectedImage?.location ?? "";
    _yearController.text = selectedImage?.year?.toString() ?? DateTime.now().year.toString();
    _objectsController.text = selectedImage?.objects ?? "";
    _themesController.text = selectedImage?.themes ?? "";
    _audioNameController.text = path.basename(selectedImage?.audioFileLink ?? "");
    selectedBearing= selectedImage?.locationBearing ?? 0.0;
    if (isOutdoorLocation) {
      if (selectedImage?.imageLatitude == null ||
          selectedImage?.imageLongitude == null ||
          selectedImage?.imageLatitude == "" ||
          selectedImage?.imageLongitude == "") {
        getCurrentLocation();
      } else {
        try {
          Future.delayed(const Duration(seconds: 1), () {
            selectedLatLng = LatLng(
              double.tryParse(selectedImage?.imageLatitude ?? "") ?? 0.0,
              double.tryParse(selectedImage?.imageLongitude ?? "") ?? 0.0,
            );
            if (selectedLatLng != null && currentLatLng != null) {
              if (selectedLatLng!.latitude == currentLatLng!.latitude &&
                  selectedLatLng!.longitude == currentLatLng!.longitude) {
                selectionLocationType = LocationSelectionType.currentGPS;
              } else {
                onMapSelectedLastLocation = selectedLatLng;
                selectionLocationType = LocationSelectionType.selectedFromMap;
              }
            }

            setState(() {});
          });
        } catch (e) {
          // print("Error parsing coordinates: $e");
          //selectedLatLng = LatLng(0.0, 0.0);
          getCurrentLocation();
        }
      }
      // Future.delayed(const Duration(seconds: 1), () {
      //
      //
      // });
    }
  }

  void getCurrentLocation() {
    context.read<SiteEditImageDetailsBloc>().add(GetCurrentLocationsEvent());
  }

  void getSelectedLocation(LatLng latlng) {
    context.read<SiteEditImageDetailsBloc>().add(GetSelectedLocationEvent(latlng));
  }
}



// saveAndBack() {
//   if (_formKey.currentState!.validate()) {
//
//     var changedData = context.read<SiteEditImageDetailsBloc>().paramsObj!.organizationCollectionImages?
//     [context.read<SiteEditImageDetailsBloc>().editImageIndex];
//     changedData?.imageTitle = _imageTitleController.text;
//     changedData?.description = _descriptionController.text;
//     changedData?.isTitleImage = mainImageSite;
//     changedData?.isSaveEnabled = allowUserDownload;
//     changedData?.qrGeneration = generateQRCode;
//     changedData?.isImmersiveContent = isImmersiveContent;
//     changedData?.people = _peopleController.text;
//     changedData?.year= _yearController.text.isNotEmpty ? int.tryParse(_yearController.text) : null;
//     changedData?.location = _locationController.text;
//     changedData?.objects = _objectsController.text;
//     changedData?.themes = _themesController.text;
//     if (isOutdoorLocation && selectedLatLng != null) {
//       changedData?.imageLatitude = selectedLatLng?.latitude.toString();
//       changedData?.imageLongitude = selectedLatLng?.longitude.toString();
//     } else {}
//     context.read<SiteEditImageDetailsBloc>().paramsObj!.organizationCollectionImages?[
//             context.read<SiteEditImageDetailsBloc>().editImageIndex] = changedData!;
//     context.pop(context.read<SiteEditImageDetailsBloc>().paramsObj);
//   }
// }

// buildToggle(
//   "Immersive Content",
//   isImmersiveContent,
//       (value) async {
//     if (value) {
//       await showImmersiveContentPopup();
//       setState(() {
//         isImmersiveContent = true;
//         generateQRCode = true; // auto enable QR
//       });
//     } else {
//       setState(() {
//         isImmersiveContent = false;
//         generateQRCode = false; // auto disable QR
//       });
//     }
//   },
// ),
// buildToggle(
//   "Immersive Content",
//   isImmersiveContent,
//       (value) async {
//     SiteEditImageDetailsBloc editBloc = context.read<SiteEditImageDetailsBloc>();
//     String? mainImage = editBloc.paramsObj!.organizationCollectionImages?[editBloc.editImageIndex].imageLink ?? "";
//
//     // Only check when trying to enable (value is true)
//     if (value && !isGlbFile(mainImage)) {
//       showSnackBar(context, "Immersive content is only available for 3D models (.glb files)");
//       return; // Prevent the toggle from changing
//     }
//
//     if (value) {
//       await showImmersiveContentPopup();
//       setState(() {
//         isImmersiveContent = true;
//         generateQRCode = true; // auto enable QR
//       });
//     } else {
//       setState(() {
//         isImmersiveContent = false;
//         generateQRCode = false; // auto disable QR
//       });
//     }
//   },
// ),


// if (isOutdoorLocation && selectedLatLng!=null)
//   Padding(
//     padding: const EdgeInsets.symmetric(
//         horizontal: 16, vertical: 16),
//     // child: LocationServicesComponent(
//     //     onClickCurrentLocation: () async {
//     //       setState(() {
//     //         selectionLocationType=LocationSelectionType.currentGPS;
//     //         if(currentLatLng!=null){
//     //           selectedLatLng=currentLatLng;
//     //         }
//     //       });
//     //       // if (await CommonClass
//     //       //     .requestLocationPermission(
//     //       //         context)) {
//     //       //   getCurrentLocation();
//     //       // }
//     //     },
//     //     onClickMapCenter: (value) {
//     //       selectedLatLng = value;
//     //       onMapSelectedLastLocation=value;
//     //       getSelectedLocation(value);
//     //     },
//     //     selectedLatlng: selectedLatLng,
//     //   selectionType: selectionLocationType,
//     //   onClickMapLocationSelected: () {
//     //     selectionLocationType=LocationSelectionType.selectedFromMap;
//     //   if(onMapSelectedLastLocation!=null){
//     //     setState(() {
//     //       selectedLatLng=onMapSelectedLastLocation;
//     //
//     //     });
//     //
//     //   }
//     //   },),
//     child: LocationServicesComponent(
//       onClickCurrentLocation: () async {
//         setState(() {
//           selectedLatLng=currentLatLng;
//           selectionLocationType=LocationSelectionType.currentGPS;
//         });
//
//         // if (await CommonClass.requestLocationPermission(context)) {
//         //   context.read<SiteCreateBloc>().add(GetCurrentLocationEvent());
//         // }
//       },
//       onClickMapCenter: (value) {
//         setState(() {
//           selectedLatLng = value;
//           onMapSelectedLastLocation= value;
//           selectionLocationType=LocationSelectionType.selectedFromMap;
//         });
//         print("Area latlng-- ${selectedLatLng?.latitude}   ${selectedLatLng?.longitude}");
//       },
//       selectedLatlng: selectedLatLng,
//       selectionType: selectionLocationType??LocationSelectionType.currentGPS,
//       onClickMapLocationSelected: () {
//         setState(() {
//           selectionLocationType=LocationSelectionType.none;
//         });
//       },
//     ),
//
//   ),
