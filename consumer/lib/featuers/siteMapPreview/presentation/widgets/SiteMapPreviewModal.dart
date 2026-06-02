
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo/core/extension/number_extension.dart';

import '../../../../core/constant/images.dart';
import '../../../direction/presentation/pages/directions_screen.dart';
import '../../../explore/data/models/tmo_site_near_by_items.dart';
import '../../../explore/presentation/pages/explore_screen.dart';
import '../../../sitePreview/presentation/pages/site_preview_details.dart';




class SiteMapPreviewModal extends StatefulWidget {
  final TmoSiteNearByItems data;
  final String ticketid;
  final LatLng? latlng;

  final Function() onClosePress;
  const SiteMapPreviewModal({super.key, required this.data, required this.ticketid,this.latlng, required this.onClosePress});

  @override
  State<SiteMapPreviewModal> createState() => _SiteMapPreviewModalState();
}

class _SiteMapPreviewModalState extends State<SiteMapPreviewModal> {

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      print('Building modal with data:');
      print('Album: ${widget.data.photoAlbumName}');
      print('Location: ${widget.data.albumLocation}');
      print('Image: ${widget.data.imageLink}');
      print('Image: ${widget.data.tmoSiteId}');
      print('Image: ${widget.data.latitude}');
      print('Image: ${widget.data.longitude}');



      print(widget.data.toString());
    });
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        // color: isDark?Colors.black: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          8.heightBox,
          Align(
            alignment: Alignment.topLeft,
            child: Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: TextButton(
                  onPressed: () {
                    // context.pop();
                    // Navigator.of(context).pop();
                    widget.onClosePress();
                  },
                  child: Text("dialog_btn_cancel".tr(),
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                            fontWeight: FontWeight.w900,
                            color: Colors.blue.shade800,
                          ))),
            ),
          ),
          12.heightBox,
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 120,
                      height: 100,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          const CircularProgressIndicator(),
                          Container(
                            width: 120,
                            height: 100,
                            decoration: BoxDecoration(
                              color: Colors.transparent,
                              borderRadius: BorderRadius.circular(8),
                            ),
                              child: widget.data.imageLink != null && widget.data.imageLink!.isNotEmpty
                                  ? ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(
                                  widget.data.imageLink!,
                                  fit: BoxFit.cover,
                                  loadingBuilder: (context, child, loadingProgress) {
                                    if (loadingProgress == null) return child;
                                    return const Center(
                                      child: CircularProgressIndicator(),
                                    );
                                  },
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      decoration: BoxDecoration(
                                        color: Colors.grey[300],
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: const Icon(
                                        Icons.image_not_supported,
                                        size: 40,
                                        color: Colors.grey,
                                      ),
                                    );
                                  },
                                ),
                              )
                                  : Container(
                                decoration: BoxDecoration(
                                  color: Colors.grey[300],
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(
                                  Icons.image,
                                  size: 40,
                                  color: Colors.grey,
                                ),
                              ),
                            ),
              ],
                          ),
          ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${widget.data.photoAlbumName ?? 'Unknown'}',
                            style: Theme.of(context)
                                .textTheme.displaySmall?.copyWith(color: Colors.black, fontSize: 20),
                          ),
                          Text(
                            '${widget.data.albumLocation ?? 'Unknown location'}',
                            style: const TextStyle(color: Colors.grey),
                          ),
                          Text(
                            '${widget.data.distance ?? '0.5'}',
                            style: const TextStyle(color: Colors.grey),
                          ),
                          16.heightBox,
                           Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              SvgPicture.asset(kAudioFile,color: Colors.grey),
                              const SizedBox(
                                width: 10,
                              ),
                              SvgPicture.asset(kDocFile,color: Colors.grey),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                20.heightBox,
                TextButton(

                onPressed: () {
                  final latitude = widget.latlng?.latitude ?? 12.9716;
                  final longitude = widget.latlng?.longitude ?? 77.5946;
                  print(latitude);
                  print(longitude);
                  print(widget.data.toJson());
                  print("Latitude and longitude");
                    if (widget.data.albumLocation==0) {
                      context.pop();
                    }
                    context.pushNamed(DirectionsScreen.name,
                        extra: widget.data,
                        pathParameters: {
                          "lat": latitude.toString(),
                          "lng": longitude.toString(),
                        });
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.green.shade500,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    'btn_directions_to_this_checkpoint'.tr(),
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall!
                        .copyWith(color: Colors.white),
                  ),
                ),
                8.heightBox,
                TextButton(
                  onPressed: () {
                    context.goNamed(SitePreviewDetails.name,
                        queryParameters: {
                          'id': widget.data.tmoSiteId.toString(),
                          'ticketId': widget.ticketid
                        });
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.blue,
                    minimumSize: const Size(double.infinity, 50), // Same size as before
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10), // Set corner radius here
                    ),
                  ),
                  child: Text(
                    'btn_begin_this_time_site'.tr(),
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall!
                        .copyWith(color: Colors.white),
                  ),
                ),
                8.heightBox,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
