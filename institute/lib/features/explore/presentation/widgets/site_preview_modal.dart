// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:google_maps_flutter_platform_interface/src/types/location.dart';
// import 'package:tmo_institution/core/extension/number_extension.dart';
// import 'package:tmo_institution/features/direction/presentation/pages/directions_screen.dart';
// import 'package:tmo_institution/features/explore/data/models/tmo_site_near_by_items.dart';
// import 'package:tmo_institution/features/explore/presentation/widgets/site_item_custom_widget.dart';
// import 'package:tmo_institution/features/sitePreview/presentation/pages/site_preview_details.dart';
//
// class SitePreviewModal extends StatefulWidget {
//   final TmoSiteNearByItems data;
//   final LatLng? latlng;
//
//   const SitePreviewModal({super.key, required this.data, this.latlng});
//
//   @override
//   State<SitePreviewModal> createState() => _SitePreviewModalState();
// }
//
// class _SitePreviewModalState extends State<SitePreviewModal> {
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
//                     context.pop();
//                     // Navigator.of(context).pop();
//                     // widget.onClosePress();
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
//                 // Row(
//                 //   mainAxisAlignment: MainAxisAlignment.start,
//                 //   crossAxisAlignment: CrossAxisAlignment.start,
//                 //   children: [
//                 //     Container(
//                 //       width: 120,
//                 //       height: 100,
//                 //       child: Stack(
//                 //         alignment: Alignment.center,
//                 //         children: [
//                 //           const CircularProgressIndicator(),
//                 //           Container(
//                 //             width: 120,
//                 //             height: 100,
//                 //             decoration: BoxDecoration(
//                 //               color: Colors.transparent,
//                 //               borderRadius: BorderRadius.circular(8),
//                 //               image: DecorationImage(
//                 //                 image: NetworkImage(widget.data.imageLink!),
//                 //                 fit: BoxFit.cover,
//                 //               ),
//                 //             ),
//                 //           ),
//                 //         ],
//                 //       ),
//                 //     ),
//                 //     const SizedBox(width: 16),
//                 //     Expanded(
//                 //       child: Column(
//                 //         crossAxisAlignment: CrossAxisAlignment.start,
//                 //         children: [
//                 //           Text(
//                 //             '${widget.data.photoAlbumName}',
//                 //             style: Theme.of(context).textTheme.displaySmall?.copyWith(color: Colors.black, fontSize: 20),
//                 //           ),
//                 //           Text(
//                 //             '${widget.data.albumLocation}',
//                 //             style: const TextStyle(color: Colors.grey,),
//                 //           ),
//                 //           const Text(
//                 //             '0.2 km',
//                 //             style: TextStyle(
//                 //               color: Colors.grey,
//                 //             ),
//                 //           ),
//                 //           16.heightBox,
//                 //           Row(
//                 //             mainAxisAlignment: MainAxisAlignment.start,
//                 //             children: [
//                 //               // ImageIcon(
//                 //               //   AssetImage(kQrbar),
//                 //               // ),
//                 //               // SizedBox(
//                 //               //   width: 10,
//                 //               // ),
//                 //               SvgPicture.asset(kAudioFile,color: Colors.grey),
//                 //               const SizedBox(
//                 //                 width: 10,
//                 //               ),
//                 //               // Icon(Icons.list, color: Colors.black),
//                 //               SvgPicture.asset(kDocFile,color: Colors.grey),
//                 //             ],
//                 //           ),
//                 //         ],
//                 //       ),
//                 //     ),
//                 //   ],
//                 // ),
//
//                 SiteItemCustomWidget(
//                   imageLink: widget.data.imageLink!,
//                   siteName: "${widget.data.photoAlbumName}",
//                   siteLocation: "${widget.data.albumLocation}",
//                   distance: widget.data.distance!,
//                   isAudio: widget.data.audioLink != null,
//                   isDoc: true,
//                   isQr: true,
//                 ),
//
//                 20.heightBox,
//
//                 TextButton(
//                   onPressed: () {
//                     if (widget.data.albumLocation==0) {
//                       context.pop();
//                     }
//                     context.pushNamed(DirectionsScreen.name,
//                         extra: widget.data,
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
//                     // context.pop(SiteMapPreviewsScreen.name);
//                     //  context.pushNamed("CreateSitePreview",
//                     //      queryParameters: {
//                     //        'id': widget.data.tmoSiteId.toString()
//                     //      }).then((onValue){
//                     //  });
//
//                     context.pushNamed(SitePreviewDetails.name,
//                         queryParameters: {
//                           'id': widget.data.tmoSiteId.toString()
//                         });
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
//                 28.heightBox,
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter_platform_interface/src/types/location.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/features/direction/presentation/pages/directions_screen.dart';
import 'package:tmo_institution/features/explore/data/models/tmo_site_near_by_items.dart';
import 'package:tmo_institution/features/explore/presentation/widgets/site_item_custom_widget.dart';
import 'package:tmo_institution/features/sitePreview/presentation/pages/site_preview_details.dart';

class SitePreviewModal extends StatefulWidget {
  final TmoSiteNearByItems data;
  final LatLng? latlng;

  const SitePreviewModal({super.key, required this.data, this.latlng});

  @override
  State<SitePreviewModal> createState() => _SitePreviewModalState();
}

class _SitePreviewModalState extends State<SitePreviewModal> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          8.heightBox,
          Align(
            alignment: Alignment.topLeft,
            child: Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: TextButton(
                onPressed: () {
                  context.pop();
                },
                child: Text(
                  "cancel".tr(),
                  style: theme.textTheme.bodySmall!.copyWith(
                    fontWeight: FontWeight.w900,
                    color: colorScheme.primary,
                  ),
                ),
              ),
            ),
          ),
          12.heightBox,
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SiteItemCustomWidget(
                  imageLink: widget.data.imageLink!,
                  siteName: "${widget.data.photoAlbumName}",
                  siteLocation: "${widget.data.createdByOrg}",
                  distance: widget.data.distance ?? "",
                  isAudio: widget.data.audioLink != null,
                  isDoc: true,
                  isQr: widget.data.qrGeneration != 0,
                  isImmersive: widget.data.isImmersiveSite != 0,
                ),
                20.heightBox,
                TextButton(
                  onPressed: () {
                    if (widget.data.albumLocation == 0) {
                      context.pop();
                    }
                    context.pushNamed(
                      DirectionsScreen.name,
                      extra: widget.data,
                      pathParameters: {
                        "lat": (widget.latlng?.latitude).toString(),
                        "lng": (widget.latlng?.longitude).toString(),
                      },
                    );
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: colorScheme.primary,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    'direction_to_this_time_site'.tr(),
                    style: theme.textTheme.bodySmall!.copyWith(
                      color: colorScheme.onPrimary,
                    ),
                  ),
                ),
                8.heightBox,
                TextButton(
                  onPressed: () {
                    context.pop();
                    context.pushNamed(
                      SitePreviewDetails.name,
                      queryParameters: {
                        'id': widget.data.tmoSiteId.toString(),
                      },
                    );
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.green, // Uses fixed green; replace with theme.secondary if needed
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    'btn_begin_this_time_site'.tr(),
                    style: theme.textTheme.bodySmall!.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
                60.heightBox,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
