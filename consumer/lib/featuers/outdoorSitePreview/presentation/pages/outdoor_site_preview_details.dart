import 'dart:io';
import 'package:arcore_plugin/arcore_plugin.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_svg/svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:tmo/core/constant/colors.dart';
import 'package:tmo/core/extension/number_extension.dart';
import 'package:tmo/widgets/model_viewer_widget.dart';
import '../../../../core/constant/images.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/extension/color_code_extension.dart';
import '../../../../core/services/sharedPreference.dart';
import '../../../../core/util/file_glb_utils.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../../widgets/model_viewer_video_widget.dart';
import '../../../../widgets/full_screen_widget.dart';
import '../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../../explore/data/models/tmo_site_near_by_items.dart';
import '../../../explore/presentation/bloc/bottom_sheet/traveller_dialog_bloc.dart';
import '../../../explore/presentation/widgets/scanner/site_share_travelers.dart';
import '../../../outdoor_immersive_content/presentation/pages/outdoor_immersive_content_screen.dart';
import '../../../sitePreview/data/models/OrganizationTmoSitePhoto.dart';
import '../../../sitePreview/data/models/SiteDetailData.dart';
import '../../../sitePreview/domain/use_cases/submit_report_content_usecase.dart';
import '../../../sitePreview/presentation/widgets/report_content_widget.dart';
import '../../../sitePreview/presentation/widgets/star_rating_widget.dart';
import '../bloc/outdoor_site_preview_bloc.dart';
import '../widgets/star_rating.dart';

class OutdoorSitePreviewDetails extends StatefulWidget {
  final int index;
  final bool fromExplorer;
  static const String name = "OutdoorSitePreview";

  const OutdoorSitePreviewDetails(
      {super.key, required this.index, required this.fromExplorer});

  @override
  State<OutdoorSitePreviewDetails> createState() => _SitePreviewDetailsState();
}

class _SitePreviewDetailsState extends State<OutdoorSitePreviewDetails> {
  List<OrganizationTmoSitePhoto> organizationTmoSitePhoto = [];
  bool isLoginUser = false;
  bool showThanksPage = false;
  int selectedIndex = 0;
  int siteId = 0;
  String photoAlbumName = "";
  String thankyouMessage = "";
  String downLoadMessage = "";
  OrganizationTmoSitePhoto? photoData = null;
  SiteDetailData? siteDetailData;
  bool isVisited = false;
  bool isFavourite = false;
  bool isSiteRated = false;
  bool isPhotoSaved = false;
  int selectedRating = 0;
  bool showRatingDialog = false;
  String companyName = "";
  bool _isSubmittingRating = false;
  String downLoadImageLink = "";
  int downLoadImageId = 0;
  bool showImmersiveContent = false; // New flag for immersive content
  bool hasShownPopup = false;

  late AudioPlayer _audioPlayer;
  bool isAudio = false;
  bool _isPlaying = false;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;

