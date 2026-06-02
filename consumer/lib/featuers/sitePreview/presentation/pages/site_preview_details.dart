import 'dart:io';

import 'package:arcore_plugin/arcore_plugin.dart';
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
import 'package:tmo/core/extension/number_extension.dart';
import 'package:tmo/core/util/file_glb_utils.dart';
import 'package:tmo/featuers/outdoorSitePreview/presentation/widgets/star_rating.dart';
import 'package:tmo/featuers/qr_code_scanner/presentation/pages/qr_code_scanner.dart';
import 'package:tmo/featuers/sitePreview/data/models/SiteDetailData.dart';
import 'package:tmo/featuers/sitePreview/domain/use_cases/submit_report_content_usecase.dart';
import 'package:tmo/widgets/model_viewer_widget.dart';
import '../../../../core/constant/colors.dart';
import '../../../../core/constant/images.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/extension/color_code_extension.dart';
import '../../../../core/services/sharedPreference.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../../widgets/model_viewer_video_widget.dart';
import '../../../../widgets/image_viewer_dialog.dart';
import '../../../../widgets/full_screen_widget.dart';
import '../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../../direction/presentation/pages/directions_outdoor_screen.dart';
import '../../../explore/data/models/tmo_site_near_by_items.dart';
import '../../../explore/presentation/bloc/bottom_sheet/traveller_dialog_bloc.dart';
import '../../../explore/presentation/widgets/scanner/site_share_travelers.dart';
import '../../../outdoor_immersive_content/presentation/pages/outdoor_immersive_content_screen.dart';
import '../../data/models/OrganizationTmoSitePhoto.dart';
import '../bloc/site_preview_bloc.dart';
import '../widgets/report_content_widget.dart';
import '../widgets/star_rating_widget.dart';

class SitePreviewDetails extends StatefulWidget {
  final int id;
  final int ticketId;
  static const String name = "SitePreview";

  const SitePreviewDetails(
      {super.key, required this.id, required this.ticketId});

  @override
  State<SitePreviewDetails> createState() => _SitePreviewDetailsState();
}

class _SitePreviewDetailsState extends State<SitePreviewDetails> {
  List<OrganizationTmoSitePhoto> organizationTmoSitePhotoList = [];
  bool isLoginUser = false;
  bool showThanksPage = false;
  bool isVisited = false;
  bool isPhotoSaved = false;
  bool isFavourite = false;
  bool isSiteRated = false;
  bool isFollowed = false;
  int selectedIndex = 0;
  SiteDetailData? siteDetailData;
  int selectedRating = 0;
  bool showRatingDialog = false;
  bool _isSubmittingRating = false;
  bool showImmersiveContent = false; // New flag for immersive content
  bool hasShownPopup = false;
  bool isAlbumLocation = false;

  String photoAlbumName = "";
  String thankyouMessage = "";
  String downLoadMessage = "";
  String downLoadImageLink = "";
  String companyName = "";
  int downLoadImageId = 0;
  OrganizationTmoSitePhoto? photoData;
  late AudioPlayer _audioPlayer;
  bool isAudio = false;
  bool _isPlaying = false;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;

