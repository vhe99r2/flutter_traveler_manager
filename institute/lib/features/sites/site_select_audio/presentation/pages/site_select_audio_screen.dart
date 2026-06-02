import 'dart:io';
import 'package:audioplayers/audioplayers.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_svg/svg.dart';
import 'package:path/path.dart' as path;
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/constant/colors.dart';
import 'package:tmo_institution/core/constant/images.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/CreateSiteParams.dart';
import 'package:tmo_institution/features/sites/site_select_audio/data/models/Site_get_voice_response.dart';
import 'package:tmo_institution/features/sites/site_select_audio/domain/usecases/generate_text_to_speech_usecases.dart';
import 'package:tmo_institution/features/sites/site_select_audio/domain/usecases/get_voice_site_usecases.dart';
import 'package:tmo_institution/features/sites/site_select_audio/domain/usecases/usecases.dart';
import 'package:tmo_institution/features/sites/site_select_audio/presentation/bloc/site_select_audio_bloc.dart';
import 'package:tmo_institution/features/sites/site_select_audio/presentation/bloc/site_select_audio_event.dart';
import 'package:tmo_institution/features/sites/site_select_audio/presentation/bloc/site_select_audio_state.dart';
import 'package:tmo_institution/features/sites/site_select_audio/presentation/pages/custom_audio_player.dart';
import 'package:tmo_institution/features/sites/site_select_audio/presentation/pages/audio_recorder.dart';
import 'package:tmo_institution/widgets/data_unavialble_widget.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../../data/models/fetch_org_audio_response.dart';
import '../../data/models/site_select_audio/delete_audio.dart';
import '../../domain/usecases/update_audio_name_param_usecase.dart';

class SiteSelectAudioViewScreen extends StatefulWidget {
  static const String name = "SiteSelectAudioView";

  const SiteSelectAudioViewScreen({super.key});

  @override
  _SiteSelectAudioViewScreenState createState() =>
      _SiteSelectAudioViewScreenState();
}

class _SiteSelectAudioViewScreenState extends State<SiteSelectAudioViewScreen> {
  final _formKey = GlobalKey<FormState>();
  bool isEditMode = false;
  int _selectedSegment = 0;
  late AudioPlayer _gridAudioPlayer;
  bool _isGridAudioPlaying = false;
  List<String> selectedFiles = [];
  int _currentPlayingIndex = -1;
  // Files
  List<OrgAudioData> orgAudioFiles = [];
  int fileRecorderSelectedIndex = -1;

  // Record
  bool showPlayer = false;
  String? audioPath;
  bool isSelectedRecordedAudio = false;

  // Text to speech
  TextEditingController textToSpeechController = TextEditingController();
  List<Languages> _languageList = [];
  String _selectedLanguage = "";
  List<Voices> _voiceList = [];
  String _selectedVoice = "";

  String uploadAudioPath = "";

  // Text to speech audio player
  bool showTextToSpeechPlayer = false;
  late AudioPlayer _audioPlayer;
  bool _isPlaying = false;
  String textToPlayAudioUrl = "";
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;

  @override
  void initState() {
    super.initState();
    context.read<SiteSelectAudioBloc>().siteName =
        context.read<SiteSelectAudioBloc>().paramsObj?.photoAlbumName ?? "";
    context.read<SiteSelectAudioBloc>().add(FetchOrgAudioEvent(NoParams()));
    context.read<SiteSelectAudioBloc>().add(GetVoiceEvent(GetVoiceNoParams()));
    _audioPlayer = AudioPlayer();
    _gridAudioPlayer = AudioPlayer();
    _audioPlayer.setReleaseMode(ReleaseMode.stop);
    _gridAudioPlayer.setReleaseMode(ReleaseMode.stop);
    _setupGridAudioPlayer();
    setEditData();
  }

  @override
  void dispose() {
    _audioPlayer.stop();
    _audioPlayer.release();
    _gridAudioPlayer.stop();
    _gridAudioPlayer.release();
    EasyLoading.dismiss();
    super.dispose();
  }

