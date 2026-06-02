import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:tmo_institution/core/constant/colors.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/features/outdoorSitePreview/presentation/bloc/outdoor_site_preview_bloc.dart';
import 'package:tmo_institution/widgets/collection/model_viewer_widget.dart';
import '../../../../core/constant/images.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/extension/color_code_extension.dart';
import '../../../../core/util/file_glb_utils.dart';
import '../../../../core/util/show_snackbar.dart';

import '../../../../widgets/site_create/model_viewer_video_widget.dart';
import '../../../outdoor_immersive_content/presentation/pages/outdoor_immersive_content_screen.dart';
import '../../../sitePreview/data/models/OrganizationTmoSitePhoto.dart';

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
  String photoAlbumName = "";
  String thankyouMessage = "";
  String downLoadMessage = "";
  OrganizationTmoSitePhoto? photoData;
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
    selectedIndex = widget.index;
    // context.read<SitePreviewBloc>().add(SitePreviewGetDataEvent(widget.id));
    organizationTmoSitePhoto.addAll(context.read<OutdoorSitePreviewBloc>().selectedItem!.organizationTmoSitePhoto!);
    // organizationTmoSitePhoto = context.read<OutdoorSitePreviewBloc>().selectedItem!.organizationTmoSitePhoto!;
    photoData = organizationTmoSitePhoto[selectedIndex];
    print(" init immersive content--- ${photoData?.isImmersiveContent}  index $selectedIndex");
    _onNextClick(photoData!);
    context.read<OutdoorSitePreviewBloc>().add(PreviewCheckUserLoginEvent());
    _audioPlayer = AudioPlayer();
    //  _setupAudioPlayer();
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

  bool _isAudioLink(String url) {
    final audioExtensions = ['.mp3', '.wav', '.aac', '.ogg', '.m4a'];
    return audioExtensions.any((ext) => url.toLowerCase().endsWith(ext));
  }

  @override
  void dispose() {
    _audioPlayer.stop();
    _audioPlayer.release();
    super.dispose();
  }

  void _showContentTypeDialog()  async{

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


  void goNextScreen() async{
    if (showImmersiveContent) {
      _showContentTypeDialog();
      return;
    }
    print("Pghotoalbum name ::: ${photoAlbumName}");
    showImmersiveContent=false;
    var reslut=  await  context.pushNamed(OutdoorImmersiveContentScreen.name, extra: photoData, queryParameters: {'photoAlbumName': photoAlbumName ?? ''});
    if(reslut!= null ) {
      showImmersiveContent=false;
      if (selectedIndex <
          organizationTmoSitePhoto.length - 1) {
        // Navigate to next image by popping and pushing with new index
        _isPlaying = false;
        await _audioPlayer.stop();
        await _audioPlayer.release();
        context.pop(1 + selectedIndex);

      } else if (organizationTmoSitePhoto.length - 1 ==
          selectedIndex) {
        _isPlaying = false;
        await _audioPlayer.stop();
        await _audioPlayer.release();
        print(
            "organizationTmoSitePhoto ---> ${organizationTmoSitePhoto.length}   index ${selectedIndex}");
        var photoShow = organizationTmoSitePhoto.firstWhere(
                (photo) => photo.isSaveEnabled ?? false,
            orElse: () => organizationTmoSitePhoto.first);

        context.read<OutdoorSitePreviewBloc>().add(SelectedPhotoEvent(photoShow));
        setState(() {
          showThanksPage = true;
        });
      }
    }else{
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

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OutdoorSitePreviewBloc, OutdoorSitePreviewState>(
      builder: (context, state) {
        EasyLoading.dismiss();
        if (state is OutdoorSitePreviewInitial) {
        } else if (state is SitePreviewLoading) {
        }  else if (state is UserTokenSuccessState) {
          if (state.token.isNotEmpty) {
            isLoginUser = true;
          } else {
            isLoginUser = false;
          }
        }
        return mainUI(context);
      },
      listener: (context, state) {
        EasyLoading.dismiss();
        if (state is OutdoorSitePreviewInitial) {
        } else if (state is SitePreviewLoading) {
          EasyLoading.show(status: 'Loading...'.tr());
        } else if (state is SitePreviewApiSuccess) {
          EasyLoading.dismiss();
          photoAlbumName = state.response.photoAlbumName ?? "";
          thankyouMessage = state.response.thankyouMessage ?? "";
          downLoadMessage = state.response.downloadableMessage ?? "";
          organizationTmoSitePhoto.clear();
          organizationTmoSitePhoto.addAll(state.response.organizationTmoSitePhoto!);
          photoData = organizationTmoSitePhoto.first;
          print("immersive content--- ${photoData?.isImmersiveContent}");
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
          photoData = state.selectedData;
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
        } else if (state is SitePreviewFail) {
          EasyLoading.dismiss();
          // print(state.failure.props.first.toString());
          try {
            if (state.failure is ExceptionFailure) {
              showSnackBar(context, state.failure.props.first.toString());
              //EasyLoading.showError(state.failure.props.first.toString());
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
                    child: Text(
                      photoAlbumName,
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                  Text(
                    photoData?.imageTitle ?? "",
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                  Card(
                    elevation: 2,
                    margin: const EdgeInsets.all(16),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: SizedBox(
                        height: MediaQuery.of(context).size.height / 3.2,
                        width: double.infinity,
                        child: photoData?.videoLink != null
                            ? ModelViewerVideoWidget(
                                modelUrl: photoData!.videoLink!,
                                onTap: () {
                                  setState(
                                    () {},
                                  );
                                },
                                widgetHeight: MediaQuery.of(context).size.height / 3.2,
                              )
                            : photoData?.imageLink != null
                            ? isGlbFile(photoData?.imageLink ?? "")
                            ? AspectRatio(
                          aspectRatio: 1,
                          child: ModelViewerWidget(
                              modelUrl:
                              photoData?.imageLink ?? ""),
                        )
                            : Image.network(
                          photoData?.imageLink ?? "",
                          fit: BoxFit.fitHeight,
                          loadingBuilder: (BuildContext context,
                              Widget child,
                              ImageChunkEvent? loadingProgress) {
                            if (loadingProgress == null) {
                              return child;
                            }
                            return Skeletonizer(
                              enabled: true,
                              child: Container(
                                width: double.maxFinite,
                                height: 250,
                                color: Colors.white,
                              ),
                            );
                          },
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
                  // Padding(
                  //   padding: const EdgeInsets.all(16.0),
                  //   child: Text(
                  //     photoData?.description ?? "",
                  //     style: Theme.of(context)
                  //         .textTheme
                  //         .bodySmall
                  //         ?.copyWith(fontSize: 16),
                  //   ),
                  // ),

                  Padding(
                    padding: const EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 0.0),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        return ConstrainedBox(
                          constraints: BoxConstraints(
                            maxHeight: MediaQuery.of(context).size.height * 0.14, // Max height
                          ),
                          child: Scrollbar(
                            thumbVisibility: true,
                            radius: const Radius.circular(8),
                            thickness: 4,
                            child: SingleChildScrollView(
                              padding: const EdgeInsets.only(right: 8.0),
                              physics: const BouncingScrollPhysics(),
                              child: Text(
                                photoData?.description ?? "",
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 14),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  )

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
                        textAlign: TextAlign.center,
                        thankyouMessage,
                        style: Theme.of(context)
                            .textTheme
                            .displayLarge
                            ?.copyWith(
                            fontSize: 18, fontWeight: FontWeight.normal),
                      ),
                    ),
                    16.heightBox,
                    TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        backgroundColor: HexColor.fromHex("#235DE3"),
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                              10), // Set corner radius here
                        ),
                      ),
                      child: Text(
                        'btn_preview_outdoor_add_favourites'.tr(),
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall!
                            .copyWith(color: Colors.white),
                      ),
                    ),
                    60.heightBox,
                    Text(
                      downLoadMessage,
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                          fontSize: 18, fontWeight: FontWeight.normal),
                    ),
                    8.heightBox,
                    Card(
                      elevation: 6,
                      margin: const EdgeInsets.all(4),
                      color: Theme.of(context).appBarTheme.backgroundColor,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: Container(
                          padding: const EdgeInsets.all(4.0),
                          color: Theme.of(context).appBarTheme.backgroundColor,
                          height: MediaQuery.of(context).size.height / 3.5,
                          width: MediaQuery.of(context).size.width * 0.70,
                          child: photoData?.imageLink != null
                              ? Image.network(
                            photoData?.imageLink ?? "",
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
                    TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        backgroundColor: HexColor.fromHex("#235DE3"),
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                              10), // Set corner radius here
                        ),
                      ),
                      child: Text(
                        'btn_preview_outdoor_accept_souvenir'.tr(),
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall!
                            .copyWith(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),

            // Card(
            //   elevation: 2,
            //   margin: EdgeInsets.all(16),
            //   child: ClipRRect(
            //     borderRadius: BorderRadius.circular(4),
            //     // Adjust the border radius as needed
            //     child: Image.network(
            //       photoData?.imageLink ?? widget.data.imageLink!,
            //       fit: BoxFit.fitHeight,
            //       height: MediaQuery.of(context).size.height / 3,
            //       loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
            //         if (loadingProgress == null) return child;
            //         return Center(
            //           child: CircularProgressIndicator(
            //             color: kCommonButtonBackgroundColor,
            //             value: loadingProgress.expectedTotalBytes != null
            //                 ? loadingProgress.cumulativeBytesLoaded /
            //                     loadingProgress.expectedTotalBytes!
            //                 : null,
            //           ),
            //         );
            //       },
            //
            //     ),
            //   ),
            // ),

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
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall
                                ?.copyWith(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: HexColor.fromHex("#235de3"))),
                        IconButton(
                          icon: SvgPicture.asset(
                            _isPlaying ? kPauseIcon : kPalayIcon,
                            width: 30,
                            height: 30,
                          ),
                          // icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow,color: HexColor.fromHex("#235de3"),size: 48,),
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
                          style: Theme.of(context)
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
                        print(" selectedIndex $selectedIndex");
                        if (showThanksPage) {
                          context.pop();
                        } else if (selectedIndex <
                            organizationTmoSitePhoto.length - 1) {
                          //selectedIndex = 1+ selectedIndex;
                          _isPlaying = false;
                          await _audioPlayer.stop();
                          await _audioPlayer.release();
                          context.pop(1 + selectedIndex);

                          // _onNextClick(organizationTmoSitePhoto[selectedIndex]);
                        } else if (organizationTmoSitePhoto.length - 1 ==
                            selectedIndex) {
                          _isPlaying = false;
                          await _audioPlayer.stop();
                          await _audioPlayer.release();
                          print(
                              "organizationTmoSitePhoto ---> ${organizationTmoSitePhoto.length}   index $selectedIndex");
                          var photoShow = organizationTmoSitePhoto.firstWhere(
                                  (photo) => photo.isSaveEnabled ?? false,
                              orElse: () => organizationTmoSitePhoto.first);

                          context
                              .read<OutdoorSitePreviewBloc>()
                              .add(SelectedPhotoEvent(photoShow));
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

  void _onNextClick(OrganizationTmoSitePhoto data) {
    context.read<OutdoorSitePreviewBloc>().add(SelectedPhotoEvent(data));
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    return "$twoDigitMinutes:$twoDigitSeconds";
  }
}
