import 'dart:core';
import 'dart:math';
import 'package:chewie/chewie.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:tmo/core/extension/color_code_extension.dart';
import 'package:tmo/core/extension/number_extension.dart';
import 'package:tmo/featuers/favorites/presentation/bloc/favourites_bloc.dart';
import 'package:tmo/featuers/save_photo_immersive_content/presentation/pages/save_photo_immersive_content_screen.dart';
import 'package:tmo/featuers/saved_item/data/models/SavePhotoItems.dart';
import 'package:tmo/featuers/saved_item/presentation/bloc/save_photo_bloc.dart';
import 'package:tmo/featuers/saved_item/presentation/pages/save_photo_preview_details.dart';
import 'package:tmo/featuers/saved_item/presentation/widgets/overlapped_carousel/overlapped_carousel.dart';
import 'package:tmo/featuers/sitePreview/presentation/pages/site_preview_details.dart';
import 'package:video_player/video_player.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../../../../core/constant/images.dart';
import '../../../../core/util/Debouncer.dart';
import '../../../../widgets/data_unavialble_widget.dart';
import '../../../../widgets/model_viewer_widget.dart';
import 'package:cached_network_image/cached_network_image.dart';

class SavePhotoScreen extends StatefulWidget {
  const SavePhotoScreen({super.key});

  static const String name = "SavePhoto";

  @override
  State<SavePhotoScreen> createState() => SavePhotoScreenState();
}

class SavePhotoScreenState extends State<SavePhotoScreen> {
  bool isLoadingMore = true;
  bool _isLoadingInitial = true;
  List<SavePhotoItems> favoriteItemList = <SavePhotoItems>[];
  List<Widget> imageWidgets = [];
  int currentIndex = 0;
  bool _isFullScreenVisible = false;
  SavePhotoItems? _selectedItem;
  late final PageController? controller;
  final _debouncer = Debouncer(milliseconds: 500);
  VideoPlayerController? _videoPlayerController;
  ChewieController? _chewieController;

