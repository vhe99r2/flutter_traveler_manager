 import 'dart:io';
import 'dart:typed_data';
import 'package:dartz/dartz_unsafe.dart';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:gallery_saver_plus/gallery_saver.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:path_provider/path_provider.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/CreateSiteParams.dart';
import 'package:tmo_institution/features/sites/site_media_items/presentation/pages/site_media_Items_screen.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/models/OrganizationSiteImagesResponse.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/models/OrganizationSiteObjects.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/models/site_select_media/Generate_image_site_select_media_detail_response%20copy.dart';
import 'package:tmo_institution/features/sites/site_select_media/domain/usecases/get_generate_image_video_usecases.dart';
import 'package:tmo_institution/features/sites/site_select_media/domain/usecases/usecases.dart';
import 'package:tmo_institution/features/sites/site_select_media/presentation/bloc/site_select_media_bloc.dart';
import 'package:tmo_institution/features/sites/site_select_media/presentation/bloc/site_select_media_event.dart';
import 'package:tmo_institution/features/sites/site_select_media/presentation/bloc/site_select_media_state.dart';
import 'package:tmo_institution/features/sites/site_select_media/presentation/widgets/custom_visibility_detector.dart';
import 'package:tmo_institution/widgets/collection/model_viewer_widget.dart';
import 'package:tmo_institution/widgets/site_create/site_create_bottom_dot.dart';
import 'package:video_player/video_player.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/util/show_snackbar.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../../widgets/full_screen_video.dart';
import '../../../../../widgets/site_create/full_screen_video_player.dart';
import '../../data/models/OrganizationSiteVideosResponse.dart';
import '../../data/models/site_select_media/Site_select_media_dataItems_entity.dart';

class SiteSelectMediaViewScreen extends StatefulWidget {
  static const String name = "SiteSelectMediaView";

  const SiteSelectMediaViewScreen({super.key});

  @override
  _SiteSelectMediaViewScreenState createState() =>
      _SiteSelectMediaViewScreenState();
}

class _SiteSelectMediaViewScreenState extends State<SiteSelectMediaViewScreen> {
  bool isEditMode = false;
  int _selectedSegment = 0;
  final List<OrganizationSiteImagesData> _siteImagesItems = [];
  final List<OrganizationSiteObjectsData> _siteObjectsItems = [];
  final List<OrganizationSiteVideosData> _siteVideosItems = [];
   List<SiteSelectMediaDataItemsEntity> selectedUrl = [];
  final TextEditingController _createdImageController = TextEditingController();
  bool isCreatedImageLoading = false;
  String selectedMedia = 'Video'.tr();
  OrganizationSiteImagesData? _selecteGenerateMediaImagesItem;
  int generateVideoId = 0;
  String generateVideoUrl = ""; //"http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4";
  GenerateImageSiteSelectMediaData? createdImageObj;
  late VideoPlayerController _videoPlayerController;
  bool isDiscardShow = false;

  @override
  void initState() {
    super.initState();

    context.read<SiteSelectMediaBloc>().add(GetObjectsSiteEvent());
    context.read<SiteSelectMediaBloc>().add(GetImagesSiteEvent());
    context.read<SiteSelectMediaBloc>().add(GetVideosSiteEvent());

    context.read<SiteSelectMediaBloc>().siteName =
        context.read<SiteSelectMediaBloc>().paramsObj?.photoAlbumName ?? "";
    try{



    _videoPlayerController = VideoPlayerController.networkUrl(
      Uri.parse(generateVideoUrl), // Replace with your video URL
    )..initialize().then((_) {
        setState(() {}); // Update the UI once the video is loaded
      });
    _videoPlayerController.setLooping(true);
    }catch(e){

    }// Optional: loop the videos
  }

