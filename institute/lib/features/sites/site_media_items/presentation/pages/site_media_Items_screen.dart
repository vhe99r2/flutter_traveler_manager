import 'package:dartz/dartz_unsafe.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/CreateSiteParams.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/presentation/pages/site_edit_image_details_screen.dart';
import 'package:tmo_institution/features/sites/site_media_items/presentation/bloc/site_mediaI_tems_state.dart';
import 'package:tmo_institution/features/sites/site_media_items/presentation/bloc/site_media_Items_bloc.dart';
import 'package:tmo_institution/features/sites/site_media_items/presentation/bloc/site_media_Items_event.dart';
import 'package:tmo_institution/features/sites/site_message/presentation/pages/site_message_screen.dart';
import 'package:tmo_institution/widgets/collection/model_viewer_widget.dart';
import 'package:tmo_institution/widgets/common_class.dart';

import 'package:tmo_institution/widgets/site_create/site_create_bottom_dot.dart';

import '../../../../../core/error/failures.dart';
import '../../../../../core/util/show_snackbar.dart';

class SiteMediaItemsViewScreen extends StatefulWidget {
  static const String name = "SiteMediaItemsView";

  const SiteMediaItemsViewScreen({super.key});

  @override
  _SiteMediaItemsViewScreenState createState() =>
      _SiteMediaItemsViewScreenState();
}

class _SiteMediaItemsViewScreenState extends State<SiteMediaItemsViewScreen> {
  final _formKey = GlobalKey<FormState>();
  bool isEditMode = false;
  final String _location = 'indoors'.tr();
  final String _access = 'this_organization'.tr();