  @override
  void initState() {
    super.initState();
    print("Site preview screen");
    context.read<SitePreviewBloc>().add(SitePreviewGetDataEvent(widget.id, widget.ticketId));
    context.read<SitePreviewBloc>().add(PreviewCheckUserLoginEvent());
    _audioPlayer = AudioPlayer();
    if(siteDetailData?.albumLocation == 0) {
      _checkAndShowTravelSafety(); // Add this line
    }
  }
  Future<void> _checkAndShowTravelSafety() async {
    final String siteId = widget.id.toString();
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
        setState(() {
          _isPlaying = false;
        });
      });

      await _audioPlayer.setSourceUrl(audioLink);
    } catch (e, stacktrack) {
      print("error audio - $stacktrack");
    }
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
                setState(() {
                  showImmersiveContent = false;
                });
                goNextScreen();
              },
              isDefaultAction: true,
              child: const Text(
                'View Immersive Content',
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
              child: const Text(
                'View Standard Content',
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

  void goNextScreen() async {
    if (showImmersiveContent) {
      _showContentTypeDialog();
      return;
    }

    var reslute = await context.pushNamed(OutdoorImmersiveContentScreen.name,
        extra: photoData,
        queryParameters: {'photoAlbumName': photoAlbumName ?? ''});
    if (reslute != null) {
      _handleNextButtonPress(false);
    } else {
      _handleBackButtonPress();
    }
  }

  @override
  void dispose() {
    _audioPlayer.stop();
    _audioPlayer.release();
    super.dispose();
  }

  Future<void> _showRatingDialog() async {
    final bloc = context.read<SitePreviewBloc>();

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return StarRating(
              siteId: widget.id,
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
                      siteId: widget.id,
                      rating: selectedRating,
                    ),
                  );
                } else {
                  Navigator.of(context).pop();
                  _navigateAfterDone();
                }
              },
              onMaybeLaterPressed: () {
                Navigator.of(context).pop();
                _navigateAfterDone();
              },
            );
          },
        );
      },
    );
  }



  Future<void> _showReportDialog() async {
    final bloc = context.read<SitePreviewBloc>();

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



  void _navigateAfterDone() {
    context.read<BottomNavigationBloc>().add(ShowAdAfterDoneEvent());
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SitePreviewBloc, SitePreviewState>(
      builder: (context, state) {
        if (state is SitePreviewInitial) {
        } else if (state is SitePreviewLoading) {
        } else if (state is UserTokenSuccessState) {
          isLoginUser = state.token.isNotEmpty;
        } else if (state is SelectedPhotoIndex) {
          _handleSelectedPhoto(state);
        } else if (state is AddToFavouriteApiSuccess) {
          isFavourite = true;
        } else if (state is RemoveFromFavouriteApiSuccess) {
          isFavourite = false;
        }
        return _buildMainUI(context);
      },
      listener: (context, state) {
        EasyLoading.dismiss();
        if (state is SitePreviewInitial) {
        } else if (state is SitePreviewLoading) {
          EasyLoading.show(status: 'Loading...');
        } else if (state is SitePreviewApiSuccess) {
          EasyLoading.dismiss();
          _handleSitePreviewSuccess(state);
        } else if (state is ShowThanksPopState) {
          showThanksPage = true;
        } else if (state is AddToFavouriteApiSuccess) {
          EasyLoading.dismiss();
          showSnackBar(context, state.response.message!);
        } else if (state is RemoveFromFavouriteApiSuccess) {
          EasyLoading.dismiss();
          showSnackBar(context, state.response.message!);
        }else if(state is ReportContentSubmittingSuccessState){
          EasyLoading.dismiss();
          showThankReportContentDialog();
        } else if (state is AddToSavePhotoApiSuccess) {
          EasyLoading.dismiss();
          isPhotoSaved = true;
          showSnackBar(context, state.response.message!);
        } else if (state is AddSiteVisitApiSuccess) {
          isVisited = true;
        } else if (state is FollowOrganizationSuccess) {
          EasyLoading.dismiss();
          isFavourite = state.response.data.status;
          siteDetailData?.isFollowed = state.response.data.status;
          showSnackBar(
              context, state.response.message ?? "Operation successful");
        } else if (state is RatingSubmittedSuccess) {
          EasyLoading.dismiss();
          Navigator.of(context, rootNavigator: true).pop();
          showSnackBar(context, "Thanks for your rating!");
          setState(() {
            isSiteRated = true;
            _isSubmittingRating = false;
          });
          _navigateAfterDone();
        } else if (state is SitePreviewFail) {
          _handleSitePreviewFailure(state);
        }
      },
    );
  }

  void _handleSitePreviewSuccess(SitePreviewApiSuccess state) {
    EasyLoading.dismiss();
    isPhotoSaved = state.response.isPhotoSaved!;
    siteDetailData = state.response;
    companyName = state.response.companyName!;
    photoAlbumName = state.response.photoAlbumName!;
    thankyouMessage = state.response.thankyouMessage!;
    downLoadMessage = state.response.downloadableMessage!;
    isFavourite = state.response.isFavourite!;
    isFollowed = state.response.isFollowed!;
    isSiteRated = state.response.isSiteRated!;

    organizationTmoSitePhotoList.clear();
    organizationTmoSitePhotoList
        .addAll(state.response.organizationTmoSitePhoto!);

    // final savablePhoto = organizationTmoSitePhotoList.firstWhere(
    //   (photo) => photo.isSaveEnabled ?? false,
    //   orElse: () => organizationTmoSitePhotoList.first,
    // );
    final savablePhoto = organizationTmoSitePhotoList.firstWhere(
          (photo) => photo.isSaveEnabled ?? false,
      orElse: () => organizationTmoSitePhotoList.isNotEmpty
          ? organizationTmoSitePhotoList.first
          : OrganizationTmoSitePhoto(),
    );

    if(savablePhoto.isSaveEnabled??false){
      downLoadImageId = savablePhoto.id!.toInt();
    }else{
      downLoadImageId=0;
      isPhotoSaved=false;
    }


    photoData = savablePhoto;

    if (organizationTmoSitePhotoList.isNotEmpty) {
      photoData = organizationTmoSitePhotoList.first;
    }

    if (photoData?.isImmersiveContent ?? false) {
      _showContentTypeDialog();
    }

    isAudio = false;
    if (photoData?.audioFileLink != null && photoData!.audioFileLink!.isNotEmpty && _isAudioLink(photoData?.audioFileLink ?? "")) {
      isAudio = true;
      _setupAudioPlayer(photoData!.audioFileLink!);
    }
  }

  void _handleSelectedPhoto(SelectedPhotoIndex state) {
    photoData = state.selectedData;
    if (photoData?.isSaveEnabled ?? false) {
      downLoadImageId = photoData!.id!.toInt();
    }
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
        showSnackBar(context, state.failure.props.first.toString());
      } else if (state.failure is NetworkFailure) {
        showSnackBarNoInternet(context);
      } else if (state.failure is CacheFailure) {
        isLoginUser = false;
      }
    } catch (e) {
      isLoginUser = false;
    }
  }

  Widget _buildMainUI(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final buttonWidth = screenWidth < 450 ? screenWidth * 0.8 : 350.0;
    final bool shouldShowSaveButton = organizationTmoSitePhotoList.any(
      (photo) => photo.isSaveEnabled ?? false,
    );
    print("isAudio $isAudio");

    return Scaffold(
      backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            10.heightBox,
            if (!showThanksPage) _buildPreviewContent(context),
            if (showThanksPage)
              _buildThanksContent(context, buttonWidth, shouldShowSaveButton),
            const Spacer(),
            if (isAudio && !showThanksPage) _buildAudioPlayerControls(context),
            _buildNavigationButtons(context, buttonWidth, shouldShowSaveButton),
          ],
        ),
      ),
    );
  }

  Widget _buildPreviewContent(BuildContext context) {
    print("call --->$photoAlbumName");
    return Column(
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
                IconButton(onPressed: (){
                  _handleBackButtonPress();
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

            )),
        Skeletonizer(
          enabled: photoData?.imageTitle == null,
          child: Text(
            (photoData?.imageTitle == null)
                ? "Loading..."
                : (photoData?.imageTitle ?? ""),
            style: Theme.of(context).textTheme.labelSmall,
          ),
        ),
        SizedBox(
          height: 250,
          child: _buildMediaPreview(context),
        ),
        _buildDescriptionScrollable(context),
      ],
    );
  }

  Widget _buildMediaPreview(BuildContext context) {
    return Card(
      elevation: 2,
      margin: EdgeInsets.all(8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: Container(
          height: MediaQuery.of(context).size.height / 3.3,
          width: double.infinity,
          child: _getMediaWidget(),
        ),
      ),
    );
  }

   Widget _getMediaWidget() {
     if (photoData?.videoLink != null) {
       return ModelViewerVideoWidget(
         modelUrl: photoData!.videoLink!,
         onTap: () => setState(() {}),
         widgetHeight: MediaQuery.of(context).size.height / 3.3,
       );
     } else if (photoData?.imageLink != null) {
       return GestureDetector(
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
             : MouseRegion(
                 cursor: SystemMouseCursors.click,
                 child: Hero(
                   tag: photoData?.imageLink ?? "",
                   child: Image.network(
                     photoData?.imageLink ?? "",
                     fit: BoxFit.fitHeight,
                     loadingBuilder: (BuildContext context, Widget child,
                         ImageChunkEvent? loadingProgress) {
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
               ),
       );
     }
     return Skeletonizer(
       enabled: true,
       child: Container(
         width: double.maxFinite,
         height: 250,
         color: Colors.grey[300],
       ),
     );
   }

  Widget _buildDescriptionScrollable(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 16.0),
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
                      (photoData?.description?.isNotEmpty ?? false)
                          ? photoData!.description!
                          : "Loading description...",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 14,
                          ),
                    ),
                  )),
            ),
          );
        },
      ),
    );
  }

  Widget _buildThanksContent(
      BuildContext context, double buttonWidth, bool shouldShowSaveButton) {
    return Padding(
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
                  _handleBackButtonPress();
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
              style: Theme.of(context).textTheme.displayLarge
                  ?.copyWith(fontSize: 16, fontWeight: FontWeight.normal),
            ),
          ),
          15.heightBox,
          _buildConnectButton(context, buttonWidth),
          20.heightBox,
          if (photoData?.isSaveEnabled ?? false)Padding(
            padding: const EdgeInsets.all(4),
            child: Text(
              textAlign: TextAlign.center,
              downLoadMessage,
              style: Theme.of(context).textTheme.displayLarge
                  ?.copyWith(fontSize: 16, fontWeight: FontWeight.normal),
            ),
          ),
          8.heightBox,
          _buildDownloadPreview(context),
          16.heightBox,
          if (shouldShowSaveButton) _buildSaveButton(context, buttonWidth),
        ],
      ),
    );
  }

  Widget _buildConnectButton(BuildContext context, double buttonWidth) {
    return TextButton(
      onPressed: (siteDetailData?.isFollowed ?? false)
          ? null
          : () => _addRemoveFavouriteClick(widget.id),
      style: TextButton.styleFrom(
        fixedSize: Size(buttonWidth, 80),
        backgroundColor: (siteDetailData?.isFollowed ?? false)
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
          if (siteDetailData?.isFollowed ?? false)
            const Icon(Icons.check, color: Colors.white, size: 24),
          const SizedBox(width: 8),
          // Flexible(
          //   child: Text(
          //     (siteDetailData?.isFollowed ?? false)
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
              (siteDetailData?.isFollowed ?? false)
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

   Widget _buildDownloadPreview(BuildContext context) {
     print("Image for thanks page: ${photoData?.imageLink}");

     OrganizationTmoSitePhoto? displayPhoto;

     // First try to find a photo with isSaveEnabled = true
     final savablePhoto = organizationTmoSitePhotoList.firstWhere(
           (photo) => photo.isSaveEnabled ?? false,
       orElse: () => organizationTmoSitePhotoList.isNotEmpty
           ? organizationTmoSitePhotoList.first
           : OrganizationTmoSitePhoto(),
     );

     displayPhoto = savablePhoto;

     // Determine which URL to use
     String? imageUrl;
     if (displayPhoto != null) {
       // For photos with isSaveEnabled = true, always use imageLink
       if (displayPhoto.isSaveEnabled ?? false) {
         imageUrl = displayPhoto.imageLink;
       } else {
         // For other photos, use thumbnail if available, otherwise imageLink
         imageUrl = displayPhoto.thumbnail?.isNotEmpty == true
             ? displayPhoto.thumbnail
             : displayPhoto.imageLink;
       }
     }

     print("Image for thanks page: $imageUrl");
     return Card(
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
             child: imageUrl != null
                 ? GestureDetector(
                     onTap: () {
                       Navigator.push(
                         context,
                         MaterialPageRoute(
                           builder: (context) => FullScreenWidget(
                             imageUrl: imageUrl ?? "",
                           ),
                         ),
                       );
                     },
                     child: isGlbFile(photoData?.imageLink ?? "")
                         ? AspectRatio(
                             aspectRatio: 1,
                             child: Hero(
                               tag: imageUrl ?? "",
                               child: ModelViewerWidget(modelUrl: imageUrl ?? ""),
                             ),
                           )
                         : MouseRegion(
                             cursor: SystemMouseCursors.click,
                             child: Hero(
                               tag: imageUrl ?? "",
                               child: Image.network(
                                 imageUrl ?? "",
                                 fit: BoxFit.fitHeight,
                                 loadingBuilder: (BuildContext context,
                                     Widget child,
                                     ImageChunkEvent? loadingProgress) {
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
                           ),
                   )
                 : Skeletonizer(
                     enabled: true,
                     child: Container(
                       width: double.maxFinite,
                       height: 250,
                       color: Colors.white,
                     ),
                   )),
       ),
     );
   }

  Widget _buildSaveButton(BuildContext context, double buttonWidth) {
    return TextButton(
      onPressed:
          isPhotoSaved ? null : () => _addToSavePhotoClick(downLoadImageId),
      style: TextButton.styleFrom(
        fixedSize: Size(buttonWidth, 60),
        backgroundColor:
            isPhotoSaved ? Colors.grey[400] : HexColor.fromHex("#235DE3"),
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
          Text(
            isPhotoSaved ? "btn_you_saved".tr() : "btn_you_save".tr(),
            style: Theme.of(context)
                .textTheme
                .bodySmall!
                .copyWith(color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _buildAudioPlayerControls(BuildContext context) {
    return Column(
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
              Text(
                _formatDuration(_position),
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: HexColor.fromHex("#235de3"),
                    ),
              ),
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
                      color: HexColor.fromHex("#235de3"),
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNavigationButtons(
      BuildContext context, double buttonWidth, bool shouldShowSaveButton) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextButton(
            onPressed: () => _handleBackButtonPress(),
            child: Text(
              'btn_text_back'.tr(),
              style: TextStyle(color: Colors.blue),
            ),
          ),
          TextButton(
            onPressed: () => _handleNextButtonPress(shouldShowSaveButton),
            child: Text(
              showThanksPage
                  ? 'btn_txt_done'.tr()
                  : 'site_crt_btn_text_next'.tr(),
              style: TextStyle(color: Colors.blue),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _handleBackButtonPress() async {
    if (showThanksPage) {
      setState(() {
        showThanksPage = false;
      });
    } else if (selectedIndex > 0) {
      selectedIndex = selectedIndex - 1;
      _isPlaying = false;
      await _audioPlayer.stop();
      await _audioPlayer.release();
      _onNextClick(organizationTmoSitePhotoList[selectedIndex]);
    } else {
      _isPlaying = false;
      await _audioPlayer.stop();
      await _audioPlayer.release();
      context.pop();
    }
  }

  Future<void> _handleNextButtonPress(bool shouldShowSaveButton) async {
    if (isLoginUser) {
      if (showThanksPage) {
        // if ((siteDetailData?.isFollowed ?? false) && isVisited && !isSiteRated) {
        if (isVisited && !isSiteRated) {
          await _showRatingDialog();
        } else {
          context.read<BottomNavigationBloc>().add(ShowAdAfterDoneEvent());
          _navigateAfterDone();
        }
      } else if (selectedIndex < organizationTmoSitePhotoList.length - 1) {
        if (siteDetailData?.albumLocation == 1 ||
            siteDetailData?.albumLocation == 2) {
          selectedIndex = 1 + selectedIndex;
          _isPlaying = false;
          await _audioPlayer.stop();
          await _audioPlayer.release();
          _onNextClick(organizationTmoSitePhotoList[selectedIndex]);
          _onVisitSite();
        } else {
          context.pushReplacementNamed(
            DirectionsOutdoorScreen.name,
            extra: siteDetailData,
            pathParameters: {
              'lat': "30.5656663",
              "lng": "76.6764663",
              'index': organizationTmoSitePhotoList.length == 1 ? "0" : "1"
            },
          );
        }
      } else if (organizationTmoSitePhotoList.length - 1 == selectedIndex) {
        _isPlaying = false;
        await _audioPlayer.stop();
        await _audioPlayer.release();
        showThanksPopEventCall();
        _onVisitSite();
        showThanksPage = true;
      }
    } else {
      _showLoginDialog();
    }
  }

  void _showLoginDialog() {
    showCupertinoDialog(
      context: context,
      builder: (context1) => CupertinoAlertDialog(
        title: const Text(''),
        content: Text('alt_dlg_sign_in_experience_tmo_site'.tr()),
        actions: <Widget>[
          CupertinoDialogAction(
            isDestructiveAction: true,
            child: Text('dialog_btn_cancel'.tr()),
            onPressed: () => context1.pop(),
          ),
          CupertinoDialogAction(
            onPressed: () {
              context1.pop();
              BlocProvider.of<BottomNavigationBloc>(context)
                  .add(OnTabClickEvent(1));
            },
            child: Text(
              'alt_dlg_sign_in'.tr(),
              style: TextStyle(
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.white
                    : CupertinoColors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _addRemoveFavouriteClick(int id) {
    String orgId = siteDetailData?.organizationDetailId?.toString() ?? '';
    if (orgId.isEmpty) {
      showSnackBar(context, "Organization ID not available");
      return;
    }

    context.read<SitePreviewBloc>().add(
          FollowOrganizationEvent(
            orgId: orgId,
            follow: !(siteDetailData?.isFollowed ?? false),
          ),
        );
  }

  void _onNextClick(OrganizationTmoSitePhoto data) {
    if (!isVisited) {
      context.read<SitePreviewBloc>().add(AddSiteVisitEvent(widget.id));
    }
    context.read<SitePreviewBloc>().add(SelectedPhotoEvent(data));
  }

  void _onVisitSite() {
    if (!isVisited) {
      isVisited = true;
      context.read<SitePreviewBloc>().add(AddSiteVisitEvent(widget.id));
    }
  }

  void showThanksPopEventCall() {
    context.read<SitePreviewBloc>().add(ShowThanksPopEvent());
  }

  void _addToSavePhotoClick(int id) {
    setState(() {
      isPhotoSaved = true;
    });
    context.read<SitePreviewBloc>().add(AddToSavePhoto(id));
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