  void _setupGridAudioPlayer() {
    _gridAudioPlayer.onPlayerComplete.listen((_) {
      setState(() {
        _isGridAudioPlaying = false;
        _currentPlayingIndex = -1;
      });
    });
  }

  void _selectAudio(String audioUrl, int index) {
    setState(() {
      isSelectedRecordedAudio = false;
      uploadAudioPath = audioUrl;
      audioPath = audioUrl;

      // Check if this audio is in orgAudioFiles
      final orgIndex = orgAudioFiles.indexWhere((audio) => audio.url == audioUrl);
      if (orgIndex >= 0) {
        fileRecorderSelectedIndex = orgIndex;
      } else {
        fileRecorderSelectedIndex = orgAudioFiles.length +
            selectedFiles.indexWhere((url) => url == audioUrl);
      }
      // fileRecorderSelectedIndex = index;
    });
  }

  void _showAudioOptionsDialog(OrgAudioData audioData, int index) {
    String? selectedOption;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        final theme = Theme.of(context);
        final isDark = theme.brightness == Brightness.dark;
        final colorScheme = theme.colorScheme;

        final defaultOptionColor = isDark ? Colors.white : Colors.black;

        return AlertDialog(
          backgroundColor: theme.cardColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          insetPadding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
          titlePadding: const EdgeInsets.only(top: 16, left: 16, right: 16),
          contentPadding: const EdgeInsets.symmetric(vertical: 8),
          actionsPadding: const EdgeInsets.only(right: 8, bottom: 8),
          title: Text(
            'audio_options'.tr(),
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : Colors.black,
            ),
          ),
          content: StatefulBuilder(
            builder: (context, setState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildRadioRow(
                    label: 'edit_name'.tr(),
                    value: 'edit',
                    groupValue: selectedOption,
                    textColor: defaultOptionColor,
                    onChanged: (val) {
                      setState(() => selectedOption = val);
                      Navigator.pop(context);
                      _showEditNameDialog(audioData);
                    },
                  ),
                  _buildRadioRow(
                    label: 'select_audio'.tr(),
                    value: 'select',
                    groupValue: selectedOption,
                    textColor: defaultOptionColor,
                    onChanged: (val) {
                      setState(() => selectedOption = val);
                      Navigator.pop(context);
                      _selectAudio(audioData.url ?? "", index);
                    },
                  ),
                  _buildRadioRow(
                    label: 'delete'.tr(),
                    value: 'delete',
                    groupValue: selectedOption,
                    textColor: colorScheme.error,
                    onChanged: (val) {
                      setState(() => selectedOption = val);
                      Navigator.pop(context);
                      _showDeleteConfirmationDialog(audioData);
                    },
                  ),
                ],
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'cancel'.tr(),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: defaultOptionColor.withOpacity(0.8),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildRadioRow({
    required String label,
    required String value,
    required String? groupValue,
    required ValueChanged<String?> onChanged,
    Color? textColor,
  }) {
    final theme = Theme.of(context);

    return RadioListTile<String>(
      title: Text(
        label,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: textColor ?? theme.colorScheme.onSurface,
        ),
      ),
      value: value,
      groupValue: groupValue,
      onChanged: onChanged,
      activeColor: theme.colorScheme.primary,
      dense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12),
    );
  }





