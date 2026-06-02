import 'dart:convert';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo_institution/core/constant/images.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/features/explore/data/models/tmo_site_near_by_items.dart';
import 'package:tmo_institution/features/sites/siteMapPreview/presentation/pages/site_map_preview_screen.dart';
import 'package:tmo_institution/features/sites/site_item/data/models/TmoSiteDataItems.dart';
import 'package:tmo_institution/widgets/collection/model_viewer_widget.dart';

import '../../../../direction/presentation/pages/directions_screen.dart';
import '../../../../sitePreview/presentation/pages/site_preview_details.dart';

// class SiteMapPreviewModal extends StatefulWidget {
//   final TmoSiteDataItems data;
//   final LatLng? latlng;
//   final Function() onClosePress;
//   const SiteMapPreviewModal(
//       {super.key, required this.data, this.latlng, required this.onClosePress});
//
//   @override
//   State<SiteMapPreviewModal> createState() => _SiteMapPreviewModalState();
// }
//
// class _SiteMapPreviewModalState extends State<SiteMapPreviewModal> {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 4),
//       decoration: BoxDecoration(
//         color: Colors.white, // Background color of the container
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           8.heightBox,
//           Align(
//             alignment: Alignment.topLeft,
//             child: Padding(
//               padding: const EdgeInsets.only(right: 8.0),
//               child: TextButton(
//                   onPressed: () {
//                     // context.pop();
//                     // Navigator.of(context).pop();
//                     widget.onClosePress();
//                   },
//                   child: Text("Cancel",
//                       style: Theme.of(context).textTheme.bodySmall!.copyWith(
//                             fontWeight: FontWeight.w900,
//                             color: Colors.blue.shade800,
//                           ))),
//             ),
//           ),
//           12.heightBox,
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     SizedBox(
//                       width: 120,
//                       height: 100,
//                       child: Stack(
//                         alignment: Alignment.center,
//                         children: [
//                           (widget.data.mainImage ?? "Error").endsWith('.glb')
//                               ? ModelViewerWidget(
//                                   modelUrl: (widget.data.mainImage ?? "Error"))
//                               : Container(
//                                   width: 120,
//                                   height: 100,
//                                   decoration: BoxDecoration(
//                                     color: Colors.transparent,
//                                     borderRadius: BorderRadius.circular(8),
//                                     image: DecorationImage(
//                                       image: NetworkImage(
//                                           widget.data.mainImage ?? ""),
//                                       fit: BoxFit.cover,
//                                     ),
//                                   ),
//                                 ),
//                         ],
//                       ),
//                     ),
//                     const SizedBox(width: 16),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             '${widget.data.photoAlbumName}',
//                             style: Theme.of(context)
//                                 .textTheme
//                                 .displaySmall
//                                 ?.copyWith(color: Colors.black, fontSize: 20),
//                           ),
//                           Text(
//                             '${widget.data.albumLocation}',
//                             style: const TextStyle(
//                               color: Colors.grey,
//                             ),
//                           ),
//                           const Text(
//                             '0.2 km',
//                             style: TextStyle(
//                               color: Colors.grey,
//                             ),
//                           ),
//                           16.heightBox,
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.start,
//                             children: [
//                               // ImageIcon(
//                               //   AssetImage(kQrbar),
//                               // ),
//                               // SizedBox(
//                               //   width: 10,
//                               // ),
//                               SvgPicture.asset(kAudioFile, color: Colors.grey),
//                               const SizedBox(
//                                 width: 10,
//                               ),
//                               // Icon(Icons.list, color: Colors.black),
//                               SvgPicture.asset(kDocFile, color: Colors.grey),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//                 20.heightBox,
//                 TextButton(
//                   onPressed: () {
//                     var oldData = widget.data;
//                     var data = TmoSiteNearByItems(
//                         tmoSiteId: oldData.tmoSiteId,
//                         photoAlbumName: oldData.photoAlbumName,
//                         albumLocation:oldData.albumLocation ,
//                         organizationViewer: oldData.organizationViewer,
//                         organizationSubcollectionId:
//                             oldData.organizationSubcollectionId,
//                         individualUserPrice: oldData.individualUserPrice,
//                         createdBy: oldData.createdBy,
//                         createdByUser: oldData.createdAt,
//                         organizationDetailId: oldData.organizationDetailId,
//                         latitude: oldData.latitude,
//                         longitude: oldData.longitude,
//                         imageId: oldData.imageCount,
//                         imageLink: oldData.mainImage,
//                         audioLink: oldData.audioLink,
//                         isTitleImage: oldData.isTitleImage,
//                         imageLatitude: oldData.outdoorLatitude,
//                         imageLongitude: oldData.outdoorLongitude);
//
//                     context.pushNamed(DirectionsScreen.name,
//                         extra: data,
//                         pathParameters: {
//                           "lat": (widget.latlng?.latitude).toString(),
//                           "lng": (widget.latlng?.longitude).toString(),
//                         });
//                   },
//                   style: TextButton.styleFrom(
//                     backgroundColor: Colors.blue,
//                     minimumSize:
//                         const Size(double.infinity, 50), // Same size as before
//                     shape: RoundedRectangleBorder(
//                       borderRadius:
//                           BorderRadius.circular(10), // Set corner radius here
//                     ),
//                   ),
//                   child: Text(
//                     'Direction to this Time Site',
//                     style: Theme.of(context)
//                         .textTheme
//                         .bodySmall!
//                         .copyWith(color: Colors.white),
//                   ),
//                 ),
//                 8.heightBox,
//                 TextButton(
//                   onPressed: () {
//                     context.pop();
//
//                     // context.pop(SiteMapPreviewsScreen.name);
//                     //  context.pushNamed("CreateSitePreview",
//                     //      queryParameters: {
//                     //        'id': widget.data.tmoSiteId.toString()
//                     //      }).then((onValue){
//                     //  });
//
//                     context.pushNamed("CreateSitePreview", queryParameters: {
//                       'id': widget.data.tmoSiteId.toString(),
//                     });
//                   },
//                   style: TextButton.styleFrom(
//                     backgroundColor: Colors.green.shade500,
//                     minimumSize:
//                         const Size(double.infinity, 50), // Same size as before
//                     shape: RoundedRectangleBorder(
//                       borderRadius:
//                           BorderRadius.circular(10), // Set corner radius here
//                     ),
//                   ),
//                   child: Text(
//                     'btn_begin_this_time_site'.tr(),
//                     style: Theme.of(context)
//                         .textTheme
//                         .bodySmall!
//                         .copyWith(color: Colors.white),
//                   ),
//                 ),
//                 50.heightBox,
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


class SiteMapPreviewModal extends StatefulWidget {
  final TmoSiteDataItems data;
  final LatLng? latlng;
  final Function() onClosePress;

  const SiteMapPreviewModal({
    super.key,
    required this.data,
    this.latlng,
    required this.onClosePress,
  });

  @override
  State<SiteMapPreviewModal> createState() => _SiteMapPreviewModalState();
}

class _SiteMapPreviewModalState extends State<SiteMapPreviewModal> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: TextButton(
              onPressed: widget.onClosePress,
              child: Text(
                "Cancel",
                style: theme.textTheme.bodySmall!.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colorScheme.primary,
                ),
              ),
            ),
          ),
          12.heightBox,
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              children: [
                Row(
                  children: [
                    SizedBox(
                      width: 120,
                      height: 100,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: (widget.data.mainImage ?? "Error").endsWith('.glb')
                            ? ModelViewerWidget(modelUrl: widget.data.mainImage ?? "")
                            : Image.network(
                          widget.data.mainImage ?? "",
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(color: Colors.grey.shade300),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${widget.data.photoAlbumName}',
                              style: Theme.of(context).textTheme.displaySmall
                                ?.copyWith(fontSize: 20),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            widget.data.organizationName??"",
                            style: theme.textTheme.labelMedium,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            widget.data.distance ?? '0.5',
                            style: theme.textTheme.labelMedium,
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              SvgPicture.asset(
                                kAudioFile,
                                color: theme.hintColor,
                                height: 20,
                                width: 20,
                              ),
                              const SizedBox(width: 12),
                              SvgPicture.asset(
                                kDocFile,
                                color: theme.hintColor,
                                height: 20,
                                width: 20,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: TextButton(
                    onPressed: () {
                      final oldData = widget.data;
                      final data = TmoSiteNearByItems(
                        tmoSiteId: oldData.tmoSiteId,
                        photoAlbumName: oldData.photoAlbumName,
                        albumLocation: oldData.albumLocation,
                        organizationViewer: oldData.organizationViewer,
                        organizationSubcollectionId: oldData.organizationSubcollectionId,
                        individualUserPrice: oldData.individualUserPrice,
                        createdBy: oldData.createdBy,
                        createdByUser: oldData.createdAt,
                        organizationDetailId: oldData.organizationDetailId,
                        latitude: oldData.latitude,
                        longitude: oldData.longitude,
                        imageId: oldData.imageCount,
                        imageLink: oldData.mainImage,
                        audioLink: oldData.audioLink,
                        isTitleImage: oldData.isTitleImage,
                        imageLatitude: oldData.outdoorLatitude,
                        imageLongitude: oldData.outdoorLongitude,
                      );

                      context.pushNamed(
                        DirectionsScreen.name,
                        extra: data,
                        pathParameters: {
                          "lat": (widget.latlng?.latitude).toString(),
                          "lng": (widget.latlng?.longitude).toString(),
                        },
                      );
                    },
                    style: TextButton.styleFrom(
                      backgroundColor: colorScheme.primary,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      'direction_to_this_time_site'.tr(),
                      style: theme.textTheme.bodySmall!.copyWith(
                        color: colorScheme.onPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: TextButton(
                    onPressed: () {
                      context.pop();
                      context.pushNamed(
                        "CreateSitePreview",
                        queryParameters: {
                          'id': widget.data.tmoSiteId.toString(),
                        },
                      );
                    },
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.green.shade600,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      'btn_begin_this_time_site'.tr(),
                      style: theme.textTheme.bodySmall!.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
