import 'dart:io';

import 'package:arcore_plugin/arcore_plugin.dart';
import 'package:arkit_plugin/arkit_plugin.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:tmo/core/constant/colors.dart';
import 'package:tmo/core/extension/number_extension.dart';
import 'package:tmo/featuers/indoor_immersive_content/presentation/pages/indoor_immersive_content_screen.dart';
import 'package:tmo/featuers/qr_code_scanner/domain/entities/Scan_data.dart';
import 'package:tmo/featuers/qr_code_scanner/domain/usecases/get_qr_code_scanner_site_photo_detail_usecases.dart';
import 'package:tmo/featuers/qr_code_scanner/presentation/bloc/qr_code_scanner_event.dart';
import 'package:tmo/featuers/qr_code_scanner/presentation/bloc/qr_code_scanner_state.dart';
import 'package:tmo/widgets/model_viewer_widget.dart';
import '../../../../core/constant/images.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/extension/color_code_extension.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../../widgets/model_viewer_video_widget.dart';
import '../../../../widgets/full_screen_widget.dart';
// import '../../../sitePreview/data/models/OrganizationTmoSitePhoto.dart';
// import '../../../sitePreview/data/models/SiteDetailData.dart';
import '../../../../widgets/start_rating_popup.dart';
import '../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../../explore/data/models/tmo_site_near_by_items.dart';
import '../../../explore/presentation/bloc/bottom_sheet/traveller_dialog_bloc.dart';
import '../../../explore/presentation/widgets/scanner/site_share_travelers.dart';
import '../../../outdoorSitePreview/presentation/widgets/star_rating.dart';
import '../../../sitePreview/data/models/OrganizationTmoSitePhoto.dart';
import '../../../sitePreview/data/models/SiteDetailData.dart';
import '../../../sitePreview/domain/use_cases/submit_report_content_usecase.dart';
import '../../../sitePreview/presentation/widgets/report_content_widget.dart';
import '../../../sitePreview/presentation/widgets/star_rating_widget.dart';
import '../../data/models/sitePhotoData/OrganizationTmoSite.dart';
import '../bloc/qr_code_scanner_bloc.dart';
import 'package:vector_math/vector_math_64.dart' as vector;


class QrcodeScanSitePreviewDetails extends StatefulWidget {
  static const String name = "ScanSitePhotoDetail";

  const QrcodeScanSitePreviewDetails({super.key});

  @override
  State<QrcodeScanSitePreviewDetails> createState() => _SitePreviewDetailsState();
}

class _SitePreviewDetailsState extends State<QrcodeScanSitePreviewDetails> {
  List<OrganizationTmoSitePhoto> organizationTmoSitePhotoList = [];

  List<OrganizationTmoSitePhoto> organizationTmoSitePhoto = [];
  bool isLoginUser = false;
  bool showThanksPage = false;
  bool showImmersiveContent = false; // New flag for immersive content
  bool hasShownPopup = false; // Flag to prevent multiple popups
  bool _hasShownInitialPopup = false; // Add this at the top with other variables
  int selectedIndex = 0;
  bool isPhotoSaved = false;
  bool isSiteRated = false;
  bool isFollowed = false;
  String companyName = "";
  int selectedRating = 0;
  int downLoadImageId = 0;
  bool showRatingDialog = false;
  int siteId = 0;
  String organizationDetailId = "";
  String photoAlbumName = "";
  String thankyouMessage = "";
  bool _isSubmittingRating = false;
  SiteDetailData? siteDetailData;
  // OrganizationTmoSite? organizationTmoSite;
  String downLoadMessage = "";
  // String fox  ="https://raw.githubusercontent.com/KhronosGroup/glTF-Sample-Models/master/2.0/Fox/glTF-Binary/Fox.glb";
  OrganizationTmoSitePhoto? photoData;
  bool isVisited = false;
  bool isFavourite = false;
  late AudioPlayer _audioPlayer;
  bool isAudio = false;
  bool _isPlaying = false;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;
  late ARKitController controller;