  @override
  void dispose() {
    // context.read<SiteSelectMediaViewBloc>().close(); // Dispose of the Bloc here
    EasyLoading.dismiss();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;

    return BlocConsumer<SiteSelectMediaBloc, SiteSelectMediaState>(
      builder: (context, state) {
        print("State--->>");
        if (state is SiteSelectMediaPopupLoading) {
          // Show a loading indicator
          // EasyLoading.show(status: 'Loading...'.tr());
          return _buildSkeletonView(context);
        }
        return Scaffold(
          body: SafeArea(
            child: Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).appBarTheme.backgroundColor,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                ),

                child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(padding: EdgeInsetsGeometry.all(3),child: Center(child: Text("Select media items",textAlign: TextAlign.center,
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium?.copyWith(fontSize: 13)),),) ,
                      customHeader(),
                      // Padding(
                      //   padding: const EdgeInsets.fromLTRB(20, 5, 20, 0),
                      //   child: SizedBox(
                      //     width: double.infinity,
                      //     child: CupertinoSlidingSegmentedControl(
                      //         thumbColor: isLightModer
                      //             ? Colors.white
                      //             : Colors.grey.shade700,
                      //         children: {
                      //           0: Text('photos'.tr(),
                      //               style: Theme.of(context)
                      //                   .textTheme
                      //                   .titleSmall
                      //                   ?.copyWith(
                      //                       fontSize: 14,
                      //                       fontWeight: FontWeight.w500)),
                      //           1: Text('3D_objects'.tr(),
                      //               style: Theme.of(context).textTheme.titleSmall
                      //                   ?.copyWith(
                      //                       fontSize: 14,
                      //                       fontWeight: FontWeight.w500)),
                      //           2: Text('create_image'.tr(),
                      //               style: Theme.of(context).textTheme.titleSmall
                      //                   ?.copyWith(
                      //                       fontSize: 14,
                      //                       fontWeight: FontWeight.w500)),
                      //           3: Text('videos'.tr(),
                      //               style: Theme.of(context)
                      //                   .textTheme
                      //                   .titleSmall
                      //                   ?.copyWith(
                      //                   fontSize: 14,
                      //                   fontWeight: FontWeight.w500)),
                      //
                      //         },
                      //         // backgroundColor: Theme.of(context).highlightColor,
                      //         groupValue: _selectedSegment,
                      //         onValueChanged: (newValue) {
                      //           setState(() {
                      //             _selectedSegment = newValue!;
                      //           });
                      //         }),
                      //   ),
                      // ),
                      // Replace the current segment control with a scrollable one
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(5, 5, 5, 0),
                          child: Center(child:  CupertinoSlidingSegmentedControl(
                            backgroundColor: isLightMode ? Colors.grey.shade200 : Colors.grey.shade800,
                            thumbColor: isLightMode ? Colors.white : Colors.grey.shade700,
                            proportionalWidth: true,
                            children: {
                              0: SizedBox(
                                width: 50,
                                child: Text('photos'.tr(),
                                  maxLines: 1,
                                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                      fontSize: 13, fontWeight: FontWeight.w500),
                                  textAlign: TextAlign.center,
                                ),
                              ),

                              3: SizedBox(
                                width: 50,
                                child: Text('videos'.tr(),
                                  maxLines: 1,
                                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                      fontSize: 13, fontWeight: FontWeight.w500),
                                  textAlign: TextAlign.center,
                                ),
                              ),

                              1: SizedBox(
                                width: 80,
                                child: Text('3D_objects'.tr(),
                                  maxLines: 1,
                                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                      fontSize: 13, fontWeight: FontWeight.w500),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              2: SizedBox(
                                width: 90,

                                child: Text('create_image'.tr(),
                                  maxLines: 1,
                                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                      fontSize: 13, fontWeight: FontWeight.w500),
                                  textAlign: TextAlign.center,
                                ),
                              ),

                            },
                            groupValue: _selectedSegment,
                            onValueChanged: (newValue) {
                              setState(() {
                                _selectedSegment = newValue!;
                              });
                            },
                          ),),
                        ),
                      ),
                      const SizedBox(height: 5),
                      Expanded(
                          child: (_selectedSegment == 0)
                              ? photosGridView(context)
                              : ((_selectedSegment == 1)
                                  ? objectGridView(context)
                              : ((_selectedSegment == 2)
                              ? createImageVideo()
                              : videosGridView(context))),
                      ),
                      SiteBottomDot(
                          currentIndex: 1,
                          totalCount: 6,
                          onBack: () {
                            context.pop();
                          },
                          onNext: () async {
                            FocusManager.instance.primaryFocus?.unfocus();
                            if (selectedUrl.isEmpty) {
                              showSnackBar(context, 'please_select_photos_3D_objects_or_create_image'.tr());
                              return;
                            }
                            var paramsObj = context.read<SiteSelectMediaBloc>().paramsObj;
                            List<CreateSiteOrganizationCollectionImages>?newSiteImages = [];
                            List<OrganizationSiteImagesData>?filterSiteImages = [];

                            for (var i = 0; i < selectedUrl.length; i++) {

                              // Check for image link
                              if (selectedUrl[i].selectedMediaType == 1) {
                                var imageData = _siteImagesItems.firstWhere(
                                      (img) => selectedUrl[i].selectedMediaId == img.id,
                                  orElse: () => OrganizationSiteImagesData(),
                                );
                                // var imageData = _siteImagesItems.firstWhere((img) => selectedUrl[i].selectedMediaId == img.id&&selectedUrl[i].selectedMediaType==1, orElse: () => OrganizationSiteImagesData());

                                print("Image--->${imageData.toJson().toString()}");
                                if (imageData.imageLink != null) {
                                  filterSiteImages.add(imageData);
                                  continue;
                                }
                              }

                              // Check for object link
                              if (selectedUrl[i].selectedMediaType == 2) {
                                var objectData = _siteObjectsItems.firstWhere(
                                      (obj) => selectedUrl[i].selectedMediaId == obj.id,
                                  orElse: () => OrganizationSiteObjectsData(),
                                );
                                if (objectData.imageLink != null) {
                                  filterSiteImages.add(OrganizationSiteImagesData(
                                    id: 0,
                                    organizationCollectionId: objectData.organizationCollectionId,
                                    objectImageId: objectData.id,
                                    imageLink: objectData.imageLink,
                                  ));
                                  continue;
                                }
                              }
                              // var objectData = _siteObjectsItems.firstWhere(
                              //       (obj) => selectedUrl[i] .selectedMediaId== obj.id &&selectedUrl[i] .selectedMediaType==2,
                              //   orElse: () => OrganizationSiteObjectsData(),
                              // );
                              // if (objectData.imageLink != null) {
                              //   filterSiteImages.add(OrganizationSiteImagesData(
                              //     id: 0,
                              //     organizationCollectionId: objectData.id,
                              //     objectImageId:objectData.id ,
                              //     imageLink: objectData.imageLink,
                              //   ));
                              //
                              //   print("Object--->${filterSiteImages.last.toJson().toString()}");
                              //   continue;
                              // }

                              // Check for generated image link
                              // if (createdImageObj != null && selectedUrl[i] .selectedMediaId== createdImageObj?.id &&selectedUrl[i].selectedMediaType==3) {
                              //   filterSiteImages.add(OrganizationSiteImagesData(
                              //     imageLink: createdImageObj?.generatedImage ?? "",
                              //     id: 0,
                              //     organizationCollectionId: 0,
                              //     generatedId: createdImageObj?.id,
                              //   ));
                              //   continue;
                              // }
                              if (selectedUrl[i].selectedMediaType == 3) {
                                if (createdImageObj != null && selectedUrl[i].selectedMediaId == createdImageObj?.id) {
                                  filterSiteImages.add(OrganizationSiteImagesData(
                                    imageLink: createdImageObj?.generatedImage ?? "",
                                    id: 0,
                                    organizationCollectionId: 0,
                                    generatedId: createdImageObj?.id,
                                  ));
                                  continue;
                                }
                              }

                              // Check for video link
                              if (selectedUrl[i].selectedMediaId == generateVideoId&&selectedUrl[i].selectedMediaType==4) {
                                filterSiteImages.add(OrganizationSiteImagesData(
                                  imageLink: _selecteGenerateMediaImagesItem?.imageLink,
                                  id: _selecteGenerateMediaImagesItem!.id!,
                                  organizationCollectionId: _selecteGenerateMediaImagesItem!.organizationCollectionId!,
                                  videoId: generateVideoId,
                                  videoLink: generateVideoUrl,
                                ));
                              }

                              if (selectedUrl[i].selectedMediaType == 5) {
                                var videoData = _siteVideosItems.firstWhere(
                                      (video) => selectedUrl[i].selectedMediaId == video.id,
                                  orElse: () => OrganizationSiteVideosData(),
                                );

                                if (selectedUrl.isNotEmpty && selectedUrl[i].cVideoId != null) {
                                  // String? thumbnailPath = await generateVideoThumbnail(videoData.imageLink ?? "");
                                  // print("Thumbanil : $thumbnailPath");
                                  filterSiteImages.add(OrganizationSiteImagesData(
                                    // imageLink: thumbnailPath ?? "", // thumbnail
                                    id: selectedUrl[i].selectedMediaId , // Set to 0 for new items
                                    organizationCollectionId: videoData.organizationCollectionId,
                                    videoId: selectedUrl[i].cVideoId, // Use the existing video ID
                                    videoLink: videoData.imageLink,
                                    imageLink: videoData.videoThumbnail
                                  ));
                                } else{
                                      filterSiteImages.add(OrganizationSiteImagesData(
                                        imageLink: videoData.videoThumbnail,
                                        id: selectedUrl[i].selectedMediaId,
                                        organizationCollectionId: videoData.organizationCollectionId!,
                                        videoId: 0,
                                        videoLink: videoData.imageLink,
                                      ));
                                }
                              }
                            }

                            for (int i = 0; i < filterSiteImages.length; i++) {
                              var imageItem = filterSiteImages[i];
                              var imageTitle = "${"media_item".tr()} ${i + 1} ";
                              var imageSource = 1;

                              print("video image link---> ${imageItem.imageLink}");
                              // if (generateVideoId != 0 && generateVideoId == imageItem.videoId) {
                              //   imageSource = 4;
                              // }else if (_siteObjectsItems.any((element) => element.id == imageItem.objectImageId
                              // )) {
                              //   print("object  index${i} ---> ${imageItem.imageLink}");
                              //   imageSource = 2;
                              // }else if (createdImageObj?.id == imageItem.generatedId) {
                              //   print("generate image  index${i} ---> ${imageItem.imageLink}");
                              //   imageSource = 3;
                              // }
                              bool isVideo=false;

                              print("image source $i  $imageSource");
                              // The imageLink exists in the _siteObjectsItems

                              if(imageItem.videoId!=null && imageItem.id!=null&&generateVideoUrl!=imageItem.videoLink){
                                imageSource = 5; // Video
                                isVideo=true;

                              }
                              else if (imageItem.videoId != null && imageItem.videoId! > 0) {
                                imageSource = 4; // Video
                                isVideo=true;
                              } else if (imageItem.objectImageId != null && imageItem.objectImageId! > 0) {
                                imageSource = 2; // 3D Object
                                isVideo=false;
                              } else if (imageItem.generatedId != null && imageItem.generatedId! > 0) {
                                imageSource = 3; // Generated image
                                isVideo=false;
                              }
                              // if (imageItem.videoId != null && imageItem.videoId! > 0 && imageItem.videoId == generateVideoId) {
                              //   imageSource = 4; // AI Generated video
                              // }
                              // else if (imageItem.objectImageId != null && imageItem.objectImageId! > 0) {
                              //   imageSource = 2; // 3D Object
                              // }
                              // else if (imageItem.generatedId != null && imageItem.generatedId! > 0) {
                              //   imageSource = 3; // Generated image
                              // }
                              print(imageItem.imageLink);
                              print("Hello image link thumbnail");
                              String? videoThumbnail = imageSource == 5 ? imageItem.imageLink : "";
                              print(videoThumbnail);
                              newSiteImages.add(
                                CreateSiteOrganizationCollectionImages(
                                  imageSource: imageSource,
                                  imageRepositoryId: 1,
                                  audioFileLink: "",
                                  videoId: imageItem.videoId,
                                  objectImageId: imageItem.objectImageId,
                                  videoLink: imageItem.videoLink,
                                  imageLink: imageItem.imageLink,
                                  organizationTmoSitePhotoId: imageItem.id,
                                  organizationCollectionId: imageItem.organizationCollectionId,
                                  imageTitle: imageTitle,
                                  generatedId: imageItem.generatedId,
                                  isVideo: isVideo,
                                  imageLatitude: "",
                                  imageLongitude: "",
                                  thumbnail: videoThumbnail,
                                ),
                              );
                            }
                            if (newSiteImages.isEmpty) {
                              showSnackBar(context, 'please_select_photos_3D_objects_or_create_image'.tr());
                              return;
                            }
                            print("newSiteImages length--->${paramsObj?.organizationCollectionImages?.length}");
                            for (var i = 0; i < (paramsObj?.organizationCollectionImages?.length ?? 0); i++) {
                              final currentItem = paramsObj!.organizationCollectionImages![i];
                              final imageSource = currentItem.imageSource ?? 0;
                             
                              int changeNewIndex = newSiteImages.indexWhere((img) {
                                print("Image type -- $i ${img.imageSource}  ${img.id}");
                                // Match photos (type 1)
                                if (imageSource == 1 && img.organizationTmoSitePhotoId != null) {
                                  return img.organizationTmoSitePhotoId == currentItem.organizationTmoSitePhotoId;
                                }
                                // Match 3D objects (type 2)
                                else if (imageSource == 2 && img.organizationTmoSitePhotoId != null) {
                                  return img.organizationCollectionId == currentItem.organizationCollectionId;
                                }
                                // Match AI generated images (type 3)
                                else if (img.imageSource == 3 && img.generatedId != null) {
                                  print("generated image ${img.generatedId == currentItem.generatedId}");
                                  return img.generatedId == currentItem.generatedId;
                                }
                                // Match videos (type 4)
                                else if (imageSource == 4 && img.videoId != null) {
                                  currentItem.imageLink=img.videoLink;
                                  return img.videoId == currentItem.videoId;
                                }else if(imageSource==5 && img.organizationTmoSitePhotoId!=null){
                                  currentItem.imageLink=img.videoLink;
                                  currentItem.thumbnail=img.thumbnail;
                                  return img.videoId == currentItem.videoId;
                                }

                                return false;
                              });


                              print("changeNewIndex--->${changeNewIndex}");
                              if (changeNewIndex != -1) {
                                newSiteImages[changeNewIndex] = currentItem;
                              }
                            }
                            paramsObj!.organizationCollectionImages =
                                newSiteImages;

                            print("complete--->${newSiteImages.last.imageSource}");

                       final dataUpdate =   await  context.pushNamed(SiteMediaItemsViewScreen.name,
                                extra: paramsObj);
                          if(dataUpdate!=null){
                            updateData(dataUpdate as CreateSiteParams);
                          }


                          }),
                    ])),
          ),
        );
      },
      listener: (context, state) {
        if (state is SiteSelectMediaUpdateDataSuccess) {
          EasyLoading.dismiss();
          generateVideoUrl = state.videoLink;
          generateVideoId = state.videoId;

          _videoPlayerController = VideoPlayerController.networkUrl(
            Uri.parse(generateVideoUrl), // Replace with your video URL
          )..initialize().then((_) {
              setState(() {}); // Update the UI once the video is loaded
            });
          _videoPlayerController.setLooping(true); // Optional: loop the video
        } else if (state is SiteSelectMediaPopupFailure) {
          EasyLoading.dismiss();
          print("State--->> ${state.failure.props.first}");
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
            //EasyLoading.showError(state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBar(context, "error_message_no_internet_available".tr());
          }
        } else if (state is SiteSelectMediaPopupSuccess) {
          EasyLoading.dismiss();
          // Hide the loading indicator and show success message
          context.pop("Created");
          // Close the loading indicator
        } else if (state is GenerateImageSiteSelectMediaPopupSuccess) {
          EasyLoading.dismiss();
          createdImageObj = state.imageGenerate;
          isDiscardShow = true;
        } else if (state is GetImagesSiteSuccess) {
          EasyLoading.dismiss();
          _siteImagesItems.addAll(state.siteImagesItems);
        }  if (state is GetVideosSiteSuccess) {
          EasyLoading.dismiss();
          _siteVideosItems.addAll(state.siteVideosItems);
          setEditData();
        } else if (state is GetObjectsSiteSuccess) {
          EasyLoading.dismiss();
          _siteObjectsItems.addAll(state.siteObjectsItems);
        }else if(state is DeleteTmoSiteSavedPhotoSuccessState){
          EasyLoading.dismiss();
          context
              .read<SiteSelectMediaBloc>()
              .paramsObj
              ?.organizationCollectionImages
              ?.removeAt(state.index);
          setEditData();
        }
      },
    );
  }

  updateData(CreateSiteParams paramsObj) {
    print("Update data called with paramsObj: ${paramsObj.toJson()}");
      context.read<SiteSelectMediaBloc>().paramsObj=paramsObj;
    print("Update data called with paramsObj: ${paramsObj.organizationCollectionImages?.length}");
      setEditData();
  }

  Widget _buildSkeletonView(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(left: 10, right: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                        child: Row(
                      children: [
                        Skeletonizer(
                            child: Container(
                              height: 30,
                              width: 20,
                              color: Colors.white,
                            )
                        ),
                        5.widthBox,
                        Skeletonizer(
                            child: Text(
                              "Back",
                              style: TextStyle(fontSize: 18),
                            )),
                      ],
                    )),
                    Expanded(
                      child: Row(
                      children: [
                        Skeletonizer(
                            child: Text(
                              "Loading...",
                              style: TextStyle(fontSize: 18),
                            ))
                      ],
                    ),
                    )
                  ],
                ),
              ),
              20.heightBox,
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                child: Skeletonizer(child: ClipRRect(
                  borderRadius: BorderRadius.circular(5),
                  child: Container(
                    width: double.infinity,
                    height: 30,
                    color: Colors.white,
                  ),
                )),
              ),
              20.heightBox,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1,
                  shrinkWrap: true,
                  children: List.generate(8, (index) =>
                      Skeletonizer(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Container(
                            width: 150,
                            height: 150,
                            color: Colors.white,
                          ),
                        )
                      ),
                  ),
                ),
              )
            ],
          )),
    );
  }


  // Future<String?> generateVideoThumbnail(String videoUrl) async {
  //   try {
  //     final dir = await getTemporaryDirectory();
  //     final outputPath =
  //         '${dir.path}/thumb_${DateTime.now().millisecondsSinceEpoch}.jpg';
  //
  //     final command =
  //         '-ss 00:00:01 -i "$videoUrl" -frames:v 1 -q:v 2 "$outputPath"';
  //
  //     await FFmpegKit.execute(command);
  //
  //     final file = File(outputPath);
  //      file.existsSync() ? file.path : null;
  //
  //
  //     return file.existsSync() ? file.path : null;
  //   } catch (e) {
  //     print('Error generating thumbnail: $e');
  //     return null;
  //   }
  // }
  // Widget videosGridView(BuildContext context) {
  //   return Expanded(
  //     child: GridView.builder(
  //       padding: const EdgeInsets.fromLTRB(20, 15, 20, 0),
  //       itemCount: _siteVideosItems.length,
  //       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
  //         crossAxisCount: 2,
  //         crossAxisSpacing: 20,
  //         mainAxisSpacing: 20,
  //       ),
  //       itemBuilder: (context, index) {
  //         final videoItem = _siteVideosItems[index];
  //         bool isSelected = selectedUrl.any((element) =>
  //         element.selectedMediaId == videoItem.id &&
  //             element.selectedMediaType == 5);
  //
  //         // Use thumbnail if available, otherwise fall back to video URL
  //         String? displayImageUrl = videoItem.videoThumbnail ?? "";
  //         print("thumbnail: ${displayImageUrl}");
  //         return GestureDetector(
  //           onTap: () async {
  //             setState(() {
  //               if (isSelected) {
  //                 final selectedIndex = selectedUrl.indexWhere((item) => videoItem.id == item.selectedMediaId && item.selectedMediaType == 5);
  //                 if (selectedIndex != -1) {
  //                   deletePopUp(selectedIndex);
  //                 }
  //               } else {
  //                 selectedUrl.add(SiteSelectMediaDataItemsEntity(
  //                   url: videoItem.imageLink ?? "",
  //                   selectedMediaId: videoItem.id!,
  //                   selectedMediaType: 5,
  //                   cVideoId: null,
  //                   thumbnailUrl: videoItem.videoThumbnail,
  //                 ));
  //               }
  //             });
  //           },
  //           child: Container(
  //             decoration: BoxDecoration(
  //               boxShadow: [
  //                 BoxShadow(
  //                   color: Colors.black.withOpacity(0.2),
  //                   spreadRadius: 2,
  //                   blurRadius: 5,
  //                   offset: const Offset(0, 3),
  //                 ),
  //               ],
  //             ),
  //             child: Stack(
  //               fit: StackFit.expand,
  //               children: [
  //                 // Video thumbnail with play icon
  //                 ClipRRect(
  //                   borderRadius: BorderRadius.circular(12),
  //                   child: Stack(
  //                     children: [
  //                       // Show thumbnail or fallback to video placeholder
  //                       if (displayImageUrl != null)
  //                         Image.network(
  //                           displayImageUrl,
  //                           fit: BoxFit.cover,
  //                           errorBuilder: (BuildContext context, Object exception,
  //                               StackTrace? stackTrace) {
  //                             return Container(
  //                               color: Colors.grey,
  //                               child: const Icon(Icons.videocam, size: 40),
  //                             );
  //                           },
  //                         )
  //                       else
  //                         Container(
  //                           color: Colors.grey,
  //                           child: const Icon(Icons.videocam, size: 40),
  //                         ),
  //
  //                       const Center(
  //                         child: Icon(
  //                           Icons.play_circle_fill,
  //                           size: 50,
  //                           color: Colors.white54,
  //                         ),
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //
  //                 // Selection indicator
  //                 if (isSelected)
  //                   Positioned(
  //                     bottom: 5,
  //                     right: 5,
  //                     child: SizedBox(
  //                       width: 30,
  //                       height: 30,
  //                       child: Container(
  //                         decoration: BoxDecoration(
  //                           shape: BoxShape.circle,
  //                           border: Border.all(
  //                             color: Colors.white,
  //                             width: 1,
  //                           ),
  //                         ),
  //                         child: CircleAvatar(
  //                           radius: 12,
  //                           backgroundColor: Colors.blue,
  //                           child: Text(
  //                             (selectedUrl.indexWhere((checkLink) =>
  //                             checkLink.selectedMediaId == videoItem.id &&
  //                                 checkLink.selectedMediaType == 5) + 1)
  //                                 .toString(),
  //                             style: const TextStyle(
  //                               color: Colors.white,
  //                               fontSize: 16,
  //                             ),
  //                           ),
  //                         ),
  //                       ),
  //                     ),
  //                   ),
  //               ],
  //             ),
  //           ),
  //         );
  //       },
  //     ),
  //   );
  // }
  Widget videosGridView(BuildContext context) {
    return Expanded(
      child: GridView.builder(
        padding: const EdgeInsets.fromLTRB(20, 15, 20, 0),
        itemCount: _siteVideosItems.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
          childAspectRatio: 0.8, // Adjust this for better thumbnail aspect ratio
        ),
        itemBuilder: (context, index) {
          final videoItem = _siteVideosItems[index];
          bool isSelected = selectedUrl.any((element) =>
          element.selectedMediaId == videoItem.id &&
              element.selectedMediaType == 5);

          String? displayImageUrl = videoItem.videoThumbnail ?? videoItem.imageLink ?? "";

          return GestureDetector(
            onTap: () async {
              setState(() {
                if (isSelected) {
                  final selectedIndex = selectedUrl.indexWhere((item) =>
                  videoItem.id == item.selectedMediaId && item.selectedMediaType == 5);
                  if (selectedIndex != -1) {
                    deletePopUp(selectedIndex);
                  }
                } else {
                  selectedUrl.add(SiteSelectMediaDataItemsEntity(
                    url: videoItem.imageLink ?? "",
                    selectedMediaId: videoItem.id!,
                    selectedMediaType: 5,
                    cVideoId: null,
                    thumbnailUrl: videoItem.videoThumbnail,
                  ));
                }
              });
            },
            onLongPress: () {
              // Add video player on long press
              if (videoItem.imageLink != null) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => FullScreenVideo(videoUrl: videoItem.imageLink!),
                  ),
                );
              }
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Video thumbnail
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: displayImageUrl.isNotEmpty
                        ? Image.network(
                      displayImageUrl,
                      fit: BoxFit.cover,
                      loadingBuilder: (BuildContext context, Widget child,
                          ImageChunkEvent? loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Container(
                          color: Colors.grey[300],
                          child: Center(
                            child: CircularProgressIndicator(
                              value: loadingProgress.expectedTotalBytes != null
                                  ? loadingProgress.cumulativeBytesLoaded /
                                  loadingProgress.expectedTotalBytes!
                                  : null,
                            ),
                          ),
                        );
                      },
                      errorBuilder: (BuildContext context, Object exception,
                          StackTrace? stackTrace) {
                        return Container(
                          color: Colors.grey,
                          child: const Icon(Icons.videocam, size: 40, color: Colors.white),
                        );
                      },
                    )
                        : Container(
                      color: Colors.grey,
                      child: const Icon(Icons.videocam, size: 40, color: Colors.white),
                    ),
                  ),

                  // Play icon overlay
                  Positioned.fill(
                    child: Container(
                      color: Colors.black.withOpacity(0.3),
                      child: const Center(
                        child: Icon(
                          Icons.play_circle_fill,
                          size: 40,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  // Selection indicator
                  if (isSelected)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(
                          color: Colors.blue,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          (selectedUrl.indexWhere((checkLink) =>
                          checkLink.selectedMediaId == videoItem.id &&
                              checkLink.selectedMediaType == 5) +
                              1)
                              .toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
  // Widget photosGridView(BuildContext context) {
  //   return Expanded(
  //     child: GridView.builder(
  //       padding: const EdgeInsets.fromLTRB(20, 15, 20, 0),
  //       itemCount: _siteImagesItems.length, // Total number of images (online + local)
  //       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
  //         crossAxisCount: 2, // Number of columns
  //         crossAxisSpacing: 20, // Space between items horizontally
  //         mainAxisSpacing: 20, // Space between items vertically
  //       ),
  //       itemBuilder: (context, index) {
  //         bool isSelected =false;
  //        //     selectedUrl.contains(_siteImagesItems[index].imageLink);
  //         for (var item in selectedUrl) {
  //           if (item.selectedMediaId == _siteImagesItems[index].id && item.selectedMediaType == 1) {
  //             isSelected = true;
  //             break;
  //           }
  //         }
  //
  //         return GestureDetector(
  //           onTap: () async {
  //             setState(() {
  //               if (isSelected) {
  //                 final selectedIndex=selectedUrl.indexWhere((item)=>_siteImagesItems[index].id==item.selectedMediaId);
  //                 deletePopUp(selectedIndex);
  //               } else {
  //                 selectedUrl.add(SiteSelectMediaDataItemsEntity(url: _siteImagesItems[index].imageLink??"",
  //                     selectedMediaId:_siteImagesItems[index].id,
  //                     selectedMediaType:1,cVideoId: null));
  //               }
  //             });
  //           },
  //           child: Container(
  //             decoration: BoxDecoration(
  //               boxShadow: [
  //                 BoxShadow(
  //                   color: Colors.black.withOpacity(0.2),
  //                   spreadRadius: 2,
  //                   blurRadius: 5,
  //                   offset: const Offset(0, 3),
  //                 ),
  //               ],
  //             ),
  //             child: Stack(
  //               fit: StackFit.expand,
  //               children: [
  //                 ClipRRect(
  //                     borderRadius: BorderRadius.circular(12),
  //                     child: Image.network(
  //                       _siteImagesItems[index].imageLink ?? "",
  //                       fit: BoxFit.cover,
  //                       loadingBuilder: (BuildContext context, Widget child,
  //                           ImageChunkEvent? loadingProgress) {
  //                         if (loadingProgress == null) {
  //                           return child;
  //                         } else {
  //                           return Skeletonizer(
  //                             enabled: true,
  //                             child: Container(
  //                               color: Colors.white,
  //                               height: 150,
  //                               width: 150,
  //                             ),
  //                           );
  //                         }
  //                       },
  //                       errorBuilder: (BuildContext context, Object exception,
  //                           StackTrace? stackTrace) {
  //                         return Text('Error'.tr());
  //                       },
  //                     )),
  //           selectedUrl.any(
  //                 (element) => element.selectedMediaId == _siteImagesItems[index].id && element.selectedMediaType == 1,
  //           ) ? Positioned(
  //                         bottom: 5,
  //                         right: 5,
  //                         child: SizedBox(
  //                           width:
  //                               30, // Set the width of the Checkbox container
  //                           height:
  //                               30, // Set the height of the Checkbox container
  //                           // Add a container with a white border around the CircleAvatar
  //                           child: Container(
  //                             decoration: BoxDecoration(
  //                               shape: BoxShape.circle,
  //                               border: Border.all(
  //                                 color: Colors.white, // White border color
  //                                 width: 1, // Border width
  //                               ),
  //                             ),
  //                             child: CircleAvatar(
  //                               radius: 12,
  //                               backgroundColor: Colors.blue,
  //                               child: Text(
  //                                 (selectedUrl.indexWhere((checkLink) =>
  //                                 (( checkLink.selectedMediaId == _siteImagesItems[index].id) && checkLink.selectedMediaType == 1)) + 1).toString(),
  //                                 style: const TextStyle(
  //                                   color: Colors.white,
  //                                   fontSize: 16,
  //                                 ),
  //                               ),
  //                             ),
  //                           ),
  //                         ),
  //                       )
  //                     : Container(),
  //               ],
  //             ),
  //           ),
  //         );
  //       },
  //     ),
  //   );
  // }
  Widget photosGridView(BuildContext context) {
    return Expanded(
      child: GridView.builder(
        padding: const EdgeInsets.fromLTRB(20, 15, 20, 0),
        itemCount: _siteImagesItems.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
        ),
        itemBuilder: (context, index) {
          final imageItem = _siteImagesItems[index];

          // Get selection index (order in selectedUrl)
          final selectionIndex = selectedUrl.indexWhere(
                (item) => item.selectedMediaId == imageItem.id && item.selectedMediaType == 1,
          );

          final isSelected = selectionIndex != -1;
         //  bool isSelected =false;
         // //     selectedUrl.contains(_siteImagesItems[index].imageLink);
         //  for (var item in selectedUrl) {
         //    if (item.selectedMediaId == _siteImagesItems[index].id&&item.selectedMediaType==1) {
         //      isSelected = true;
         //      break;
         //    }
         //  }

          return GestureDetector(
            onTap: () {
              setState(() {
                if (isSelected) {
                  deletePopUp(selectionIndex);
                } else {
                  selectedUrl.add(
                    SiteSelectMediaDataItemsEntity(
                      url: imageItem.imageLink ?? "",
                      selectedMediaId: imageItem.id,
                      selectedMediaType: 1,
                      cVideoId: null,
                    ),
                  );
                }
              });
            },
            child: Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      imageItem.imageLink ?? "",
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Skeletonizer(
                          enabled: true,
                          child: Container(
                            color: Colors.white,
                            height: 150,
                            width: 150,
                          ),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) =>
                          Text('Error'.tr()),
                    ),
                  ),

                  // Selection Badge
                  if (isSelected)
                    Positioned(
                      bottom: 5,
                      right: 5,
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white,
                            width: 1,
                          ),
                        ),
                        child: CircleAvatar(
                          radius: 12,
                          backgroundColor: Colors.blue,
                          child: Text(
                            (selectionIndex + 1).toString(), // ✅ cleaner
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }


  createImageVideo() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(height: 20),
        (generateVideoUrl != "")
            ? _generatedVideo()
            : Padding(
                padding: const EdgeInsets.fromLTRB(24, 6, 24, 12),
                child: isDiscardShow
                    ? discardView()
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'please_select_the_type_of_media_to_create'.tr(),
                            style: const TextStyle(fontSize: 14),
                          ),
                          const SizedBox(height: 15),
                          _buildRadioListTile(
                            'photo'.tr(),
                            selectedMedia,
                            (value) {
                              setState(() {
                                selectedMedia = "photo".tr();
                              });
                            },
                          ),
                          _buildRadioListTile(
                            'video'.tr(),
                            selectedMedia,
                            (value) async {
                              setState(() {
                                selectedMedia = "video".tr();
                              });
                            },
                          ),
                        ],
                      ),
              ),
        if (selectedMedia == "photo".tr()) _photoSelectionLogic(),
        if (selectedMedia == "video".tr() && generateVideoUrl == "")
          Padding(
            padding: const EdgeInsets.only(top: 10, left: 24, right: 24, bottom: 20),
            child: Text("please_select_a_source_image_from_your_collection_to_help_create_the_video".tr(),
                style: const TextStyle(fontSize: 14),
                textAlign: TextAlign.center),
          ),
        if (selectedMedia == "video".tr() && generateVideoUrl == "")
          _videoSelectionLogic(),
        if ((((selectedMedia == "video".tr() && _selecteGenerateMediaImagesItem != null && generateVideoUrl == "") || selectedMedia != "video".tr())) || selectedMedia == "photo".tr())
          _imageVideoField()
      ],
    );
  }

  Widget discardView() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        TextButton(
            onPressed: () {
              setState(() {
                isDiscardShow = false;
                createdImageObj = null;
                _createdImageController.text = "";
              });
            },
            child: Text(
              "discard".tr(),
              style: const TextStyle(color: Colors.red),
            )),
        TextButton(
            onPressed: () {
              saveImageToGallery(createdImageObj?.generatedImage ?? "");
            },
            child: Text(
              "save_to_photos".tr(),
              style: const TextStyle(color: Colors.blue),
            ))
      ],
    );
  }

  Future<void> saveImageToGallery(String imageUrl) async {
    // Request storage permissions
    PermissionStatus status;
    if (Platform.isIOS) {
      status = await Permission.photos.status;
    } else {
      status = await Permission.storage.status;
    }
    EasyLoading.show(status: 'Loading...'.tr());
    GallerySaver.saveImage(imageUrl).then((bool? success) {
      EasyLoading.dismiss();
      if (success ?? false) {
        showSnackBar(context, 'successfully_saved_photo_to_gallery'.tr());
      } else {
        showSnackBar(context, 'failed_to_save_photo_to_gallery'.tr());
      }
    });

    // if (status.isGranted) {
    //   GallerySaver.saveImage(imageUrl).then((bool? success) {
    //     if (success ?? false) {
    //       showSnackBar(context, 'successfully_saved_photo_to_gallery'.tr());
    //     } else {
    //       showSnackBar(context, 'failed_to_save_photo_to_gallery'.tr());
    //     }
    //   });
    // }
    // else {
    //   // Request storage permissions
    //   if (Platform.isIOS) {
    //     status = await Permission.photosAddOnly.request();
    //   } else {
    //     status = await Permission.storage.request();
    //   }
    //
    //   if (status.isGranted) {
    //     // Call saveImageToGallery again after permission is granted
    //     saveImageToGallery(imageUrl);
    //   } else {
    //     final bool isLightMode =
    //         Theme.of(context).brightness == Brightness.light;
    //     showCupertinoDialog(
    //       context: context,
    //       builder: (context) => CupertinoTheme(
    //         data: CupertinoThemeData(
    //           brightness: isLightMode ? Brightness.light : Brightness.dark,
    //         ),
    //         child: CupertinoAlertDialog(
    //           title: Text(
    //             "storage_access_required".tr(),
    //             style:
    //                 TextStyle(color: isLightMode ? Colors.black : Colors.white),
    //           ),
    //           content: Text(
    //             "please_change_storage_settings_to_save_photos".tr(),
    //             style:
    //                 TextStyle(color: isLightMode ? Colors.black : Colors.white),
    //           ),
    //           actions: [
    //             CupertinoDialogAction(
    //               onPressed: () {
    //                 Navigator.pop(context);
    //               },
    //               child: Text("cancel".tr()),
    //             ),
    //             CupertinoDialogAction(
    //               onPressed: () {
    //                 Navigator.pop(context);
    //                 openAppSettings(); // Opens the app settings
    //               },
    //               child: Text("go_to_settings".tr()),
    //             ),
    //           ],
    //         ),
    //       ),
    //     );
    //   }
    // }
  }

  Widget _photoSelectionLogic() {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          if (!isDiscardShow)
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
              child: Text(
                  "please_provide_a_description_for_the_image_below".tr(),
                  style: const TextStyle(fontSize: 14),
                  textAlign: TextAlign.center),
            ),
          if ((createdImageObj?.generatedImage ?? "") != "")
            GestureDetector(
              onTap: () async {
                setState(() {
                  // bool isSelected =
                  //     selectedUrl.contains(createdImageObj?.generatedImage);
                  bool isSelected =false;
                  //     selectedUrl.contains(_siteImagesItems[index].imageLink);
                  for (var item in selectedUrl) {
                    if (item.selectedMediaId == createdImageObj?.id&&item.selectedMediaType==3) {
                      isSelected = true;
                      break;
                    }
                  }
                  if (isSelected) {
                    selectedUrl.remove(createdImageObj?.generatedImage ?? "");
                  } else {
                    selectedUrl.add(SiteSelectMediaDataItemsEntity(url:createdImageObj?.generatedImage ?? "",selectedMediaId: createdImageObj?.id,selectedMediaType: 3,cVideoId: null));
                  }
                });
              },
              child: Container(
                height: MediaQuery.of(context).size.width * 0.5,
                width: MediaQuery.of(context).size.width * 0.5,
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: Image.network(
                          createdImageObj?.generatedImage ?? "",
                          fit: BoxFit.cover,
                          loadingBuilder: (BuildContext context, Widget child,
                              ImageChunkEvent? loadingProgress) {
                            if (loadingProgress == null) {
                              return child;
                            } else {
                              return Skeletonizer(
                                enabled: true,
                                child: Container(
                                  color: Colors.white,
                                  height: 150,
                                  width: 150,
                                ),
                              );
                            }
                          },
                          errorBuilder: (BuildContext context, Object exception,
                              StackTrace? stackTrace) {
                            return Text('Error'.tr());
                          },
                        )),
                    (selectedUrl.contains(createdImageObj?.generatedImage))
                        ? Positioned(
                            bottom: 5,
                            right: 5,
                            child: SizedBox(
                              width:
                                  30, // Set the width of the Checkbox container
                              height:
                                  30, // Set the height of the Checkbox container

                              // Add a container with a white border around the CircleAvatar
                              child: Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white, // White border color
                                    width: 1, // Border width
                                  ),
                                ),
                                child: CircleAvatar(
                                  radius: 12,
                                  backgroundColor: Colors.blue,
                                  child: Text(
                                    (selectedUrl.indexWhere((checkLink) =>
                                                checkLink ==
                                                createdImageObj
                                                    ?.generatedImage) +
                                            1)
                                        .toString(),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          )
                        : Container(),
                  ],
                ),
              ),
            ),
          if (isDiscardShow)
            TextButton(
              onPressed: () {
                bool isSelected =
                    selectedUrl.any((element)=>element.selectedMediaId==createdImageObj?.id);
                if (isSelected) {
               //   selectedUrl.remove(createdImageObj?.generatedImage);
                  selectedUrl.removeWhere((item)=>item.selectedMediaId==createdImageObj?.id&&item.selectedMediaType==3);
                } else {
                  selectedUrl.add(SiteSelectMediaDataItemsEntity(url:createdImageObj?.generatedImage ?? "",selectedMediaId: createdImageObj?.id,selectedMediaType: 3,cVideoId: null));
                }
                setState(() {});
              },
              child: Text(
                selectedUrl.any((element)=>element.selectedMediaId==createdImageObj?.id)
                    ? 'deselect_this_image'.tr()
                    : 'select_this_image_for_use'.tr(),
                style: const TextStyle(color: Colors.blue),
              ),
            ),
        ],
      ),
    );
  }

  Widget _generatedVideo() {
    return Expanded(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            _videoPlayerController.value.isInitialized
                ? Stack(
                    alignment: Alignment.center,
                    children: [
                      CustomVisibilityDetector(
                        onVisibilityChanged: _onVisibilityChanged,
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            double maxHeight =
                                MediaQuery.of(context).size.width * 0.8;

                            return ConstrainedBox(
                              constraints: BoxConstraints(
                                maxHeight:
                                    maxHeight, // Set the height constraint
                              ),
                              child: AspectRatio(
                                aspectRatio:
                                    _videoPlayerController.value.aspectRatio,
                                child: VideoPlayer(_videoPlayerController),
                              ),
                            );
                          },
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _videoPlayerController.value.isPlaying
                                ? _videoPlayerController.pause()
                                : _videoPlayerController.play();
                          });
                        },
                        child: AnimatedOpacity(
                          opacity: _videoPlayerController.value.isPlaying ? 0.0 : 1.0,
                          duration: const Duration(milliseconds: 300),
                          child: const Icon(
                            Icons.play_arrow,
                            size: 80,
                            color: Colors.blue,
                          ),
                        ),
                      ),
                      if (selectedUrl.any((element)=>element.selectedMediaId==generateVideoId))
                        Positioned(
                          bottom: 7.5,
                          right: 7.5,
                          child: SizedBox(
                            width: 30,
                            height: 30,
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white, // White border color
                                  width: 1, // Border width
                                ),
                              ),
                              child: CircleAvatar(
                                radius: 12,
                                backgroundColor: Colors.blue,
                                child: Text(
                                  (selectedUrl.indexWhere((checkLink) => checkLink.selectedMediaId == generateVideoId) + 1).toString(),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  )
                : const CircularProgressIndicator(),
            const SizedBox(height: 50),
            TextButton(
              onPressed: () {
                bool isSelected = selectedUrl.any((element)=>element.selectedMediaId==generateVideoId);
                if (isSelected) {

                  selectedUrl.removeWhere((item)=>item.selectedMediaId==generateVideoId&&item.selectedMediaType==4);
                } else {
                  selectedUrl.add(SiteSelectMediaDataItemsEntity(url:generateVideoUrl ?? "",selectedMediaId: generateVideoId,selectedMediaType: 4,cVideoId: null));
                //  selectedUrl.add(generateVideoUrl);
                }
                setState(() {});
              },
              child: Text(
                selectedUrl.any((element)=>element.selectedMediaId==generateVideoId&&element.selectedMediaType==4)
                    ? 'deselect_this_video'.tr()
                    : 'select_this_video_for_use'.tr(),
                style: const TextStyle(color: Colors.blue),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _videoSelectionLogic() {
    return Expanded(
      child: GridView.builder(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
        itemCount:
            _siteImagesItems.length, // Total number of images (online + local)
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4, // Number of columns
          crossAxisSpacing: 20, // Space between items horizontally
          mainAxisSpacing: 20, // Space between items vertically
        ),
        itemBuilder: (context, index) {
          bool isSelected = _selecteGenerateMediaImagesItem?.id ==
              _siteImagesItems[index].id;

          return GestureDetector(
            onTap: () async {
              setState(() {
                if (isSelected) {
                  _selecteGenerateMediaImagesItem = null;
                } else {
                  _selecteGenerateMediaImagesItem = _siteImagesItems[index];
                }
              });
            },
            child: Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ClipRRect(
                      borderRadius: BorderRadius.circular(0),
                      child: Image.network(
                        _siteImagesItems[index].imageLink ?? "",
                        fit: BoxFit.cover,
                        loadingBuilder: (BuildContext context, Widget child,
                            ImageChunkEvent? loadingProgress) {
                          if (loadingProgress == null) {
                            return child;
                          } else {
                            return Skeletonizer(
                              enabled: true,
                              child: Container(
                                color: Colors.white,
                                height: 150,
                                width: 150,
                              ),
                            );
                          }
                        },
                        errorBuilder: (BuildContext context, Object exception,
                            StackTrace? stackTrace) {
                          return const Text('Error');
                        },
                      )),
                  (_selecteGenerateMediaImagesItem?.id ==
                          _siteImagesItems[index].id)
                      ? Positioned(
                          bottom: 5,
                          right: 5,
                          child: Container(
                            width: 25, // Set container width
                            height: 25, // Set container height
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.blue, // Outer white border
                                width: 2, // Outer border width
                              ),
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white, // Inner blue border
                                  width: 3, // Inner border width
                                ),
                              ),
                              child: const CircleAvatar(
                                radius: 12,
                                backgroundColor: Colors
                                    .blue, // Background color inside the avatar
                              ),
                            ),
                          ),
                        )
                      : Container(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  deletePopUp(int index) {
    return showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text("Unselect Item"),
        content: Text("Are you sure you want to Unselect this item?"),
        actions: <Widget>[
          CupertinoDialogAction(
            child: Text('cancel'.tr()),
            onPressed: () => Navigator.of(context).pop(),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () {

              Navigator.of(context).pop();
              deleteTmoSitePhoto(index);
            },
            child: Text("Unselect"),
          ),
        ],
      ),
    );
  }

  void deleteTmoSitePhoto(int index) {
    print("Index --- $index   -- selectedUrl.length ${selectedUrl.length}");

    var selectedData = selectedUrl[index];
    int photoId = 0;

    final images = context.read<SiteSelectMediaBloc>()
        .paramsObj
        ?.organizationCollectionImages ?? [];

    for (var imageItem in images) {
      if (selectedData.selectedMediaType == 1 &&
          selectedData.selectedMediaId == imageItem.organizationTmoSitePhotoId) {
        photoId = imageItem.id ?? 0;
        break;
      } else if (selectedData.selectedMediaType == 2 &&
          selectedData.selectedMediaId == imageItem.objectImageId) {
        photoId = imageItem.id ?? 0;
        break;
      } else if (selectedData.selectedMediaType == 3 &&
          selectedData.selectedMediaId == imageItem.generatedId) {
        photoId = imageItem.id ?? 0;
        break;
      } else if (selectedData.selectedMediaType == 4 &&
          selectedData.selectedMediaId == imageItem.videoId) {
        photoId = imageItem.id ?? 0;
        break;
      }
      else if (selectedData.selectedMediaType == 5 &&
          selectedData.selectedMediaId == imageItem.organizationTmoSitePhotoId) {
        photoId = imageItem.id ?? 0;
        break;
      }
    }

    if (photoId > 0) {
      // Found on server → delete from server list
      final serverSavePhotoIndex = images.indexWhere((test) => test.id == photoId);

      if (serverSavePhotoIndex != -1 && images.length > 1) {
        context.read<SiteSelectMediaBloc>().add(
            DeleteTmoSiteSavedPhotoEvent(serverSavePhotoIndex, photoId)
        );
      }
    } else {
      // Not found → delete local
      print("Deleting locally — index: $index");
      if (selectedUrl.isNotEmpty) {
        selectedUrl.removeAt(index);
        setState(() {}); // Refresh UI
      }
    }
  }

  void _onVisibilityChanged(bool isVisible) {
    if (isVisible) {
      _videoPlayerController.pause();
    } else {
      _videoPlayerController.pause();
    }
    setState(() {});
  }

  setEditData() {
    var paramsObj = context.read<SiteSelectMediaBloc>().paramsObj;
    isEditMode = paramsObj?.id != null;
    selectedUrl.clear();
    for (var i = 0; i < (paramsObj?.organizationCollectionImages?.length ?? 0); i++) {
      final currentImage = paramsObj?.organizationCollectionImages?[i];
      final imageSource = currentImage?.imageSource ?? 0;
       print("Image type -- $i $imageSource");
      print("currentImage -- $i ${currentImage?.toJson().toString()}");

      // Regular photos and 3D objects
      if (imageSource == 1 ) {
        if (currentImage?.organizationTmoSitePhotoId != null) {
          final mediaItem = SiteSelectMediaDataItemsEntity(
              url: currentImage?.imageLink ?? "",
              selectedMediaId: currentImage!.organizationTmoSitePhotoId,
              selectedMediaType: imageSource,
              cVideoId: null
          );
          print("mediaItem-->${mediaItem.toJson().toString()}");
          selectedUrl.add(mediaItem);
        }
      }else if(imageSource == 2){
        final mediaItem = SiteSelectMediaDataItemsEntity(
            url: currentImage?.imageLink ?? "",
            selectedMediaId: currentImage!.objectImageId,
            selectedMediaType: imageSource,
            cVideoId: null
        );
        print("mediaItem-->${mediaItem.toJson().toString()}");
        selectedUrl.add(mediaItem);
      }
      // AI Generated images
      else if (imageSource == 3) {
        if (currentImage?.generatedId != null) {
          createdImageObj = GenerateImageSiteSelectMediaData(
              id: currentImage!.generatedId!,
              generatedImage: currentImage.imageLink,
          );
          final mediaItem = SiteSelectMediaDataItemsEntity(
              url: currentImage.imageLink ?? "",
              selectedMediaId: currentImage.generatedId,
              selectedMediaType: imageSource,
              cVideoId: null
          );
          print("mediaItem-->${mediaItem.toJson().toString()}");
          selectedUrl.add(mediaItem);
        }
      } else if (imageSource == 4) {
        if (currentImage?.videoId != null) {
          generateVideoUrl = currentImage!.videoLink ?? "";
          generateVideoId = currentImage.videoId!;

          final mediaItem = SiteSelectMediaDataItemsEntity(
            url: generateVideoUrl,
            selectedMediaId: currentImage.videoId!,
            selectedMediaType: imageSource,
            cVideoId: null
            // thumbnailUrl: currentImage.imageLink,
          );
          selectedUrl.add(mediaItem);
        }
      }else if(imageSource == 5){
        // Find the corresponding video item
        print("Video item List length---${_siteVideosItems.length}");
        var videoItem = _siteVideosItems.firstWhere(
              (video) => video.id == currentImage?.organizationTmoSitePhotoId,
          orElse: () => OrganizationSiteVideosData(),
        );
        print("hhh--  ${videoItem.id}  site photo id ${currentImage?.organizationTmoSitePhotoId}");

        if (videoItem.id != null) {
          print("gsggsgssg  ${videoItem.id}  site photo id ${currentImage?.organizationTmoSitePhotoId}");
          final mediaItem = SiteSelectMediaDataItemsEntity(
              url: currentImage?.videoLink ?? "",
              selectedMediaId: currentImage!.organizationTmoSitePhotoId,
              selectedMediaType: imageSource,
              cVideoId: currentImage.videoId,
              thumbnailUrl: videoItem.videoThumbnail!
          );
          selectedUrl.add(mediaItem);
        }
      }


    }
    setState(() {});
  }

  Widget customHeader() {
    return SizedBox(
      height: 54,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Back Button (Left aligned)
          Align(
            alignment: Alignment.centerLeft,
            child: SizedBox(
              width: 90,
              child: TextButton(
                onPressed: () {
                  context.pop();
                },
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(width: 2),
                    Text(
                      'cancel'.tr(),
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
          ),

          // Center Title (Always perfectly centered)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 90),
            child: Text(
              isEditMode
                  ? "${'edit'.tr()} ${context.read<SiteSelectMediaBloc>().siteName}"
                  : context.read<SiteSelectMediaBloc>().siteName,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              textAlign: TextAlign.center,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }


// Helper method for RadioListTile
  Widget _buildRadioListTile(
      String title, String groupValue, ValueChanged<String?>? onChanged) {
    return GestureDetector(
      onTap: () {
        onChanged?.call(title);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Radio<String>(
              visualDensity: const VisualDensity(
                  horizontal: VisualDensity.minimumDensity,
                  vertical: VisualDensity.minimumDensity),
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              value: title,
              groupValue: groupValue,
              onChanged: onChanged,
              activeColor: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(fontSize: 16)
                  .color, // Allow changing directly
            ),
            const SizedBox(width: 30),
            Expanded(
              child: Text(
                title,
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(fontSize: 17),
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _imageVideoField() {
    return Container(
      height: 58,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: TextField(
        controller: _createdImageController,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(fontSize: 17),
        onChanged: (value) {},
        onTapOutside: (PointerDownEvent event) {
          FocusManager.instance.primaryFocus?.unfocus();
        },
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.all(15),
          hintText: (selectedMedia == 'photo'.tr())
              ? 'describe_the_image'.tr()
              : 'describe_a_scene'.tr(),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25.0),
          ),
          suffixIcon: GestureDetector(
              onTap: () {
                FocusManager.instance.primaryFocus?.unfocus();
                bool isSelected = selectedUrl.any((element)=>createdImageObj?.id==element.selectedMediaId);
                if (isSelected) {
                  selectedUrl.removeWhere((element)=>createdImageObj?.id ==element.selectedMediaId&&element.selectedMediaType==3);
                }
                if (selectedMedia == 'photo'.tr()) {
                  context.read<SiteSelectMediaBloc>().add(
                      CreateSiteSelectMediaEvent(CreateSiteSelectMediaParams(
                          prompt: _createdImageController.text)));
                } else {
                  context.read<SiteSelectMediaBloc>().add(
                      GenerateImageVideoMediaEvent(
                          GenerateImageVideoSelectMediaParams(
                              promptText: _createdImageController.text,
                              promptImage: _selecteGenerateMediaImagesItem?.imageLink ?? "",
                              collectionImageId: _selecteGenerateMediaImagesItem!.id!)));
                }
              }, // Disable if loading
              child: Container(
                margin: const EdgeInsets.all(8),
                width: 36, // Increased width for better fit
                height: 36, // Increased height for better fit
                decoration: const BoxDecoration(
                  color: Colors.blue,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: isCreatedImageLoading
                      ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      color: Colors.white, // Loader color
                      strokeWidth: 2, // Adjust stroke width if needed
                    ),
                  )
                      : const Icon(
                    Icons.send,
                    size: 18,
                    color: Colors.white,
                  ),
                ),
              )),
        ),
      ),
    );
  }
//   Widget objectGridView(BuildContext context) {
//     return Expanded(
//       child: GridView.builder(
//         padding: const EdgeInsets.fromLTRB(20, 15, 20, 0),
//         itemCount: _siteObjectsItems.length,
//         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 2,
//           crossAxisSpacing: 20,
//           mainAxisSpacing: 20,
//         ),
//         itemBuilder: (context, index) {
//           bool isSelected = selectedUrl.any((item) =>
//           item.selectedMediaId == _siteObjectsItems[index].id &&
//               item.selectedMediaType == 2);
//
//           return Column(
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: [
//               Expanded(
//                 child: GestureDetector(
//                   onTap: () {
//                     // Optional: You can keep this for tapping the main area
//                     _handleObjectSelection(index, isSelected);
//                   },
//                   child: Container(
//                     decoration: BoxDecoration(
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.2),
//                           spreadRadius: 2,
//                           blurRadius: 5,
//                           offset: const Offset(0, 3),
//                         ),
//                       ],
//                     ),
//                     child: Stack(
//                       fit: StackFit.expand,
//                       children: [
//                         ClipRRect(
//                           borderRadius: BorderRadius.circular(12),
//                           child: ModelViewerWidget(
//                               modelUrl: _siteObjectsItems[index].imageLink ?? ""
//                           ),
//                         ),
//                         if (isSelected)
//                           Positioned(
//                             bottom: 5,
//                             right: 5,
//                             child: SizedBox(
//                               width: 30,
//                               height: 30,
//                               child: Container(
//                                 decoration: BoxDecoration(
//                                   shape: BoxShape.circle,
//                                   border: Border.all(
//                                     color: Colors.white,
//                                     width: 1,
//                                   ),
//                                 ),
//                                 child: CircleAvatar(
//                                   radius: 12,
//                                   backgroundColor: Colors.blue,
//                                   child: Text(
//                                     (selectedUrl.indexWhere((checkLink) =>
//                                     checkLink.selectedMediaId == _siteObjectsItems[index].id &&
//                                         checkLink.selectedMediaType == 2) + 1)
//                                         .toString(),
//                                     style: const TextStyle(
//                                       color: Colors.white,
//                                       fontSize: 16,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 10),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Checkbox(
//                     value: isSelected,
//                     onChanged: (bool? value) {
//                       _handleObjectSelection(index, isSelected);
//                     },
//                   ),
//                   Text('select'.tr()),
//                 ],
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }
//
// // Helper method to handle selection logic
//   void _handleObjectSelection(int index, bool isCurrentlySelected) {
//     if (isCurrentlySelected) {
//       final selectedIndex = selectedUrl.indexWhere((item) =>
//       _siteObjectsItems[index].id == item.selectedMediaId &&
//           item.selectedMediaType == 2);
//       if (selectedIndex != -1) {
//         deletePopUp(selectedIndex);
//       }
//     } else {
//       setState(() {
//         selectedUrl.add(SiteSelectMediaDataItemsEntity(
//             url: _siteObjectsItems[index].imageLink ?? "",
//             selectedMediaId: _siteObjectsItems[index].id,
//             selectedMediaType: 2,
//             cVideoId: null
//         ));
//       });
//     }
//   }
  Widget objectGridView(BuildContext context) {
    return Expanded(
      child: GridView.builder(
        padding: const EdgeInsets.fromLTRB(20, 15, 20, 0),
        itemCount: _siteObjectsItems.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // Number of columns
          crossAxisSpacing: 20, // Space between items horizontally
          mainAxisSpacing: 20, // Space between items vertically
        ),
        itemBuilder: (context, index) {
          bool isSelected = false;
          for (var item in selectedUrl) {
            if (item.selectedMediaId == _siteObjectsItems[index].id && item.selectedMediaType == 2) {
              isSelected = true;
              break;
            }
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: ModelViewerWidget(
                      modelUrl: _siteObjectsItems[index].imageLink ?? ""),
                ),
              ),
              const SizedBox(height: 10),
              GestureDetector(
                onTap: () {
                  _handleObjectSelection(index, isSelected);
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Checkbox(
                      value: isSelected,
                      onChanged: (bool? value) {
                        _handleObjectSelection(index, isSelected);
                      },
                    ),
                    Text('select'.tr()),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

// Helper method to handle selection logic with delete confirmation
  void _handleObjectSelection(int index, bool isCurrentlySelected) {
    if (isCurrentlySelected) {
      // Find the index in selectedUrl array
      final selectedIndex = selectedUrl.indexWhere((item) =>
      _siteObjectsItems[index].id == item.selectedMediaId &&
          item.selectedMediaType == 2);

      if (selectedIndex != -1) {
        // Show delete confirmation popup
        deletePopUp(selectedIndex);
      }
    } else {
      // Add to selection
      setState(() {
        selectedUrl.add(SiteSelectMediaDataItemsEntity(
            url: _siteObjectsItems[index].imageLink ?? "",
            selectedMediaId: _siteObjectsItems[index].id,
            selectedMediaType: 2,
            cVideoId: null
        ));
      });
    }
  }}