  @override
  void dispose() {
    _debouncer.cancel();
    _videoPlayerController?.dispose();
    _chewieController?.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  void _loadInitialData() {
    _isLoadingInitial = true;
    context.read<SavePhotoBloc>().currentPage = 1;
    context.read<SavePhotoBloc>().add(LoadSavePhotoEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SavePhotoBloc, SavePhotoState>(
      builder: (context, state) {
        // Only handle data updates here, not loading states
        if (state is SavePhotoLoaded) {
          _isLoadingInitial = false;
          isLoadingMore = false;
          if (context.read<SavePhotoBloc>().currentPage == 1) {
            favoriteItemList.clear();
            imageWidgets.clear();
          }
          for (var item in state.responseData) {
            if (!favoriteItemList
                .any((existing) => existing.photoId == item.photoId)) {
              favoriteItemList.add(item);
            }
          }
          favoriteItemList.sort((a, b) {
            final aDate = DateTime.tryParse(a.userSavedCreatedAt ?? '');
            final bDate = DateTime.tryParse(b.userSavedCreatedAt ?? '');
            if (aDate == null && bDate == null) return 0;
            if (aDate == null) return 1; // nulls last
            if (bDate == null) return -1;
            return bDate.compareTo(aDate); // latest first
          });
          currentIndex = min(currentIndex, favoriteItemList.length - 1);
          preloadAroundIndex(currentIndex);
        }

        // ✅ Use EasyLoading for loading state
        if (state is SavePhotoLoading && _isLoadingInitial) {
          return _buildSkeletonView(context);
        } else {
          EasyLoading.dismiss();
        }

        if (state is SavePhotoError && favoriteItemList.isEmpty) {
          return Scaffold(
            body: Center(child: Text('Error: ${state.message}')),
          );
        }

        return Stack(
          children: [
            mainUi(context, state),
            if (_isFullScreenVisible && _selectedItem != null)
              _buildFullScreenPopup(context),
          ],
        );
      },
      listener: (context, state) {
        if (state is SavePhotoError) {
          showSnackBar(context, state.message);
          isLoadingMore = false;
          _isLoadingInitial = false;
        }
      },
    );
  }

  void preloadAroundIndex(int index) {
    const int range = 3;

    for (int offset = -range; offset <= range; offset++) {
      final i = index + offset;

      if (i >= 0 && i < favoriteItemList.length) {
        final url = favoriteItemList[i].imageUrl ?? "";

        if (url.isEmpty) continue;

        if (url.endsWith(".glb")) {
          Future.delayed(Duration.zero, () {
            ModelViewerWidget(modelUrl: url);
          });
        }
        // Don't precache videos as we do with images
        else if (!url.endsWith('.mp4')) {
          precacheImage(NetworkImage(url), context);
        }
      }
    }
  }

  Widget _buildSkeletonView(BuildContext context) {
    return SafeArea(
        child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Skeletonizer(
            child: Padding(
          padding: const EdgeInsets.fromLTRB(10, 0, 0, 30),
          child: Container(
            height: 30,
            width: 30,
            color: Colors.white,
          ),
        )),
        const Skeletonizer(
            child: Text(
          "vault",
          style: TextStyle(fontSize: 30),
        )),
        20.heightBox,
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 0, 16, 10),
          child: Skeletonizer(
              child: Center(
            child: Text(
              "20 Items",
              style: TextStyle(fontSize: 30),
            ),
          )),
        ),
        const SizedBox(height: 10),
        Skeletonizer(
          enabled: true,
          child: Container(
            color: Colors.white,
            height: 300,
            width: double.infinity,
          ),
        ),
        Skeletonizer(
          child: Center(
              child: Column(
            children: [
              const Text("2025"),
              const SizedBox(height: 5),
              const Text("SAS Nagar,India"),
              const SizedBox(height: 5),
              const Text("Media Item 1"),
              const SizedBox(height: 15),
              Skeletonizer(
                enabled: true,
                child: Container(
                  color: Colors.white,
                  height: 30,
                  width: 30,
                ),
              ),
              const SizedBox(height: 20),
              Skeletonizer(
                enabled: true,
                child: Container(
                  color: Colors.white,
                  height: 30,
                  width: 30,
                ),
              ),
            ],
          )),
        ),
      ],
    ));
  }

  Widget mainUi(BuildContext context, SavePhotoState state) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        leading: IconButton(
          icon:
              Icon(Icons.arrow_back, color: Theme.of(context).iconTheme.color),
          onPressed: () => Navigator.of(context).pop(),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header title (always visible)
            Padding(
              padding: EdgeInsets.fromLTRB(16, 0, 16, 10),
              child: Text(
                "vault".tr(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),

            // Total items count (only when we have data)
            if (favoriteItemList.isNotEmpty && context.read<SavePhotoBloc>().totalItem != 0)
              Center(
                child: Text(
                  'label_total_items'.tr(namedArgs: {
                    'count': context.read<SavePhotoBloc>().totalItem.toString()
                  }),
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),

            20.heightBox,

            Expanded(
              child: _buildContentArea(context, state),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContentArea(BuildContext context, SavePhotoState state) {
    if (state is SavePhotoInitial ||
        (state is SavePhotoLoading && favoriteItemList.isEmpty)) {
      // Show loader only for initial load when no data exists
      return Center(child: CircularProgressIndicator());
    } else if (favoriteItemList.isEmpty) {
      // Show empty state when no data exists (after loading completes)
      return const DataUnavialbleWidget();
    } else {
      // Show content when we have data
      return photoView(context);
    }
  }

  addImageWidgets(List<SavePhotoItems> favoriteItemList) {
    for (var i = 0; i < favoriteItemList.length; i++) {
      imageWidgets.add(
        ClipRRect(
          borderRadius: const BorderRadius.all(
            Radius.circular(5.0),
          ),
          child: Image.network(favoriteItemList[i].imageUrl ?? ""),
        ),
      );
    }
  }

  photoView(BuildContext context) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;
    String url = favoriteItemList[currentIndex].imageUrl ?? "";
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          color: isLightMode
              ? HexColor.fromHex("#F0F0F0")
              : HexColor.fromHex("#202020"),
          height: 300,
          child: OverlappedCarousel(
            onEndReached: () => _loadMoreData(),
            // widgets: favoriteItemList.map((item) => _buildImageWidget(item)).toList(),
            widgets: List.generate(favoriteItemList.length,
                (index) => _buildImageWidget(favoriteItemList[index], index)),

            currentIndex: currentIndex,
            onOnChange: (p0) {
              currentIndex = p0.toInt();
              preloadAroundIndex(currentIndex);
              setState(() {});
            },
            onClicked: (index) {
              currentIndex = index.toInt();
              preloadAroundIndex(currentIndex);
              setState(() {});
            },
            obscure: 0,
            skewAngle: -0.45,
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Text(
                favoriteItemList[currentIndex].siteYear != null
                    ? favoriteItemList[currentIndex].siteYear.toString()
                    : DateTime.tryParse(favoriteItemList[currentIndex]
                                .userSavedCreatedAt!)
                            ?.year
                            .toString() ??
                        "",
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: isLightMode ? Colors.black : Colors.white,
                ),
              ),

              // Text(
              //   favoriteItemList[currentIndex].siteYear.toString() ?? "",
              //   style: TextStyle(
              //     fontSize: 17,
              //     fontWeight: FontWeight.bold,
              //     color: isLightMode
              //         ? Colors.black
              //         : Colors.white, // Contrasting color
              //   ),
              // ),
              5.heightBox,
              Text(
                favoriteItemList[currentIndex].siteLocation ?? "",
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: isLightMode
                      ? HexColor.fromHex(
                          "#707070") // Subtle grey for light mode
                      : HexColor.fromHex(
                          "#A0A0A0"), // Softer grey for dark mode
                ),
              ),
              5.heightBox,
              Text(
                favoriteItemList[currentIndex].title ?? "",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15, // Slightly smaller font for less emphasis
                  fontWeight: FontWeight.normal,
                  color: isLightMode
                      ? HexColor.fromHex(
                          "#505050") // Darker grey for light mode
                      : HexColor.fromHex("#B0B0B0"), // Muted grey for dark mode
                ),
              ),

              favoriteItemList[currentIndex].isImmersiveContent == true &&
                      url.endsWith(".glb")
                  ? Column(
                      children: [
                        20.heightBox,
                        SvgPicture.asset(
                          kImmersiveIcon,
                          width: 30,
                          height: 30,
                        ),
                        10.heightBox,
                        TextButton(
                            onPressed: () async {
                              context.pushNamed(
                                  SavePhotoImmersiveContentScreen.name,
                                  extra: favoriteItemList[currentIndex]);
                            },
                            child: Text("View Immersive Content",
                                style: TextStyle(
                                    fontSize:
                                        18, // Slightly smaller font for less emphasis
                                    fontWeight: FontWeight.normal,
                                    color: HexColor.fromHex(
                                        "#007AFF") // Darker grey for light mode, // Muted grey for dark mode
                                    )))
                      ],
                    )
                  : Container(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildImageWidget(SavePhotoItems item, int index) {
    final isVideo = item.imageUrl?.endsWith('.mp4') ?? false;
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: () {
        currentIndex = index;
        _showFullScreenPopup(item, index);
      },
      child: Card(
        elevation: 4,
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(
              color: colorScheme.outline.withOpacity(0.3), width: 0.8),
        ),
        color: colorScheme.surface,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Container(
            height: MediaQuery.of(context).size.height / 3.5,
            width: double.infinity,
            color: colorScheme.surfaceVariant.withOpacity(0.1),
            child: item.imageUrl != null
                ? isVideo
                    ? _buildVideoThumbnail(item.imageUrl!)
                    : (item.imageUrl!.endsWith('.glb')
                        ? AspectRatio(
                            aspectRatio: 1,
                            child: IgnorePointer(
                              ignoring: true,
                              child: ModelViewerWidget(
                                  modelUrl: item.imageUrl ?? ""),
                            ),
                          )
                        : CachedNetworkImage(
                            imageUrl: item.imageUrl!,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => Center(
                              child: CircularProgressIndicator(
                                color: colorScheme.primary,
                                strokeWidth: 2,
                              ),
                            ),
                            errorWidget: (context, url, error) => Container(
                              color: colorScheme.surfaceVariant,
                              child: Icon(
                                Icons.broken_image,
                                color: colorScheme.onSurface.withOpacity(0.5),
                                size: 40,
                              ),
                            ),
                          ))
                : Center(
                    child: CircularProgressIndicator(
                      color: colorScheme.primary,
                      strokeWidth: 2,
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  Widget _buildVideoThumbnail(String videoUrl) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Placeholder background
        Container(
          color: Colors.black.withOpacity(0.1),
        ),
        // Play icon centered
        Center(
          child: Icon(
            Icons.play_circle_fill,
            size: 50,
            color: Colors.white.withOpacity(0.8),
          ),
        ),
      ],
    );
  }

  void _showFullScreenPopup(SavePhotoItems item, int index) {
    setState(() {
      _selectedItem = item;
      _isFullScreenVisible = true;
      currentIndex = index;
    });
  }

  void _hideFullScreenPopup() {
    // Clean up video controllers
    _videoPlayerController?.pause();
    _videoPlayerController?.dispose();
    _chewieController?.dispose();
    _videoPlayerController = null;
    _chewieController = null;

    setState(() {
      _isFullScreenVisible = false;
      _selectedItem = null;
    });
  }

  Widget _buildFullScreenPopup(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final isDark = theme.brightness == Brightness.dark;
    final isVideo = _selectedItem?.imageUrl?.endsWith('.mp4') ?? false;
    if (isVideo && _selectedItem?.imageUrl != null) {
      _videoPlayerController =
          VideoPlayerController.network(_selectedItem!.imageUrl!)
            ..initialize().then((_) {
              setState(() {});
              _videoPlayerController?.play();
            });

      _chewieController = ChewieController(
          videoPlayerController: _videoPlayerController!,
          autoPlay: true,
          looping: true,
          aspectRatio: _videoPlayerController!.value.aspectRatio,
          // Additional customization options
          showControls: true,
          materialProgressColors: ChewieProgressColors(
            playedColor: Colors.red,
            handleColor: Colors.red,
            backgroundColor: Colors.grey,
            bufferedColor: Colors.grey.withOpacity(0.5),
          ));
    }

    return Material(
      color: isDark ? Colors.black : Colors.white,
      child: SafeArea(
        child: Stack(
          children: [
            // Main content
            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Video or Image/GLB display
                    if (isVideo && _chewieController != null)
                      AspectRatio(
                        aspectRatio: _videoPlayerController!.value.aspectRatio,
                        child: Chewie(controller: _chewieController!),
                      )
                    else if (_selectedItem?.imageUrl != null)
                      (_selectedItem!.imageUrl!.endsWith('.glb')
                          ? AspectRatio(
                              aspectRatio: 1,
                              child: ModelViewerWidget(
                                modelUrl: _selectedItem!.imageUrl!,
                              ),
                            )
                          : InteractiveViewer(
                              panEnabled: false,
                              // Disable dragging/panning
                              scaleEnabled: false,
                              // Disable zooming
                              boundaryMargin: EdgeInsets.zero,
                              // Remove boundary margin since no interaction
                              child: CachedNetworkImage(
                                imageUrl: _selectedItem!.imageUrl!,
                                fit: BoxFit.contain,
                                progressIndicatorBuilder:
                                    (context, url, progress) => Center(
                                  child: CircularProgressIndicator(
                                    color: theme.colorScheme.primary,
                                    value: progress.progress,
                                  ),
                                ),
                                errorWidget: (context, url, error) => Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.broken_image,
                                        color: theme.colorScheme.onBackground
                                            .withOpacity(0.5),
                                        size: 64),
                                    SizedBox(height: 16),
                                    Text(
                                      'failed_to_load_media'.tr(),
                                      style: textTheme.bodySmall!.copyWith(
                                        color: theme.colorScheme.onBackground
                                            .withOpacity(0.5),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ))
                    else
                      Center(
                          child: CircularProgressIndicator(
                              color: theme.colorScheme.primary)),
                    const SizedBox(height: 16),

                    // Texts just below the image
                    if (_selectedItem != null) ...[
                      Text(
                        favoriteItemList[currentIndex].siteYear != null
                            ? favoriteItemList[currentIndex].siteYear.toString()
                            : DateTime.tryParse(favoriteItemList[currentIndex]
                                        .userSavedCreatedAt!)
                                    ?.year
                                    .toString() ??
                                "",
                        textAlign: TextAlign.center,
                        style: textTheme.titleSmall!.copyWith(
                          color: theme.colorScheme.onBackground,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (_selectedItem?.siteLocation != null &&
                          _selectedItem!.siteLocation!.isNotEmpty) ...[
                        SizedBox(height: 4),
                        Text(
                          _selectedItem!.siteLocation!,
                          textAlign: TextAlign.center,
                          style: textTheme.bodySmall!.copyWith(
                            color:
                                theme.colorScheme.onBackground.withOpacity(0.9),
                          ),
                        ),
                      ],
                      if (_selectedItem?.title != null &&
                          _selectedItem!.title!.isNotEmpty) ...[
                        SizedBox(height: 4),
                        Text(
                          _selectedItem!.title!,
                          textAlign: TextAlign.center,
                          style: textTheme.bodySmall!.copyWith(
                            color:
                                theme.colorScheme.onBackground.withOpacity(0.8),
                          ),
                        ),
                      ],
                    ],
                  ],
                ),
              ),
            ),

            // Close button
            Positioned(
              top: 16,
              right: 16,
              child: IconButton(
                icon: Icon(Icons.close,
                    color: theme.iconTheme.color ??
                        (isDark ? Colors.white : Colors.black),
                    size: 28),
                onPressed: () {
                  if (isVideo) {
                    _videoPlayerController?.pause();
                    _videoPlayerController?.dispose();
                    _chewieController?.dispose();
                    _videoPlayerController = null;
                    _chewieController = null;
                  }
                  _hideFullScreenPopup();
                },
                tooltip: 'Close',
                padding: EdgeInsets.all(8),
                constraints: BoxConstraints(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _loadMoreData() {
    _debouncer.run(() {
      final bloc = context.read<SavePhotoBloc>();

      // Don't load if:
      // 1. Already loading
      // 2. Reached last page
      // 3. Currently loading initial data
      if (isLoadingMore ||
          bloc.currentPage >= bloc.totalPage ||
          _isLoadingInitial) {
        return;
      }

      // Check if we have all items already
      if (favoriteItemList.length >= bloc.totalItem) {
        return;
      }

      setState(() {
        isLoadingMore = true;
      });

      bloc.currentPage += 1;
      bloc.add(LoadSavePhotoEvent());
    });
  }
}