  final TextEditingController _siteNameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<SiteMediaItemsBloc>().siteName =
        context.read<SiteMediaItemsBloc>().paramsObj?.photoAlbumName ?? "";
    context.read<SiteMediaItemsBloc>().collectionItemList = context
            .read<SiteMediaItemsBloc>()
            .paramsObj
            ?.organizationCollectionImages ??
        [];
    setEditData();
  }

  @override
  void dispose() {
    // context.read<SiteMediaItemsViewBloc>().close(); // Dispose of the Bloc here
    EasyLoading.dismiss();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SiteMediaItemsBloc, SiteMediaItemsState>(
      builder: (context, state) {
        print("State--->>");
        if (state is SiteMediaItemsPopupLoading) {
          // Show a loading indicator
          EasyLoading.show(status: 'Loading...'.tr());
        } else if (state is GetSiteMediaItemsDataSuccess) {}
        return Scaffold(
          body: SafeArea(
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
                      const SizedBox(height: 5),
                      Center(
                        child: Text(
                            "hold_then_drag_media_items_to_rearrange_tap_media_items_to_add_titles_text_and_audio"
                                .tr(),
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(fontSize: 13),
                            textAlign: TextAlign.center),
                      ),
                      const SizedBox(height: 25),
                      Expanded(
                        child: ReorderableListView.builder(
                          itemCount: context
                              .read<SiteMediaItemsBloc>()
                              .collectionItemList
                              .length,
                          onReorder: (int oldIndex, int newIndex) {
                            setState(() {
                              if (newIndex > oldIndex) {
                                newIndex -= 1;
                              }
                              final item = context
                                  .read<SiteMediaItemsBloc>()
                                  .collectionItemList
                                  .removeAt(oldIndex);

                              context
                                  .read<SiteMediaItemsBloc>()
                                  .collectionItemList
                                  .insert(newIndex, item);
                              print("reorder index--->$newIndex---->$oldIndex");

                            });
                          },
                          itemBuilder: (context1, index) {
                            final item = context.read<SiteMediaItemsBloc>().collectionItemList[index];
                            String imageUrl = (item.thumbnail != null && item.thumbnail!.isNotEmpty) ? item.thumbnail! : (item.imageLink ?? '');
                            print("item thumbnail : ${item.thumbnail}");
                            print("item: ${item.toJson()}");
                            print("imageUrl   ${item.imageLink}");
                            String imageName = context.read<SiteMediaItemsBloc>().collectionItemList[index].imageTitle ?? "";
                            String videoUrl = context.read<SiteMediaItemsBloc>().collectionItemList[index].videoLink ?? "";

                            return Column(
                              key: ValueKey(context.read<SiteMediaItemsBloc>().collectionItemList[index]), // Provide a unique key for reordering
                              children: [
                                GestureDetector(
                                  onTap: () async {
                                    _deleteEditItemSheet(context1, index);
                                  },
                                  child: Container(
                                    color: CommonClass.getColorForIndex(context, 0),
                                    padding: const EdgeInsets.fromLTRB(25, 16, 25, 16),
                                    child: Row(
                                      children: [
                                        ClipRRect(
                                          child: _isGlbFile(imageUrl)
                                              ? SizedBox(
                                                  width: 50,
                                                  height: 50,
                                                  child: ModelViewerWidget(
                                                      modelUrl: imageUrl),
                                                )
                                              : Image.network(
                                                  imageUrl,
                                                  fit: BoxFit.cover,
                                                  width: 50,
                                                  height: 50,
                                                  errorBuilder: (BuildContext
                                                          context,
                                                      Object exception,
                                                      StackTrace? stackTrace) {
                                                    return Text('Error'.tr());
                                                  },
                                                ),
                                        ),
                                        const SizedBox(width: 20),
                                        Expanded(
                                          child: Text(
                                            imageName,
                                            style: Theme.of(context).textTheme.labelLarge,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Container(height: 2, color: Colors.transparent)
                              ],
                            );
                          },
                        ),
                      ),
                      SiteBottomDot(
                          currentIndex: 2,
                          totalCount: 6,
                          onBack: () {
                            context.pop(context.read<SiteMediaItemsBloc>().paramsObj);
                          },
                          onNext: () async {
                            final organizationCollectionImages = context.read<SiteMediaItemsBloc>().paramsObj?.organizationCollectionImages;
                            final isOutdoorLocation = context.read<SiteMediaItemsBloc>().paramsObj?.albumLocation == 0;
                            if (organizationCollectionImages == null || organizationCollectionImages.isEmpty) {
                              showSnackBar(context, 'no_images_found_for_the_site'.tr());
                              return;
                            }
                            bool hasMainImage = organizationCollectionImages.any((item) =>
                            item.isTitleImage == true &&
                                item.imageSource != 4 &&
                                item.imageSource != 5);

                            // If no main image is selected, show popup
                            if (!hasMainImage) {
                              _showMainImageRequiredPopup(context);
                              return;
                            }
                            for (var i = 0; i < organizationCollectionImages.length; i++) {
                              if ((organizationCollectionImages[i].imageTitle ?? "") == "" ||
                                  (organizationCollectionImages[i].description ?? "") == "" ||
                                  (organizationCollectionImages[i].people ?? "") == "" ||
                                  (organizationCollectionImages[i].location ?? "") == "" ||
                                  (organizationCollectionImages[i].objects ?? "") == "" ||
                                  (organizationCollectionImages[i].themes ?? "") == "") {
                                _showRequiredFieldsPopup(context, organizationCollectionImages[i].imageTitle ?? "");
                                return;
                              }
                              if (isOutdoorLocation &&
                                  (organizationCollectionImages[i].imageLatitude == null ||
                                      organizationCollectionImages[i].imageLatitude!.isEmpty ||
                                      organizationCollectionImages[i].imageLongitude == null ||
                                      organizationCollectionImages[i].imageLongitude!.isEmpty)) {
                                _showLocationRequiredPopup(context, organizationCollectionImages[i].imageTitle ?? "");
                                return;
                              }
                              organizationCollectionImages[i].imageOrder=i+1;
                            }

                            // // Check if all isTitleImage values are false
                            // bool isNoTitleImageSelected =organizationCollectionImages.every(
                            //         (item) => item.isTitleImage == false);
                            //
                            // // If all are false, set the first item's isTitleImage to true
                            // if (isNoTitleImageSelected && organizationCollectionImages.isNotEmpty) {
                            //   organizationCollectionImages[0].isTitleImage = true;
                            // }


                            // context.pushNamed(SiteMessageViewScreen.name,
                            //     extra: context
                            //         .read<SiteMediaItemsBloc>()
                            //         .paramsObj);

                            var data = await context.pushNamed(
                              SiteMessageViewScreen.name,
                              extra: context.read<SiteMediaItemsBloc>().paramsObj,
                            );

                            if (data != null) {
                              context.read<SiteMediaItemsBloc>().paramsObj = data as CreateSiteParams;
                            }
                          }),
                    ])),
          ),
        );
      },
      listener: (context, state) {
        if (state is SiteMediaItemsUpdateDataSuccess) {
          EasyLoading.dismiss();
          context.pop("Created");
        } else if(state is DeleteTmoSitePhotoSuccess){
          EasyLoading.dismiss();
          context
              .read<SiteMediaItemsBloc>()
              .paramsObj
              ?.organizationCollectionImages
              ?.removeAt(state.index);
          setState(() {
          });
        } else if (state is SiteMediaItemsPopupFailure) {
          EasyLoading.dismiss();
          print("State--->> ${state.failure.props.first}");
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
            //EasyLoading.showError(state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBar(context, "error_message_no_internet_available".tr());
          }
        } else if (state is SiteMediaItemsPopupSuccess) {
          EasyLoading.dismiss();
          // Hide the loading indicator and show success message
          context.pop("Created");
        }
      },
    );
  }
  void _showMainImageRequiredPopup(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text('main_image_required'.tr()),
        content: Text('please_select_a_main_image_for_the_site_videos_cannot_be_set_as_main_image'.tr()),
        actions: <Widget>[
          CupertinoDialogAction(
            child: Text('OK'.tr()),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
  void _showLocationRequiredPopup(BuildContext context, String titleName) {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text('location_required'.tr()),
        content: Text('All outdoor media items must have a location set before proceeding. Please edit "$titleName" to set a location.'.tr()),
        actions: <Widget>[
          CupertinoDialogAction(
            child: Text('text_ok'.tr()),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
  void _showRequiredFieldsPopup(BuildContext context, String titleName) {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text('edit_media_items'.tr()),
        content: Text('all_media_items_must_be_edited_before_proceeding'.tr()),
        actions: <Widget>[
          CupertinoDialogAction(
            child: Text('text_ok'.tr()),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }

  Widget customHeader() {
    return SizedBox(
      height: 54,
      child: Stack(
        alignment: Alignment.center,
        children: [

          /// Back Button (Left)
          Align(
            alignment: Alignment.centerLeft,
            child: SizedBox(
              width: 80,
              child: TextButton(
                onPressed: () {
                  context.pop();
                },
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.arrow_back_ios,
                      color: Colors.blue,
                      size: 18,
                    ),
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
          ),

          /// Center Title (Always perfectly centered)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 90),
            child: Text(
              isEditMode
                  ? "${"edit".tr()} ${context.read<SiteMediaItemsBloc>().siteName}"
                  : context.read<SiteMediaItemsBloc>().siteName,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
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

  void _deleteEditItemSheet(BuildContext context1, int index) {
    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) => CupertinoActionSheet(
        title: Text('selected_site_options'.tr()),
        // Title of the action sheet
        actions: <CupertinoActionSheetAction>[
          CupertinoActionSheetAction(
            onPressed: () async {
              // Handle edit action
              var passData = [
                context1.read<SiteMediaItemsBloc>().paramsObj,
                index
              ];
              Navigator.pop(context);
              var callBackData = await context.pushNamed(
                  SiteEditImageDetailsViewScreen.name,
                  extra: passData);
              if (callBackData is CreateSiteParams) {
                context1.read<SiteMediaItemsBloc>().paramsObj = callBackData;
                setState(() {});
              }
            },
            child: Text('edit'.tr()),
          ),
          CupertinoActionSheetAction(
            onPressed: () {
              // Handle delete action
              Navigator.pop(context);
              deletePopUp(index, context1);
              print("Delete clicked");
            },
            isDestructiveAction: true, // Makes the button red
            child: Text('delete'.tr()),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () {
            // Handle cancel action
            Navigator.pop(context);
            print("Cancel clicked");
          },
          child: Text('cancel'.tr()),
        ),
      ),
    );
  }

  deletePopUp(int index, BuildContext context1) {
    return showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text('delete_item_heading'.tr()),
        content: Text('delete_item_description'.tr()),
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
            child: Text('delete'.tr()),
          ),
        ],
      ),
    );
  }

  void deleteTmoSitePhoto(int index){
    final int? photoId = context
        .read<SiteMediaItemsBloc>()
        .paramsObj
        ?.organizationCollectionImages?[index]
        .id;

    print("photoId--->$photoId");
    if(photoId!=null){
      context.read<SiteMediaItemsBloc>().add(DeleteTmoSitePhotoByIdEvent(index));
    }else{
      context
          .read<SiteMediaItemsBloc>()
          .paramsObj
          ?.organizationCollectionImages
          ?.removeAt(index);
      setState(() {

      });
    }




  }



  bool _isGlbFile(String url) {
    try {
      final uri = Uri.parse(url);
      print("url -->$url");
      final path = uri.path;
      return path.toLowerCase().endsWith('.glb');
    } catch (e) {
      return false;
    }
  }




  setEditData() {
    var paramsObj = context.read<SiteMediaItemsBloc>().paramsObj;
    isEditMode = paramsObj?.id != null;
  }
}