  @override
  void initState() {
    // siteId = scanData?.siteID ?? 0; // Store the siteId properly
    super.initState();
    final ScanData? scanData = context.read<QRCodeScannerBloc>().scanData;
    // siteId = scanData?.siteID ?? 0; // Initialize siteId here
    context.read<QRCodeScannerBloc>().add(GetSitePhotoDetail(
        GetSitePhotoParam(siteId: scanData?.siteID ?? 0, photoId: scanData?.photoID ?? 0)));
    _audioPlayer = AudioPlayer();
    siteId = scanData?.siteID?.toInt() ?? 0;
  }
  void _onVisitSite() {
    if (!isVisited && siteId != 0) {
      isVisited = true;
      context.read<QRCodeScannerBloc>().add(AddSiteVisitEvent(siteId));
    }
  }
  Future<void> _showRatingDialog() async {
    final bloc = context.read<QRCodeScannerBloc>();

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return StarRating(
              siteId: siteId,
              onRatingSelected: (rating) {
                setState(() {
                  selectedRating = rating;
                });
              },
              onDonePressed: () {
                if (selectedRating > 0) {
                  setState(() {
                    _isSubmittingRating = true;
                  });

                  bloc.add(
                    SubmitRatingEvent(
                      siteId: siteId,
                      rating: selectedRating,
                    ),
                  );
                  // BlocListener will handle navigation and UI
                } else {
                  Navigator.of(context).pop();
                  _navigateToExploreScreen();
                }
              },
              onMaybeLaterPressed: () {
                Navigator.of(context).pop();
                _navigateToExploreScreen();
              },
            );
          },
        );
      },
    );
  }

  Future<void> _showReportDialog() async {
    final bloc = context.read<QRCodeScannerBloc>();

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return ReportContentWidget(
              onHarmfulSelected: () {
                bloc.add(SubmitReportContentEvent(params: SubmitReportContentParams(siteId: (photoData?.organizationTmoSiteId??0).toInt(), photoId: photoData!.id!.toInt(),comments:"HARMFUL_OR_ABUSIVE")));
                Navigator.of(context).pop();
              },
              onExplicit: () {
                bloc.add(SubmitReportContentEvent(params: SubmitReportContentParams(siteId: (photoData?.organizationTmoSiteId??0).toInt(), photoId: (photoData?.id??0).toInt(),comments:"EXPLICIT_OR_INAPPROPRIATE")));
                Navigator.of(context).pop();
              },
              onMaybeLaterPressed: () {
                Navigator.of(context).pop();
              },
              onCopyrightViolation: () {
                bloc.add(SubmitReportContentEvent(params: SubmitReportContentParams(siteId: (photoData?.organizationTmoSiteId??0).toInt(), photoId: (photoData?.id??0).toInt(),comments:"COPYRIGHT_VIOLATION")));
                Navigator.of(context).pop();
              },
            );
          },
        );
      },
    );
  }

  // Add this method to navigate to explore screen
  void _navigateToExploreScreen() {
    // Navigate to explore screen - adjust route name as needed
    context.read<BottomNavigationBloc>().add(ShowAdAfterDoneEvent());

    context.go('/explore'); // or context.pushReplacementNamed('ExploreScreen.name');
  }

  // Show popup dialog when data is loaded
  void _showContentTypeDialog()  async{
    if(Platform.isAndroid){
      if(!await ArCoreController.checkArCoreAvailability()){
        return;
      }
    }

    if (hasShownPopup ) {
      return;
    }
    hasShownPopup = true;

    showCupertinoDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return CupertinoAlertDialog(
          title: const Text(
            'This checkpoint contains\nTime Site Immersive Content.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
          ),
          actions: [
            CupertinoDialogAction(
              onPressed: () {
                Navigator.of(context).pop();
                goNextScreen();
              },
              isDefaultAction: true,
              child: Text(
                'view_immersive_content'.tr(),
                style: TextStyle(
                  color: CupertinoColors.activeBlue,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            CupertinoDialogAction(
              onPressed: () {
                Navigator.of(context).pop();
                setState(() {
                  showImmersiveContent = false;
                });
              },
              child: Text(
                'view_standard_content'.tr(),
                style: TextStyle(
                  color: CupertinoColors.activeBlue,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _setupAudioPlayer(String audioLink) async {
    try {
      _audioPlayer.onDurationChanged.listen((newDuration) {
        setState(() {
          _duration = newDuration;
        });
      });

      _audioPlayer.onPositionChanged.listen((newPosition) {
        setState(() {
          _position = newPosition;
        });
      });

      _audioPlayer.onPlayerComplete.listen((v) {
        _audioPlayer.stop();
        _isPlaying = false;
      });

      await _audioPlayer.setSourceUrl(audioLink);
    } catch (e, stacktrack) {
      print("error audio - $stacktrack");
    }
  }

  @override
  void dispose() {
    _audioPlayer.stop();
    _audioPlayer.release();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<QRCodeScannerBloc, QRCodeScannerState>(
      builder: (context, state) {
        EasyLoading.dismiss();
        if (state is QRCodeScannerLoading) {
          return Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (Platform.isIOS && photoData?.isImmersiveContent == true && !hasShownPopup) {
          return Scaffold(
            backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (state is GetSitePhotoDetailSuccess || photoData != null) {
          if (state is GetSitePhotoDetailSuccess) {
            final responseData = state.response.data;
            print("response data ------ ${responseData?.organizationDetailId}");
            EasyLoading.dismiss();
            if (responseData == null || responseData.organizationTmoSitePhoto == null ||
                responseData.organizationTmoSitePhoto!.isEmpty) {
              // Handle case where no data was found for the scanned QR code
              WidgetsBinding.instance.addPostFrameCallback((_) {
                showDialog(
                  context: context,
                  builder: (context) =>
                      AlertDialog(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16.0),
                        ),
                        title: Row(
                          children: [
                            Icon(Icons.qr_code_scanner,
                                color: kCommonButtonBackgroundColor),
                            SizedBox(width: 8),
                            Text('text_invalid_QRCode'.tr(),
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: kCommonButtonBackgroundColor,
                              ),
                            ),
                          ],
                        ),
                        content: Text('text_invalid_QR_description'.tr(),
                          style: TextStyle(
                              fontSize: 16, color: kLightCommonTextColor),
                        ),
                        actionsAlignment: MainAxisAlignment.end,
                        actions: [
                          TextButton(
                            style: TextButton.styleFrom(
                              backgroundColor: kCommonButtonBackgroundColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 10),
                            ),
                            onPressed: () {
                              Navigator.pop(context);
                              context.pop(); // Go back to scanner
                            },
                            child: Text(
                              'text_ok'.tr(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                );
              });
              return Scaffold(
                body: Center(child: Text('no_data_found'.tr())),
              );
            }
            organizationDetailId = state.response.data?.organizationDetailId.toString() ?? "";
            companyName = state.response.data?.companyName ?? "";
            photoAlbumName = state.response.data?.photoAlbumName ?? "";
            thankyouMessage = state.response.data?.thankyouMessage ?? "";
            downLoadMessage = state.response.data?.downloadableMessage ?? "";
            photoData = responseData.organizationTmoSitePhoto!.first;
            isFollowed = state.response.data?.isFollowed ?? false;
            isPhotoSaved = state.response.data?.isPhotoSaved ?? false;
            isSiteRated = state.response.data?.isSiteRated ?? false;
            siteDetailData= state.response.data;
            print("is Saved ${isPhotoSaved}");
            print(state);
            print(state.response.data.toString());

            isAudio = false;

            if (photoData?.audioFileLink != null && photoData!.audioFileLink!.isNotEmpty &&
                _isAudioLink(photoData!.audioFileLink!)) {
              isAudio = true;
              print("Audio link----> ${isAudio}");
              _setupAudioPlayer(photoData!.audioFileLink!);
            }

            // // Show popup dialog after data is loaded
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (photoData?.isImmersiveContent ?? false) {
                _showContentTypeDialog();
              }
            });

            // Show immersive content if selected
            if (showImmersiveContent) {
              return _buildImmersiveContent();
            }
            return mainUI(context);
          }

          isAudio = false;
          if (photoData?.audioFileLink != null &&
              photoData!.audioFileLink!.isNotEmpty && _isAudioLink(photoData!.audioFileLink!)) {
            isAudio = true;
            _setupAudioPlayer(photoData!.audioFileLink!);
          }

          // // Show popup dialog after data is loaded
          WidgetsBinding.instance.addPostFrameCallback((_) {
           if (photoData?.isImmersiveContent ?? false) {
              _showContentTypeDialog();
            }
        });

          // Show immersive content if selected
          if (showImmersiveContent) {
            return _buildImmersiveContent();
          }

          return mainUI(context);
        }
        if (state is QRCodeScannerFailure) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: Text(
                  'error'.tr(),
                  style: Theme.of(context).dialogTheme.titleTextStyle,
                ),
                content: Text(
                  'failed_to_load_data'.tr(),
                  style: Theme.of(context).dialogTheme.contentTextStyle,
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                      context.pop(); // Go back to scanner
                    },
                    child: Text(
                      'text_ok'.tr(),
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                  ),
                ],
              ),
            );
          });

          if (photoData != null) {
            return mainUI(context);
          }
        }

        return mainUI(context);

        // Fallback widget
        // return Scaffold(
        //   body: Center(child: Text('scanning_qr_code'.tr())),
        // );
      },
      listener: (context, state) {
        EasyLoading.dismiss();
        if (state is QRCodeScannerInitial) {
          // Optional: Handle initial state
        }
        else if (state is QRCodeScannerLoading) {
          EasyLoading.show(status: 'Loading...');
        }
        else if (state is RatingSubmittedSuccess) {
          EasyLoading.dismiss();
          Navigator.of(context, rootNavigator: true).pop(); // Close dialog
          showSnackBar(context, "Thanks for your rating!");
          setState(() {
            isSiteRated = true;
            _isSubmittingRating = false;
          });
          // Navigate to explore screen after successful rating
          _navigateToExploreScreen();
        }else if(state is ReportContentSubmittingSuccessState){
          EasyLoading.dismiss();
          showThankReportContentDialog();
        }
        else if (state is SitePreviewFail) {
          _handleSitePreviewFailure(state);
        }else if(state is AddToSavePhotoApiSuccess){
          EasyLoading.dismiss();
          isPhotoSaved = true;
          showSnackBar(context, state.response.message! ?? "Photo saved successfully");
        }else if (state is FollowOrganizationSuccess) {
          EasyLoading.dismiss();
          // isFavourite = state.response.data.status;
          setState(() {
            isFollowed = state.response.data.status; // Update the local state
          });
          showSnackBar(context, state.response.message ?? "Operation successful");
        } else if (state is QRCodeScannerFailure) {
          EasyLoading.dismiss();
          try {
            if (state.failure is ExceptionFailure) {
              showSnackBar(context, state.failure.props.first.toString());
            } else if (state.failure is NetworkFailure) {
              showSnackBarNoInternet(context);
            } else if (state.failure is CacheFailure) {
              isLoginUser = false;
              print("CacheFailure: no token");
            }
          } catch (e) {
            isLoginUser = false;
            print("Exception: no token");
          }
        }
      },
    );
  }


  Widget mainUI(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final buttonWidth = screenWidth < 450 ? screenWidth * 0.8 : 350.0;
    final bool shouldShowSaveButton = photoData?.photoToSave?.id != null;

    if (photoData?.isImmersiveContent == true && !hasShownPopup) {
      return Container();
    }
    // final bool shouldShowSaveButton = organizationTmoSitePhotoList.any(
    //       (photo) => photo.isSaveEnabled ?? false,
    // );
    return Scaffold(
      backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            20.heightBox,
            if (!showThanksPage)
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(4),
                   child: Skeletonizer(
        enabled: photoAlbumName.isEmpty,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(onPressed: ()async{
              await _audioPlayer.stop();
              await _audioPlayer.release();
              context.pop();
            }, icon:  Icon(Icons.arrow_back_ios,color: Colors.blue))
            ,
            Text(
              photoAlbumName.isEmpty ? "Loading..." : photoAlbumName,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            IconButton(onPressed: () async{
              final value = await showMenu(
                context: context,
                position: const RelativeRect.fromLTRB(100, 100, 0, 0),
                items:  [
                  PopupMenuItem(
                    value: 'report',
                    padding: EdgeInsets.zero,
                    height: 32,
                    child: Center(child: Text('report_content'.tr())),
                  ),
                ],
              );

              if (value == 'report') {
                _showReportDialog();
              }
            }, icon: const Icon(Icons.more_horiz,color: Colors.grey,size: 32,))
          ],)
    ),
                  ),
                  Text(
                    photoData?.imageTitle ?? "",
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                  Card(
                    elevation: 2,
                    margin: EdgeInsets.all(16),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: Container(
                        height: MediaQuery.of(context).size.height / 3,
                        width: double.infinity,
                        child: photoData?.videoLink != null
                            ? ModelViewerVideoWidget(
                                modelUrl: photoData!.videoLink!,
                                onTap: () {
                                  setState(() {});
                                },
                                widgetHeight: MediaQuery.of(context).size.height / 3.3,
                              )
                            : photoData?.imageLink != null
                                ? GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => FullScreenWidget(
                                            imageUrl: photoData?.imageLink ?? "",
                                          ),
                                        ),
                                      );
                                    },
                                    child: isGlbFile(photoData?.imageLink ?? "")
                                        ? AspectRatio(
                                            aspectRatio: 1,
                                            child: Hero(
                                              tag: photoData?.imageLink ?? "",
                                              child: ModelViewerWidget(modelUrl: photoData?.imageLink ?? ""),
                                            ),
                                          )
                                        : Hero(
                                            tag: photoData?.imageLink ?? "",
                                            child: Image.network(
                                              photoData?.imageLink ?? "",
                                              fit: BoxFit.fitHeight,
                                              loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                                                if (loadingProgress == null) return child;
                                                return Center(
                                                  child: CircularProgressIndicator(
                                                    color: kCommonButtonBackgroundColor,
                                                    value: loadingProgress.expectedTotalBytes != null ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes! : null,
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                  )
                                : Center(
                                    child: CircularProgressIndicator(color: kCommonButtonBackgroundColor),
                                  ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Text(
                      photoData?.description ?? "",
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(fontSize: 16),
                    ),
                  ),
                ],
              ),
            if (showThanksPage)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(4),
                      child: Text(
                        companyName,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontSize: 18,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                    10.heightBox,
                    Padding(
                      padding: const EdgeInsets.all(4),
                      child:Row(
    crossAxisAlignment: CrossAxisAlignment.center,
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
    IconButton(onPressed: (){
    //  _handleBackButtonPress();
    }, icon:  Icon(Icons.arrow_back_ios,color: Colors.blue))
    ,
    Text(
    companyName,
    style: Theme.of(context).textTheme.titleSmall
        ?.copyWith(fontSize: 18, fontWeight: FontWeight.bold),
    ),

    TextButton(
    onPressed: (){
    String? mainImage=siteDetailData?.organizationTmoSitePhoto?.first.imageLink;
    String? audioLink=siteDetailData?.organizationTmoSitePhoto?.first.audioFileLink;
    for(OrganizationTmoSitePhoto photo  in siteDetailData?.organizationTmoSitePhoto ?? []){
    if(photo.isTitleImage==true){
    mainImage=photo.imageLink;
    audioLink=photo.audioFileLink;
    }
    }

    showCustomModalBottomSheet(
    context,
    BlocProvider<TravellerDialogBloc>(
    create: (context) =>
    GetIt.instance.get(),
    child: SiteShareTravelers(
    data: TmoSiteNearByItems(tmoSiteId: siteDetailData?.id as int?, photoAlbumName: siteDetailData?.photoAlbumName,albumLocation: siteDetailData?.albumLocation,createdByOrg:siteDetailData?.companyName,imageLink: mainImage,audioLink: audioLink ),
    ),
    ));
    },
    child: Text("Share",
    style: TextStyle(color: Colors.blue),
    ),
    )
    ])),
                    15.heightBox,
                    _buildConnectButton(context),
                    20.heightBox,
                    Text(
                      downLoadMessage,
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                          fontSize: 18, fontWeight: FontWeight.normal),
                    ),
                    8.heightBox,
                    Card(
                      elevation: 6,
                      margin: EdgeInsets.all(4),
                      color: Theme.of(context).appBarTheme.backgroundColor,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: Container(
                          padding: EdgeInsets.all(4.0),
                          color: Theme.of(context).appBarTheme.backgroundColor,
                          height: MediaQuery.of(context).size.height / 3.5,
                          width: MediaQuery.of(context).size.width * 0.70,
                          child: photoData?.imageLink != null
                              ? isGlbFile(photoData?.imageLink ?? "")
                                  ? AspectRatio(
                                      aspectRatio: 1,
                                      child: ModelViewerWidget(modelUrl: photoData?.imageLink ?? ""),
                                    )
                                  : GestureDetector(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => FullScreenWidget(
                                              imageUrl: photoData?.imageLink ?? "",
                                            ),
                                          ),
                                        );
                                      },
                                      child: Hero(
                                        tag: photoData?.imageLink ?? "",
                                        child: Image.network(
                                          photoData?.imageLink ?? "",
                                          fit: BoxFit.fitHeight,
                                          loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                                            if (loadingProgress == null) return child;
                                            return Center(
                                              child: CircularProgressIndicator(
                                                color: kCommonButtonBackgroundColor,
                                                value: loadingProgress.expectedTotalBytes != null ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes! : null,
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    )
                              : Center(
                                  child: CircularProgressIndicator(color: kCommonButtonBackgroundColor),
                                ),
                        ),
                      ),
                    ),
                    16.heightBox,
                    if (shouldShowSaveButton) _buildSaveButton(context, buttonWidth),

                  ],
                ),
              ),

            const Spacer(),

            if (isAudio && !showThanksPage)
              Column(
                children: [
                  Slider(
                    onChanged: (v) {},
                    value: _position.inSeconds.toDouble(),
                    min: 0,
                    max: _duration.inSeconds.toDouble(),
                    activeColor: HexColor.fromHex("#235de3"),
                    inactiveColor: Colors.grey,
                    thumbColor: Theme.of(context).colorScheme.onSurface,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(_formatDuration(_position),
                            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: HexColor.fromHex("#235de3"))),
                        IconButton(
                          icon: SvgPicture.asset(
                            _isPlaying ? kPauseIcon : kPalayIcon,
                            width: 40,
                            height: 40,
                          ),
                          onPressed: () {
                            if (_isPlaying) {
                              _audioPlayer.pause();
                            } else {
                              _audioPlayer.resume();
                            }
                            setState(() {
                              _isPlaying = !_isPlaying;
                            });
                          },
                        ),
                        Text(
                          _formatDuration(_duration),
                          style: Theme.of(context).textTheme.displaySmall?.copyWith(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: HexColor.fromHex("#235de3")),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () async {
                      await _audioPlayer.stop();
                      await _audioPlayer.release();
                      context.pop();
                    },
                    child: Text(
                      'btn_text_back'.tr(),
                      style: TextStyle(color: Colors.blue),
                    ),
                  ),
                  TextButton(
                    onPressed: () async {
                      _handleNext();
                    },
                    child: Text(
                      (showThanksPage || (photoData?.isLastPhoto ?? false))
                          ? 'btn_txt_done'.tr()
                          : 'site_crt_btn_text_next'.tr(),
                      style: TextStyle(color: Colors.blue),
                    ),
                  ),
                ],
              ),
            ),

            // Add Done button on thanks page
            // if (showThanksPage)
            //   Padding(
            //     padding: const EdgeInsets.all(16.0),
            //     child: SizedBox(
            //       width: double.infinity,
            //       child: TextButton(
            //         onPressed: () async {
            //           await _audioPlayer.stop();
            //           await _audioPlayer.release();
            //
            //           // Show rating dialog if site not rated yet
            //           if (!isSiteRated) {
            //             _showRatingDialog();
            //           } else {
            //             // If already rated, go directly to explore screen
            //             _navigateToExploreScreen();
            //           }
            //         },
            //         style: TextButton.styleFrom(
            //           backgroundColor: HexColor.fromHex("#235DE3"),
            //           shape: RoundedRectangleBorder(
            //             borderRadius: BorderRadius.circular(10),
            //           ),
            //           padding: const EdgeInsets.symmetric(vertical: 16),
            //         ),
            //         child: Text(
            //           'btn_txt_done'.tr(),
            //           style: const TextStyle(
            //             color: Colors.white,
            //             fontSize: 16,
            //             fontWeight: FontWeight.w600,
            //           ),
            //         ),
            //       ),
            //     ),
            //   ),
          ],
        ),
      ),
    );
  }


  _handleNext() async{
    _isPlaying = false;
    await _audioPlayer.stop();
    await _audioPlayer.release();
    _onVisitSite();
    if (showThanksPage) {
      // Currently on Thanks Page
      if (!isSiteRated) {
        _showRatingDialog();
      } else {
        _navigateToExploreScreen();
      }
    } else {
      // Currently on Photo Page
      if (photoData?.isLastPhoto ?? false) {
        setState(() {
          showThanksPage = true; // Navigate to Thanks Page
        });
      } else {
        context.pop(); // Pop to go to next photo
      }
    }
  }
  bool isGlbFile(String url) {
    return url.toLowerCase().endsWith('.glb');
  }


  bool _isAudioLink(String url) {
    final audioExtensions = ['.mp3', '.wav', '.aac', '.ogg', '.m4a'];

    // Remove query parameters if present
    final cleanUrl = url.split('?').first.toLowerCase();

    return audioExtensions.any((ext) => cleanUrl.endsWith(ext));
  }

  // bool _isAudioLink(String url) {
  //   final audioExtensions = ['.mp3', '.wav', '.aac', '.ogg', '.m4a'];
  //   return audioExtensions.any((ext) => url.toLowerCase().endsWith(ext));
  // }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    return "$twoDigitMinutes:$twoDigitSeconds";
  }
  void _addRemoveFavouriteClick(int id) {
    String orgId = organizationDetailId;
    if (orgId.isEmpty) {
      showSnackBar(context, "Organization ID not available");
      return;
    }

    context.read<QRCodeScannerBloc>().add(
      FollowOrganizationEvent(
        orgId: orgId,
        follow: !isFollowed,
      ),
    );
  }
  void _addToSavePhotoClick(num id) {
    setState(() {
      isPhotoSaved = true;
    });
    context.read<QRCodeScannerBloc>().add(AddToSavePhoto(id as int));
  }
  Widget _buildSaveButton(BuildContext context, double buttonWidth) {
    return TextButton(
      onPressed: isPhotoSaved
          ? null
          : () => _addToSavePhotoClick(photoData?.photoToSave?.id ?? 0),
      style: TextButton.styleFrom(
        fixedSize: Size(buttonWidth, 60),
        backgroundColor: isPhotoSaved
            ? Colors.grey[400]
            : HexColor.fromHex("#235DE3"),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (isPhotoSaved)
            const Icon(Icons.check, color: Colors.white, size: 24),
          if (isPhotoSaved) const SizedBox(width: 8),
          Text(isPhotoSaved ? "btn_you_saved".tr() : "btn_you_save".tr(),
            style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.white),
          ),
        ],
      ),
    );
  }



  Widget _buildConnectButton(BuildContext context) {
    return TextButton(
      onPressed: () => _addRemoveFavouriteClick(siteId),
      style: TextButton.styleFrom(
        fixedSize: const Size(300, 80),
        backgroundColor: isFollowed
            ? Colors.grey[400]
            : HexColor.fromHex("#235DE3"),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (isFollowed)
            const Icon(Icons.check, color: Colors.white, size: 24),
          const SizedBox(width: 8),
          // Flexible(
          //   child: Text(
          //     isFollowed
          //         ? "You're connected with\n$companyName"
          //         : "Connect with $companyName",
          //     textAlign: TextAlign.center,
          //     maxLines: 2,
          //     overflow: TextOverflow.ellipsis,
          //     style: Theme.of(context).textTheme.bodySmall!.copyWith(
          //       color: Colors.white,
          //     ),
          //   ),
          // ),
          Flexible(
            child: Text(
                isFollowed
                  ? "You're connected with\n$companyName"
                  : "Connect with $companyName",
              textAlign: TextAlign.center,
              maxLines: 4, // allow up to 4 lines
              softWrap: true, // enable line wrapping
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: Colors.white,
              ),
            ),
          ),

        ],
      ),
    );
  }
  Widget _buildImmersiveContent() {

    return ARKitSceneView(
      showFeaturePoints: true,
      enableTapRecognizer: true,
      planeDetection: ARPlaneDetection.horizontalAndVertical,
      onARKitViewCreated: onARKitViewCreated,
    );
  }

  void _handleSitePreviewFailure(SitePreviewFail state) {
    EasyLoading.dismiss();
    try {
      if (state.failure is ExceptionFailure) {
        if (state.failure.props.first.toString().contains("Photo already saved with user") ||
            state.failure.props.first.toString().contains("Photo saved successfully!")) {
          isPhotoSaved = true;
        } else {
          setState(() {
            isPhotoSaved = false;
          });
        }
        showSnackBar(context, "Photo saved successfully!");
      } else if (state.failure is NetworkFailure) {
        showSnackBarNoInternet(context);
      } else if (state.failure is CacheFailure) {
        isLoginUser = false;
      }
    } catch (e) {
      isLoginUser = false;
    }
  }

  void showThankReportContentDialog() {
    showCupertinoDialog(
      context: context,
      builder: (BuildContext context) {
        return CupertinoAlertDialog(
          content:  Text("txt_report_thank_feedback".tr(),textAlign: TextAlign.start,style: TextStyle(fontWeight: FontWeight.w400),),
          actions: [
            CupertinoDialogAction(
              isDefaultAction: true,
              onPressed: () {
                Navigator.of(context).pop();
              },
              child:  Text("text_ok".tr(),style: TextStyle(color: Colors.blue),),
            ),
          ],
        );
      },
    );
  }



  void onARKitViewCreated(ARKitController controller) {
    this.controller = controller;

    controller.onAddNodeForAnchor = (anchor) {
      if (anchor is ARKitImageAnchor &&
          anchor.referenceImageName == 'qr_marker' ) {
        final position = vector.Vector3(
          anchor.transform.getColumn(3).x,
          anchor.transform.getColumn(3).y,
          anchor.transform.getColumn(3).z,
        );

        final node = _getNodeFromFlutterAsset(position);
        controller.add(node);
        // isModelPlaced = true; // Prevent adding multiple times
      }
    };
  }
  void _onARTapHandler(ARKitTestResult point) {
    final position = vector.Vector3(
      point.worldTransform.getColumn(3).x,
      point.worldTransform.getColumn(3).y,
      point.worldTransform.getColumn(3).z,
    );
    final node = _getNodeFromFlutterAsset(position);
    controller.add(node);
  }

  ARKitGltfNode _getNodeFromFlutterAsset(vector.Vector3 position) {
    return ARKitGltfNode(
      assetType: AssetType.flutterAsset,
      url: "./assets/model/SheenChair.glb",
      scale: vector.Vector3.all(0.5),
      position: position,
    );
  }
  void goNextScreen() async{
    _onVisitSite();
     var reslute =await  context.pushNamed(IndoorImmersiveContentScreen.name, extra: siteDetailData, queryParameters: {"photoAlbumName": photoAlbumName});
     if(reslute!=null){
      var  result = reslute as bool;
      if(result){
        _handleNext();
      }else{
        await _audioPlayer.stop();
        await _audioPlayer.release();
        context.pop();
      }
     }else{
       await _audioPlayer.stop();
       await _audioPlayer.release();
       context.pop();
     }
  }

  void showCustomModalBottomSheet(BuildContext context, Widget child) {
    showGeneralDialog(
      context: context,
      barrierLabel: "label_barrier".tr(),
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.5),
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, anim1, anim2) {
        return Align(
          alignment: Alignment.bottomCenter,
          child: Material(
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(18),
                topRight: Radius.circular(18),
              ),
            ),
            child: child,
          ),
        );
      },
      transitionBuilder: (context, anim1, anim2, child) {
        return SlideTransition(
          position: Tween(
            begin: const Offset(1, 0), // Start from right
            end: Offset.zero,
          ).animate(anim1),
          child: child,
        );
      },
    );
  }
}




