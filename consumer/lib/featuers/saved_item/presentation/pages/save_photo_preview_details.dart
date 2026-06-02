import 'package:audioplayers/audioplayers.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo/core/constant/colors.dart';
import 'package:tmo/core/extension/number_extension.dart';
import 'package:tmo/featuers/saved_item/data/models/SavePhotoItems.dart';
import 'package:tmo/widgets/model_viewer_widget.dart';
import '../../../../core/constant/images.dart';
import '../../../../core/extension/color_code_extension.dart';
import '../../../sitePreview/data/models/OrganizationTmoSitePhoto.dart';
import '../bloc/savePhotoDetail/photo_detail_bloc.dart';


class SavePhotoPreviewDetails extends StatefulWidget {

  static const String name = "OutdoorSitePreview";

  const SavePhotoPreviewDetails(
      {super.key});

  @override
  State<SavePhotoPreviewDetails> createState() => _SavePhotoPreviewDetailsState();
}

class _SavePhotoPreviewDetailsState extends State<SavePhotoPreviewDetails> {
  String photoAlbumName = "";
  String imageLink = "";
  String description = "";
  String audioLink = "";
  late AudioPlayer _audioPlayer;
  bool isAudio = false;
  bool _isPlaying = false;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;
  SavePhotoItems? photoData = null;
  @override
  void initState() {
    super.initState();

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
    return BlocConsumer<PhotoDetailBloc, PhotoDetailState>(
      builder: (context, state) {
        return mainUI(context);
      },
      listener: (context, state) {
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
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(4),
                    child: Text(
                      '${photoAlbumName}',
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                  Text(
                    "label_site_created_by".tr(),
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
                        child: photoData?.imageUrl != null
                            ? (photoData?.imageUrl ?? "").endsWith('.glb')
                                ? AspectRatio(
                                    aspectRatio: 1,
                                    child: ModelViewerWidget(
                                        modelUrl: photoData?.imageUrl ?? ""),
                                  )
                                : Image.network(
                                    photoData?.imageUrl ?? "",
                                    fit: BoxFit.fitHeight,
                                    loadingBuilder: (BuildContext context,
                                        Widget child,
                                        ImageChunkEvent? loadingProgress) {
                                      if (loadingProgress == null) return child;
                                      return Center(
                                        child: CircularProgressIndicator(
                                          color: kCommonButtonBackgroundColor,
                                          value: loadingProgress
                                                      .expectedTotalBytes !=
                                                  null
                                              ? loadingProgress
                                                      .cumulativeBytesLoaded /
                                                  loadingProgress
                                                      .expectedTotalBytes!
                                              : null,
                                        ),
                                      );
                                    },
                                  )
                            : Center(
                                child: CircularProgressIndicator(
                                    color: kCommonButtonBackgroundColor),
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

            const Spacer(),

            if (isAudio)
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
                            width: 40,
                            height: 40,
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
                    },
                    child: Text(
                      '',
                      style: TextStyle(color: Colors.blue),
                    ),
                  ),

                    TextButton(
                      onPressed: () async {
                       context.pop();
                      },
                      child:  Text(
                        'btn_txt_done'.tr(),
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


  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    return "$twoDigitMinutes:$twoDigitSeconds";
  }
}