  void _showDeleteConfirmationDialog(OrgAudioData audioData) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: isDark ? theme.cardColor : Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          title: Text(
            'confirm_delete'.tr(),
            style: TextStyle(
              color: isDark ? Colors.white : Colors.black87,
              fontWeight: FontWeight.w600,
            ),
          ),
          content: Text(
            'delete_audio_confirmation'.tr(),
            style: TextStyle(
              color: isDark ? Colors.white70 : Colors.black54,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'cancel'.tr(),
                style: TextStyle(
                  color: isDark ? Colors.white70 : Colors.black54,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                if (audioData.id != null) {
                  deleteAudio(audioData.id!);
                }
              },
              child: Text(
                'delete'.tr(),
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showEditNameDialog(OrgAudioData audioData) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final nameController =
    TextEditingController(text: audioData.getDisplayName());

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: isDark ? theme.cardColor : Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          titlePadding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          contentPadding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          actionsPadding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
          title: Text(
            'edit_audio_name'.tr(),
            style: TextStyle(
              color: isDark ? Colors.white : Colors.black87,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          content: TextField(
            controller: nameController,
            maxLength: 50,
            decoration: InputDecoration(
              labelText: 'audio_name'.tr(),
              labelStyle: TextStyle(
                color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
                fontSize: 14,
              ),
              filled: true,
              fillColor: isDark ? Colors.grey.shade800 : Colors.grey.shade100,
              contentPadding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide(
                  color: theme.colorScheme.primary,
                  width: 1.5,
                ),
              ),
            ),
            style: TextStyle(
              color: isDark ? Colors.white : Colors.black87,
              fontSize: 14,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'cancel'.tr(),
                style: TextStyle(
                  color: isDark ? Colors.white70 : Colors.black54,
                  fontSize: 14,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                final trimmed = nameController.text.trim();
                if (trimmed.isNotEmpty && audioData.id != null) {
                  Navigator.pop(context);
                  editname(audioData.id!, trimmed);
                }
              },
              child: Text(
                'save'.tr(),
                style: TextStyle(
                  color: theme.colorScheme.primary,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  deleteAudio(int id) {
    context.read<SiteSelectAudioBloc>().add(
      DeleteAudioEvent(DeleteAudioParams(audioId: id)),
    );
  }

  editname(int id, String name) {
    context.read<SiteSelectAudioBloc>().add(
      UpdateAudioNameEvent(
        UpdateAudioNameParams(
          audioId: id,
          audioFileName: name,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;

    return BlocConsumer<SiteSelectAudioBloc, SiteSelectAudioState>(
      builder: (context, state) {
        if (state is SiteSelectAudioPopupLoading) {
          EasyLoading.show(status: 'Loading...'.tr());
        }
        return Scaffold(
          body: SafeArea(
            child: Form(
              key: _formKey,
              child: Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).appBarTheme.backgroundColor,
                    borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(12)),
                  ),
                  child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        customHeader(),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 5, 20, 0),
                          child: SizedBox(
                            width: double.infinity,
                            child: CupertinoSlidingSegmentedControl(
                                thumbColor: isLightMode
                                    ? Colors.white
                                    : Colors.grey.shade700,
                                children: {
                                  0: Text('files'.tr(),
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall
                                          ?.copyWith(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500)),
                                  1: Text('record'.tr(),
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall
                                          ?.copyWith(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500)),
                                  2: Text('text_to_speech'.tr(),
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall
                                          ?.copyWith(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500)),
                                },
                                groupValue: _selectedSegment,
                                onValueChanged: (newValue) {
                                  setState(() {
                                    _selectedSegment = newValue!;
                                  });
                                }),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Expanded(
                            child: _selectedSegment == 0
                                ? Column(
                              children: [
                                gridView(context),
                                commonButton("select_audio_file".tr(),
                                        () {
                                      _pickFile();
                                    }),
                              ],
                            )
                                : _selectedSegment == 1
                                ? Center(
                              child: showPlayer
                                  ? Padding(
                                padding:
                                const EdgeInsets.symmetric(
                                    horizontal: 25),
                                child: Column(
                                  mainAxisAlignment:
                                  MainAxisAlignment.center,
                                  children: [
                                    CustomAudioPlayer(
                                      source: audioPath!,
                                      onDelete: () {
                                        setState(() =>
                                        showPlayer = false);
                                      },
                                    ),
                                    const SizedBox(
                                      height: 50,
                                    ),
                                    TextButton(
                                        onPressed: () {
                                          isSelectedRecordedAudio =
                                          !isSelectedRecordedAudio;
                                          fileRecorderSelectedIndex =
                                          -1;
                                          setState(() {});
                                        },
                                        child: Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment
                                              .center,
                                          children: [
                                            isSelectedRecordedAudio
                                                ? const Icon(
                                                Icons
                                                    .radio_button_checked,
                                                color: Colors
                                                    .blue)
                                                : const Icon(
                                                Icons
                                                    .radio_button_unchecked,
                                                color: Colors
                                                    .blue),
                                            const SizedBox(
                                                width: 5),
                                            Text(
                                              "select".tr(),
                                              style: const TextStyle(
                                                  color: Colors
                                                      .blue),
                                            )
                                          ],
                                        )),
                                  ],
                                ),
                              )
                                  : Recorder(
                                onStop: (path) {
                                  setState(() {
                                    audioPath = path;
                                    showPlayer = true;
                                  });
                                },
                              ),
                            )
                                : textToSpeech()),
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextButton(
                                onPressed: () {
                                  context.pop();
                                },
                                child: Text(
                                  "cancel".tr(),
                                  style: const TextStyle(color: Colors.blue),
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  if (isSelectedRecordedAudio) {
                                  //   context.read<SiteSelectAudioBloc>().add(
                                  //       UploadSiteSelectAudioEvent(
                                  //           UploadAudioParams(
                                  //               uploadAudio:
                                  //               File(audioPath ?? ""))));
                                  // } else if (fileRecorderSelectedIndex >= 0) {
                                  //   context
                                  //       .read<SiteSelectAudioBloc>()
                                  //       .paramsObj!
                                  //       .organizationCollectionImages?[context
                                  //       .read<SiteSelectAudioBloc>()
                                  //       .editImageIndex]
                                  //       .audioFileLink = uploadAudioPath;
                                  //   context.pop(context
                                  //       .read<SiteSelectAudioBloc>()
                                  //       .paramsObj);
                                    context.read<SiteSelectAudioBloc>().add(
                                        UploadSiteSelectAudioEvent(
                                            UploadAudioParams(
                                                uploadAudio:
                                                File(audioPath ?? ""))));
                                  } else if (fileRecorderSelectedIndex >= 0) {
                                    if (isOnlineUrl(uploadAudioPath)) {
                                      // context.pop();
                                      context.read<SiteSelectAudioBloc>()
                                          .paramsObj!
                                          .organizationCollectionImages?[
                                      context.read<SiteSelectAudioBloc>().editImageIndex]
                                          .audioFileLink = uploadAudioPath;
                                      context.pop(context.read<SiteSelectAudioBloc>().paramsObj);
                                    } else {
                                      if(checkFileExists(uploadAudioPath)){
                                        context.read<SiteSelectAudioBloc>().add(
                                            UploadSiteSelectAudioEvent(
                                                UploadAudioParams(
                                                    uploadAudio:
                                                    File(uploadAudioPath))));
                                      }else{
                                        context.read<SiteSelectAudioBloc>()
                                            .paramsObj!
                                            .organizationCollectionImages?[
                                        context.read<SiteSelectAudioBloc>().editImageIndex]
                                            .audioFileLink = uploadAudioPath;
                                        context.pop(context.read<SiteSelectAudioBloc>().paramsObj);
                                      }

                                    }
                                  } else {
                                    context.pop();
                                  }
                                },
                                child: Text(
                                  "btn_txt_done".tr(),
                                  style: const TextStyle(color: Colors.blue),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ])),
            ),
          ),
        );
      },
      listener: (context, state) {
        if (state is SiteSelectAudioUpdateDataSuccess) {
          EasyLoading.dismiss();
          context.pop("Created");
        } else if (state is SiteSelectAudioPopupFailure) {
          EasyLoading.dismiss();
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBar(context, "error_message_no_internet_available".tr());
          }
        } else if (state is FetchOrgAudioSuccess) {
          EasyLoading.dismiss();
          setState(() {
            orgAudioFiles = state.audioFiles;
          });
        } else if (state is SiteSelectAudioPopupSuccess) {
          EasyLoading.dismiss();
          context.pop("Created");
        } else if (state is UploadSelectAudioPopupSuccess) {
          EasyLoading.dismiss();
          context
              .read<SiteSelectAudioBloc>()
              .paramsObj!
              .organizationCollectionImages?[
          context.read<SiteSelectAudioBloc>().editImageIndex]
              .audioFileLink = state.data;
          context.pop(context.read<SiteSelectAudioBloc>().paramsObj);
          showSnackBar(context, 'uploaded_audio_successfully'.tr());
        } else if (state is GetVoiceSiteDataSuccess) {
          EasyLoading.dismiss();
          _voiceList = state.siteGetVoiceDataItems.voices ?? [];
          _selectedVoice = _voiceList.first.name ?? "";
          _languageList = state.siteGetVoiceDataItems.languages ?? [];
          _selectedLanguage = _languageList.first.name ?? "";
        } else if (state
        is GenerateTextToSpeechSiteSelectAudioUpdateDataSuccess) {
          EasyLoading.dismiss();
          _setupAudioPlayer(state.data!);
          textToPlayAudioUrl = state.data ?? "";
          showTextToSpeechPlayer = true;
          setState(() {});
          showSnackBar(context, 'audio_generated_successfully'.tr());
        } else if (state is DeleteAudioSuccess) {
          EasyLoading.dismiss();
          setState(() {
            orgAudioFiles
                .removeWhere((audio) => audio.id == state.deletedAudioId);
            if (fileRecorderSelectedIndex >= 0 &&
                orgAudioFiles.length > fileRecorderSelectedIndex &&
                orgAudioFiles[fileRecorderSelectedIndex].id == state.deletedAudioId) {
                // fileRecorderSelectedIndex < orgAudioFiles.length &&
                // orgAudioFiles[fileRecorderSelectedIndex].id ==
                //     state.deletedAudioId) {
              fileRecorderSelectedIndex = -1;
              uploadAudioPath = "";
            }
          });
          showSnackBar(context, state.message);
        } else if (state is UpdateAudioNameSuccess) {
          EasyLoading.dismiss();
          setState(() {
            final audioIndex =
            orgAudioFiles.indexWhere((audio) => audio.id == state.audioId);
            if (audioIndex != -1) {
              orgAudioFiles[audioIndex].audioFileName = state.updatedName;
            }
          });
          showSnackBar(context, "Updated successfully!");
        }
      },
    );
  }
  bool checkFileExists(String filePath) {
    File file = File(filePath);
    return file.existsSync();
  }
  bool isOnlineUrl(String url) {
    return url.startsWith('http://') || url.startsWith('https://');
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    return "$twoDigitMinutes:$twoDigitSeconds";
  }

  setEditData() {
    SiteSelectAudioBloc editBloc = context.read<SiteSelectAudioBloc>();
    isEditMode = editBloc.paramsObj?.id != null;

    CreateSiteOrganizationCollectionImages? selectedImage = editBloc
        .paramsObj!.organizationCollectionImages?[editBloc.editImageIndex];

    // if (isEditMode && (selectedImage?.audioFileLink ?? "") != "") {
    //   uploadAudioPath = selectedImage?.audioFileLink ?? "";
    //   fileRecorderSelectedIndex = orgAudioFiles
    //       .indexWhere((audio) => audio.url == selectedImage?.audioFileLink);
    if (isEditMode) {
      if ((selectedImage?.audioFileLink ?? "") != "") {
        // Only add to selectedFiles if it's not already in orgAudioFiles
        bool isInOrgAudio = orgAudioFiles.any((audio) =>
        audio.url == selectedImage?.audioFileLink);

        if (!isInOrgAudio) {
          selectedFiles.add(selectedImage?.audioFileLink ?? "");
        }

        uploadAudioPath = selectedImage?.audioFileLink ?? "";

        // Find the index of the selected audio in the combined list
        final allFiles = [...orgAudioFiles, ...selectedFiles.map((url) => OrgAudioData(url: url))];
        fileRecorderSelectedIndex = allFiles.indexWhere((audio) =>
        audio.url == selectedImage?.audioFileLink);
      }
    }
  }

  Widget gridView(BuildContext context) {
    // return orgAudioFiles.isEmpty
    final allFiles = [
      ...orgAudioFiles,
      ...selectedFiles
          .where((url) => !orgAudioFiles.any((audio) => audio.url == url))
          .map((url) => OrgAudioData(url: url))
    ];

    return allFiles.isEmpty
        ? const DataUnavialbleWidget()
        : Expanded(
      child: GridView.builder(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
        // itemCount: orgAudioFiles.length,
        itemCount: allFiles.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
        ),
        itemBuilder: (context, index) {
          final audioData = allFiles[index];
          // final audioData = orgAudioFiles[index];
          String fileUrl = audioData.url ?? "";
          String fileName = audioData.getDisplayName();
          bool isOnlineFile = isOnlineUrl(fileUrl);
          bool isOrgAudio = index < orgAudioFiles.length;
          return GestureDetector(
            onTap: () {
              if (isOrgAudio) {
                _showAudioOptionsDialog(audioData, index);
              } else {
                _selectAudio(fileUrl, index);
              }
              // _showAudioOptionsDialog(audioData, index);
            },
            child: Column(
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width / 2 - 100,
                  height: MediaQuery.of(context).size.width / 2 - 100,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Container(
                        decoration: const BoxDecoration(
                            color: Colors.transparent),
                        child: ClipRRect(
                          child: SvgPicture.asset(
                            kAudioUpload,
                            width: (MediaQuery.sizeOf(context).width / 2 - 100),
                            height: (MediaQuery.of(context).size.width / 2 - 100),
                          ),
                        ),
                      ),
                      if (isOnlineFile)
                        Positioned(
                          top: 5,
                          right: 5,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.5),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              "online".tr(),
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ),
                      Positioned(
                        bottom: 5,
                        right: 5,
                        child: SizedBox(
                          width: 30,
                          height: 30,
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.blue,
                                width: 2,
                              ),
                            ),
                            // child: fileRecorderSelectedIndex == index
                            child: fileRecorderSelectedIndex == index ||
                                (uploadAudioPath == fileUrl &&
                                    fileRecorderSelectedIndex == -1)
                                ? Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.transparent,
                                  width: 2,
                                ),
                              ),
                              child: const CircleAvatar(
                                radius: 12,
                                backgroundColor: Colors.blue,
                              ),
                            )
                                : null,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Flexible(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 22.0),
                    child: Text(
                      textAlign: TextAlign.center,
                      fileName,
                      style: Theme.of(context).textTheme.bodySmall,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _playAudioFile(String audioUrl, int index) async {
    try {
      if (_currentPlayingIndex == index && _isGridAudioPlaying) {
        await _gridAudioPlayer.pause();
        setState(() {
          _isGridAudioPlaying = false;
        });
      } else {
        await _gridAudioPlayer.stop();
        if (isOnlineUrl(audioUrl)) {
          await _gridAudioPlayer.setSourceUrl(audioUrl);
        } else {
          await _gridAudioPlayer.setSourceDeviceFile(audioUrl);
        }
        await _gridAudioPlayer.resume();
        setState(() {
          _currentPlayingIndex = index;
          _isGridAudioPlaying = true;
        });
      }
    } catch (e) {
      print("Error playing audio: $e");
      if (mounted) {
        showSnackBar(context, "Error playing audio file");
      }
    }
  }

  Widget textToSpeech() {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 10),
          Text("paste_your_text_below".tr()),
          const SizedBox(height: 5),
          buildDescription("", textToSpeechController, 195),
          buildCustomDropdownButton(
            selectedValue: _selectedLanguage,
            items: _languageList
                .map((language) => language.name ?? "")
                .toList(),
            onChanged: (newValue) {
              setState(() {
                _selectedLanguage = newValue;
              });
            },
            context: context,
            label: 'language'.tr(),
          ),
          buildCustomDropdownButton(
            selectedValue: _selectedVoice,
            items: _voiceList.map((voice) => voice.name ?? "").toList(),
            onChanged: (newValue) {
              setState(() {
                _selectedVoice = newValue;
              });
            },
            context: context,
            label: 'voice'.tr(),
          ),
          showTextToSpeechPlayer
              ? commonButton("regenerate_voice".tr(), () {
            showTextToSpeechPlayer = false;
            _audioPlayer.stop();
            if (_formKey.currentState!.validate()) {
              var langugage = _languageList
                  .firstWhere((langugage) =>
              (langugage.name == _selectedLanguage))
                  .languageId ??
                  "";
              var voiceId = _voiceList
                  .firstWhere(
                      (voice) => (voice.name == _selectedVoice))
                  .voiceId ??
                  "";
              context.read<SiteSelectAudioBloc>().add(
                  GenerateTextToSpeechSiteSelectAudioEvent(
                      GenerateTextToSpeechSiteSelectAudioParams(
                          voiceId: voiceId,
                          text: textToSpeechController.text,
                          language: langugage)));
            }
          }, padding: const EdgeInsets.fromLTRB(40, 20, 40, 20))
              : Container(),
          commonButton(
              showTextToSpeechPlayer
                  ? "use_this_voice".tr()
                  : "create_voice".tr(), () {
            if (showTextToSpeechPlayer) {
              context
                  .read<SiteSelectAudioBloc>()
                  .paramsObj!
                  .organizationCollectionImages?[
              context.read<SiteSelectAudioBloc>().editImageIndex]
                  .audioFileLink = textToPlayAudioUrl;
              context.pop(context.read<SiteSelectAudioBloc>().paramsObj);
              return;
            }
            if (_formKey.currentState!.validate()) {
              var langugage = _languageList
                  .firstWhere(
                      (langugage) => (langugage.name == _selectedLanguage))
                  .languageId ??
                  "";
              var voiceId = _voiceList
                  .firstWhere((voice) => (voice.name == _selectedVoice))
                  .voiceId ??
                  "";
              context.read<SiteSelectAudioBloc>().add(
                  GenerateTextToSpeechSiteSelectAudioEvent(
                      GenerateTextToSpeechSiteSelectAudioParams(
                          voiceId: voiceId,
                          text: textToSpeechController.text,
                          language: langugage)));
            }
          }, padding: const EdgeInsets.fromLTRB(40, 20, 40, 20)),
          if (showTextToSpeechPlayer) showTextToSpeechAudioPlayer()
        ],
      ),
    );
  }

  Widget commonButton(
      String buttonTitle,
      VoidCallback onPressed, {
        EdgeInsets padding = const EdgeInsets.only(left: 20, right: 20, top: 20),
      }) {
    return Padding(
      padding: padding,
      child: SizedBox(
        width: double.infinity,
        child: TextButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(
            backgroundColor: HexColor.fromHex("#235DE3"),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(
              vertical: 12.0,
              horizontal: 16.0,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(buttonTitle),
        ),
      ),
    );
  }

  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: [
        'mp3',
        'wav',
        'aac',
        'flac',
        'ogg',
        'm4a',
        'wma',
        'aiff',
        'alac',
      ],
    );

    if (result != null) {
      String filePath = result.files.single.path!;
      setState(() {
        selectedFiles.add(filePath);
      });
      // context.read<SiteSelectAudioBloc>().add(
      //     UploadSiteSelectAudioEvent(UploadAudioParams(uploadAudio: File(filePath))));
    }
  }

  void _setupAudioPlayer(String audioLink) async {
    try {
      await _audioPlayer.stop();
      _position = Duration.zero;
      _duration = Duration.zero;
      _isPlaying = false;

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

      _audioPlayer.onPlayerComplete.listen((_) async {
        await _audioPlayer.stop();
        await _audioPlayer.seek(Duration.zero);
        setState(() {
          _isPlaying = false;
          _position = Duration.zero;
        });
      });

      await _audioPlayer.setSourceUrl(audioLink);
      await _audioPlayer.resume();
      setState(() {
        _isPlaying = true;
      });
    } catch (e) {
      print("Audio setup failed: $e");
    }
  }

  Widget showTextToSpeechAudioPlayer() {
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
                onPressed: () async {
                  if (_isPlaying) {
                    await _audioPlayer.pause();
                  } else {
                    await _audioPlayer.resume();
                  }
                  if (mounted) {
                    setState(() {
                      _isPlaying = !_isPlaying;
                    });
                  }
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
    );
  }

  Widget customHeader() {
    return SizedBox(
      height: 54,
      child: Row(
        children: [
          SizedBox(
            width: 80,
            child: TextButton(
              onPressed: () {
                context.pop();
                _audioPlayer.stop();
                _audioPlayer.release();
              },
              child: Row(
                children: [
                  const Icon(
                    Icons.arrow_back_ios,
                    color: Colors.blue,
                    size: 18,
                  ),
                  const SizedBox(width: 2),
                  Text(
                    'btn_text_back'.tr(),
                    style: const TextStyle(
                      color: Colors.blue,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Align(
              alignment: Alignment.center,
              child: Text(
                isEditMode
                    ? "${'edit'.tr()} ${context.read<SiteSelectAudioBloc>().siteName}"
                    : context.read<SiteSelectAudioBloc>().siteName,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildDescription(
      String title, TextEditingController controller, double desHeight) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 15, 18, 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: desHeight,
            child: TextFormField(
              maxLines: 10,
              controller: controller,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              style: Theme.of(context)
                  .textTheme
                  .titleSmall
                  ?.copyWith(fontSize: 17),
              onChanged: (value) {},
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.all(14),
                hintText: 'hint_enter_text'.tr(),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'validation_message_this_field_cannot_be_empty'.tr();
                }
                return null;
              },
              onTapOutside: (PointerDownEvent event) {
                FocusManager.instance.primaryFocus?.unfocus();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget buildCustomDropdownButton({
    required String selectedValue,
    required List<String> items,
    required Function(String) onChanged,
    required BuildContext context,
    required String label,
  }) {
    String selectedValue0 = selectedValue;
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 5, 20, 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: Theme.of(context)
                  .textTheme
                  .bodyLarge!
                  .copyWith(fontSize: 17)),
          const SizedBox(height: 5),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: isLightMode
                  ? kLightInputTextBackgroundColor
                  : kDarkInputTextBackgroundColor,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                  color: isLightMode
                      ? kLightInputTextBorderColor
                      : kDarkInputTextBorderColor),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: selectedValue0.isEmpty ? null : selectedValue0,
                icon: const Icon(Icons.arrow_drop_down),
                iconSize: 24,
                isExpanded: true,
                dropdownColor: colorScheme.surface,
                onChanged: (String? newValue) {
                  onChanged(newValue!);
                },
                items: items.map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(
                      value,
                      style: const TextStyle(
                        fontSize: 16,
                      ),
                    ),
                  );
                }).toList(),
                selectedItemBuilder: (BuildContext context) {
                  return items.map((String value) {
                    return Padding(
                      padding: const EdgeInsets.fromLTRB(6, 12, 12, 6),
                      child: Text(
                        selectedValue0.isEmpty
                            ? 'custom_dropdown_txt_select_an_option'.tr()
                            : selectedValue0,
                        style: const TextStyle(
                          fontSize: 16,
                        ),
                      ),
                    );
                  }).toList();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}