  @override
  void initState() {
    super.initState();
    siteDetailData = context.read<OutdoorSitePreviewBloc>().selectedItem;
    selectedIndex = widget.index;
    photoAlbumName = siteDetailData?.photoAlbumName ?? "";
    organizationTmoSitePhoto.addAll(context.read<OutdoorSitePreviewBloc>().selectedItem!.organizationTmoSitePhoto!);
    siteId = context.read<OutdoorSitePreviewBloc>().selectedItem!.id!.toInt();
    isFavourite = context.read<OutdoorSitePreviewBloc>().selectedItem!.isFavourite!;
    isSiteRated = context.read<OutdoorSitePreviewBloc>().selectedItem!.isSiteRated ?? false;
    companyName = context.read<OutdoorSitePreviewBloc>().selectedItem!.companyName ?? "";
    thankyouMessage = context.read<OutdoorSitePreviewBloc>().selectedItem!.thankyouMessage ?? "";
    downLoadMessage = context.read<OutdoorSitePreviewBloc>().selectedItem!.downloadableMessage ?? "";
    isPhotoSaved = context.read<OutdoorSitePreviewBloc>().selectedItem!.isPhotoSaved ?? false;
    print("Before function calll");
    _checkAndShowTravelSafety();
    print("After function calll");

    if (organizationTmoSitePhoto.isNotEmpty) {
      photoData = organizationTmoSitePhoto[selectedIndex];
    }


    for (var item in organizationTmoSitePhoto) {
      if (item.isSaveEnabled ?? false) {
        downLoadImageLink = item.imageLink ?? "";
        downLoadImageId = item.id!.toInt();
        break;
      }
    }

    context.read<OutdoorSitePreviewBloc>().add(PreviewCheckUserLoginEvent());
    _audioPlayer = AudioPlayer();
    _onNextClick(organizationTmoSitePhoto[selectedIndex]);
     // Add this line

  }
  Future<void> _checkAndShowTravelSafety() async {
    print("Function called");
    final String siteId = SiteDetailData.fromJson(siteDetailData!.toJson()).id.toString();
    print("Site id from shared prefrence: ${siteId}");
    final bool hasVisited = await SharedPreferencesHelper.hasVisitedSite(siteId);

    if (!hasVisited) {
      // Show dialog and mark as visited
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showTravelSafetyDialog(context);
      });
      await SharedPreferencesHelper.addVisitedSite(siteId);
    }
  }
  void showTravelSafetyDialog(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (BuildContext context) {
        return CupertinoAlertDialog(
          title: const Text("Travel Safely!"),
          content: const Text("\nPlease obey all traffic laws and signals when driving, walking, or taking public transportation.\n\n"
              "Be aware of your surroundings and be mindful of pedestrians, cyclists, and other vehicles.\n\n"
              "Your safety is our priority.\n"
              "Travel responsibly!",textAlign: TextAlign.start,style: TextStyle(fontWeight: FontWeight.w400),),
          actions: [
            CupertinoDialogAction(
              isDefaultAction: true,
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text("OK",style: TextStyle(color: Colors.blue),),
            ),
          ],
        );
      },
    );
  }

  void _showContentTypeDialog() async {
    if (Platform.isAndroid) {
      if (!await ArCoreController.checkArCoreAvailability()) {
        return;
      }
    }
    if (hasShownPopup) {
      return;
    }
    hasShownPopup = true;

    showCupertinoDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return CupertinoAlertDialog(
          title: Text(
            'this_checkpoint_contains_time_site_immersive_content'.tr(),
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
          ),
          actions: [
            CupertinoDialogAction(
              onPressed: () {
                Navigator.of(context).pop();
                  setState(() {
                  showImmersiveContent = false;
                });
                goNextScreen();
              },
              isDefaultAction: true,
              child: Text(
                'view_immersive_content'.tr(),
                style: const TextStyle(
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
                style: const TextStyle(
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

  Future<void> _showRatingDialog() async {
    final bloc = context.read<OutdoorSitePreviewBloc>();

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
                } else {
                  Navigator.of(context).pop();
                  _navigateAfterDone();
                }
              }, onMaybeLaterPressed: () {
               Navigator.of(context).pop();
              _navigateAfterDone();
            },
            );
          },
        );
      },
    );
  }

  void _navigateAfterDone() {
    context.read<BottomNavigationBloc>().add(ShowAdAfterDoneEvent());
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OutdoorSitePreviewBloc, OutdoorSitePreviewState>(
      builder: (context, state) {
        EasyLoading.dismiss();
        if (state is OutdoorSitePreviewInitial) {} else
        if (state is SitePreviewLoading) {} else
        if (state is UserTokenSuccessState) {
          if (state.token.isNotEmpty) {
            isLoginUser = true;
          } else {
            isLoginUser = false;
          }
        } else if (state is SelectedPhotoIndex) {

        } else if (state is AddToFavouriteApiSuccess) {
          isFavourite = true;
        } else if (state is RemoveFromFavouriteApiSuccess) {
          isFavourite = false;
        }
        return mainUI(context);
      },
      listener: (context, state) {
        EasyLoading.dismiss();
        if (state is OutdoorSitePreviewInitial) {} else
        if (state is SitePreviewLoading) {
          EasyLoading.show(status: 'Loading...');
        } else if (state is SitePreviewApiSuccess) {
          EasyLoading.dismiss();
          isPhotoSaved = state.response.isPhotoSaved!;
          photoAlbumName = state.response.photoAlbumName ?? "";
          print("Photo album name : ${state.response.photoAlbumName}");
          thankyouMessage = state.response.thankyouMessage ?? "";
          downLoadMessage = state.response.downloadableMessage ?? "";
          organizationTmoSitePhoto.clear();
          organizationTmoSitePhoto.addAll(
              state.response.organizationTmoSitePhoto!);
          photoData = organizationTmoSitePhoto.first;

          if (photoData?.isImmersiveContent ?? false) {
            _showContentTypeDialog();
          }
          isAudio = false;
          if (photoData?.audioFileLink != null &&
              photoData!.audioFileLink!.isNotEmpty &&
              _isAudioLink(photoData?.audioFileLink ?? "")) {
            isAudio = true;
            _setupAudioPlayer(photoData!.audioFileLink!);
          }
        } else if (state is SelectedPhotoIndex) {
          EasyLoading.dismiss();
          photoData = state.selectedData;
          downLoadImageId = photoData!.id!.toInt();
          if (photoData?.isImmersiveContent ?? false) {
            if(((organizationTmoSitePhoto.length-1)!=selectedIndex))
               _showContentTypeDialog();
          }
          isAudio = false;
          if (photoData?.audioFileLink != null && photoData!.audioFileLink!.isNotEmpty && _isAudioLink(photoData?.audioFileLink ?? "")) {
            isAudio = true;
            _setupAudioPlayer(photoData!.audioFileLink!);
          }
        } else if (state is AddToFavouriteApiSuccess) {
          EasyLoading.dismiss();
          showSnackBar(context, state.response.message!);
        } else if (state is RatingSubmittedSuccess) {
          EasyLoading.dismiss();
          Navigator.of(context, rootNavigator: true).pop();
          showSnackBar(context, "Thanks for your rating!");
          setState(() {
            isSiteRated = true;
            _isSubmittingRating = false;
          });
          _navigateAfterDone();
        } else if (state is RemoveFromFavouriteApiSuccess) {
          EasyLoading.dismiss();
          showSnackBar(context, state.response.message!);
        } else if(state is ReportContentSubmittingSuccessState){
          EasyLoading.dismiss();
          showThankReportContentDialog();
        } else if (state is AddToSavePhotoApiSuccess) {
          EasyLoading.dismiss();
          isPhotoSaved = true;
          showSnackBar(context, state.response.message!);
        } else if (state is FollowOrganizationSuccess) {
          isFavourite = state.response.data.status;
          siteDetailData?.isFollowed = state.response.data.status;

          showSnackBar(
              context, state.response.message ?? "Operation successful");
        } else if (state is SitePreviewFail) {
          EasyLoading.dismiss();
          try {
            if (state.failure is ExceptionFailure) {
              if (state.failure.props.first.toString().contains(
                  "Photo already saved with user") ||
                  state.failure.props.first.toString().contains(
                      "Photo saved successfully")) {
                setState(() {
                  isPhotoSaved = true;
                });
              }
              showSnackBar(context, state.failure.props.first.toString());
            } else if (state.failure is NetworkFailure) {
              showSnackBarNoInternet(context);
            } else if (state.failure is CacheFailure) {
              isLoginUser = false;
              print(" CacheFailure no token");
            }
          } catch (e) {
            isLoginUser = false;
            print("Exception no token");
          }
        }
      },
    );
  }

  Widget mainUI(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final buttonWidth = screenWidth < 450 ? screenWidth * 0.8 : 350.0;
    return Scaffold(
      backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            10.heightBox,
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
                  if (showThanksPage) {
                    setState(() {
                      showThanksPage = false;
                      _isPlaying = false;
                      _onNextClick(organizationTmoSitePhoto.last);
                    });
                  } else if (selectedIndex > 0) {
                    selectedIndex = selectedIndex - 1;
                    _isPlaying = false;
                    await _audioPlayer.stop();
                    await _audioPlayer.release();
                    _onNextClick(organizationTmoSitePhoto[selectedIndex]);
                  } else {
                    _isPlaying = false;
                    await _audioPlayer.stop();
                    await _audioPlayer.release();
                    context.pop(0);
                  }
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
                  Skeletonizer(
                    enabled: (photoData?.imageTitle ?? "").isEmpty,
                    child: Text(
                      (photoData?.imageTitle ?? "").isEmpty ? "Loading title..." : photoData!.imageTitle!,
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ),
                  Card(
                    elevation: 2,
                    margin: EdgeInsets.all(8),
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
                                                return Skeletonizer(
                                                  enabled: true,
                                                  child: Container(
                                                    width: double.maxFinite,
                                                    height: 250,
                                                    color: Colors.white,
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                  )
                                : Skeletonizer(
                                    enabled: true,
                                    child: Container(
                                      width: double.maxFinite,
                                      height: 250,
                                      color: Colors.grey[300],
                                    ),
                                  ),
                      ),
                    ),
                  ),
                  _buildDescriptionScrollable(context),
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
                    10.heightBox,
                    Padding(
                      padding: const EdgeInsets.all(4),
                      child: Text(
                        textAlign: TextAlign.center,
                        thankyouMessage,
                        style: Theme.of(context).textTheme.displayLarge?.copyWith(
                            fontSize: 16, fontWeight: FontWeight.normal),
                      ),
                    ),

                    10.heightBox,

                    TextButton(
                      onPressed: (siteDetailData?.isFollowed ?? false)
                          ? null : () {
                        _addRemoveFavouriteClick(widget.index);
                      },
                      style: TextButton.styleFrom(
                        fixedSize: Size(buttonWidth, 60),
                        backgroundColor: (siteDetailData?.isFollowed ?? false)
                            ? Colors.grey[400]
                            : HexColor.fromHex("#235DE3"),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (siteDetailData?.isFollowed ?? false)
                            const Icon(Icons.check, color: Colors.white, size: 24),
                          const SizedBox(width: 8),
                          // Text((siteDetailData?.isFollowed ?? false)
                          //       ? "btn_connected_with_organization".tr(args: [companyName])
                          //       : "btn_connect_with_organization".tr(args: [companyName]),
                          //   textAlign: TextAlign.center,
                          //   style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.white,),
                          // ),
                          Flexible( // allows wrapping
                            child: Text(
                              (siteDetailData?.isFollowed ?? false)
                                  ? "btn_connected_with_organization".tr(args: [companyName])
                                  : "btn_connect_with_organization".tr(args: [companyName]),
                              textAlign: TextAlign.center,
                              maxLines: 4, // allow up to 4 lines
                              softWrap: true,
                              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    20.heightBox,
                    if (photoData?.isSaveEnabled ?? false)
                      Padding(
                      padding: const EdgeInsets.all(4),
                      child: Text(
                        textAlign: TextAlign.center,
                        downLoadMessage,
                        style: Theme.of(context).textTheme.displayLarge?.copyWith(
                            fontSize: 16, fontWeight: FontWeight.normal),
                      ),
                    ),
                    if (photoData?.isSaveEnabled ?? false)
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
                                              return Skeletonizer(
                                                enabled: true,
                                                child: Container(
                                                  width: double.maxFinite,
                                                  height: 250,
                                                  color: Colors.white,
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                )
                              : Skeletonizer(
                                  enabled: true,
                                  child: Container(
                                    width: double.maxFinite,
                                    height: 250,
                                    color: Colors.white,
                                  ),
                                ),
                        ),
                      ),
                    ),

                    16.heightBox,
                    if (photoData?.isSaveEnabled ?? false)
                      TextButton(
                        onPressed: isPhotoSaved
                            ? null
                            : () {
                          _addToSavePhotoClick(downLoadImageId);
                        },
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
                              const Icon(Icons.check, color: Colors.white,
                                size: 24,),
                            if (isPhotoSaved) const SizedBox(width: 8),
                            Text(isPhotoSaved
                                ? "btn_you_saved".tr()
                                : "btn_you_save".tr(),
                              style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.white),
                            ),
                          ],
                        ),
                      )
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
                            style: Theme.of(context).textTheme.displaySmall
                                ?.copyWith(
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
                          style: Theme
                              .of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(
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
                      if (showThanksPage) {
                        setState(() {
                          showThanksPage = false;
                          _isPlaying = false;
                          _onNextClick(organizationTmoSitePhoto.last);
                        });
                      } else if (selectedIndex > 0) {
                        selectedIndex = selectedIndex - 1;
                        _isPlaying = false;
                        await _audioPlayer.stop();
                        await _audioPlayer.release();
                        _onNextClick(organizationTmoSitePhoto[selectedIndex]);
                      } else {
                        _isPlaying = false;
                        await _audioPlayer.stop();
                        await _audioPlayer.release();
                        context.pop(0);
                      }
                    },
                    child: Text(
                      'btn_text_back'.tr(),
                      style: TextStyle(color: Colors.blue),
                    ),
                  ),
                  if (!widget.fromExplorer)
                    TextButton(
                      onPressed: () async {
                        if (showThanksPage) {
                          // if ((siteDetailData?.isFollowed ?? false) && isVisited && !isSiteRated) {
                          if (isVisited && !isSiteRated) {
                            await _showRatingDialog();
                          } else {
                            context.read<BottomNavigationBloc>().add(
                                ShowAdAfterDoneEvent());
                            _navigateAfterDone();
                          }
                        } else if (selectedIndex < organizationTmoSitePhoto.length - 1) {
                          // Navigate to next image by popping and pushing with new index
                          _isPlaying = false;
                          await _audioPlayer.stop();
                          await _audioPlayer.release();
                          context.pop(1 + selectedIndex);
                          _onVisitSite();
                        } else if (organizationTmoSitePhoto.length - 1 == selectedIndex) {
                          _isPlaying = false;
                          await _audioPlayer.stop();
                          await _audioPlayer.release();
                          _onVisitSite();
                          OrganizationTmoSitePhoto? photoShow = organizationTmoSitePhoto.firstWhere(
                                (photo) => photo.isSaveEnabled ?? false,
                            orElse: () {
                              return organizationTmoSitePhoto.firstWhere(
                                    (photo) => photo?.isTitleImage ?? false,
                                orElse: () => organizationTmoSitePhoto.first,
                              );
                            },
                          );
                          context.read<OutdoorSitePreviewBloc>().add(SelectedPhotoEvent(photoShow));
                          setState(() {
                            showThanksPage = true;
                          });
                        }
                      },
                      child: Text(
                        'site_crt_btn_text_next'.tr(),
                        style: TextStyle(color: Colors.blue),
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
  Widget _buildDescriptionScrollable(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 0.0),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.15,
            ),
            child: Scrollbar(
              thumbVisibility: true,
              radius: const Radius.circular(8),
              thickness: 4,
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(right: 8.0),
                physics: const BouncingScrollPhysics(),
                child: Skeletonizer(
                  enabled: (photoData?.description ?? "").isEmpty,
                  child: Text(
                    (photoData?.description ?? "").isEmpty ? "Loading description..." : photoData!.description!,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 14,
                  ),
                ),
                )
              ),
            ),
          );
        },
      ),
    );
  }

  void _addToSavePhotoClick(int id) {
    setState(() {
      isPhotoSaved = true;
    });
    context.read<OutdoorSitePreviewBloc>().add(AddToSavePhoto(id));
  }

  void _addRemoveFavouriteClick(int id) {
    String orgId = siteDetailData?.organizationDetailId?.toString() ?? '';
    if (orgId.isEmpty) {
      showSnackBar(context, "text_organization_id_not_available".tr());
      return;
    }

    context.read<OutdoorSitePreviewBloc>().add(
      FollowOrganizationEvent(
        orgId: orgId,
        follow: !(siteDetailData?.isFollowed ?? false),
      ),
    );
  }

  void _onNextClick(OrganizationTmoSitePhoto data) {
    if (!isVisited) {
      context.read<OutdoorSitePreviewBloc>().add(AddSiteVisitEvent(siteId));
    }
    context.read<OutdoorSitePreviewBloc>().add(SelectedPhotoEvent(data));
  }

  void goNextScreen() async {
    if (showImmersiveContent) {
      _showContentTypeDialog();
      return;
    }


    showImmersiveContent = false;
    var reslute = await context.pushNamed(
        OutdoorImmersiveContentScreen.name, extra: photoData,
        queryParameters: {'photoAlbumName': photoAlbumName ?? ''});
    if (reslute != null) {
      showImmersiveContent = false;

      if (selectedIndex < organizationTmoSitePhoto.length - 1) {
        // Navigate to next image by popping and pushing with new index
        _isPlaying = false;
         await _audioPlayer.release();
        context.pop(1 + selectedIndex);
        _onVisitSite();
      } else if (organizationTmoSitePhoto.length - 1 == selectedIndex) {
        _isPlaying = false;
        showImmersiveContent = false;
        await _audioPlayer.stop();
        await _audioPlayer.release();
        _onVisitSite();
        var photoShow = organizationTmoSitePhoto.firstWhere(
                (photo) => photo.isSaveEnabled ?? false,
            orElse: () => organizationTmoSitePhoto.first);

        context.read<OutdoorSitePreviewBloc>().add(SelectedPhotoEvent(photoShow));
        setState(() {
          showThanksPage = true;
        });
      }
    } else {
      if (selectedIndex > 0) {
        selectedIndex = selectedIndex - 1;
        _isPlaying = false;
        await _audioPlayer.stop();
        await _audioPlayer.release();
        _onNextClick(organizationTmoSitePhoto[selectedIndex]);
      } else {
        _isPlaying = false;
        await _audioPlayer.stop();
        await _audioPlayer.release();
        context.pop(0);
      }
    }
  }

  void _onVisitSite() {
    if (!isVisited) {
      isVisited = true;
      context.read<OutdoorSitePreviewBloc>().add(AddSiteVisitEvent(siteId));
    }
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    return "$twoDigitMinutes:$twoDigitSeconds";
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
  Future<void> _showReportDialog() async {
    final bloc = context.read<OutdoorSitePreviewBloc>();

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