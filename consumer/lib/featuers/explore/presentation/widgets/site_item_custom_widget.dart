import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:tmo/core/extension/number_extension.dart';
import 'package:tmo/core/extension/string_extension.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../../../core/constant/images.dart';
import '../../../../widgets/model_viewer_widget.dart';

class SiteItemCustomWidget extends StatelessWidget {
  final String imageLink;
  final String siteName;
  final String siteLocation;
  final String distance;
  final bool isQr, isDoc, isAudio;
  final VoidCallback? onQrClick;
  final bool show3dImage;
  final bool isImmersive;
  final bool isLoading;
  final bool showPreview;
  final bool showDistance;
  final VoidCallback? onPreviewClick;
  final VoidCallback? onShareClick;
  final int albumlocation;

  const SiteItemCustomWidget(
      {super.key,
      this.imageLink = "",
      this.siteName = "",
      this.distance = "0.2",
      this.siteLocation = "",
      this.isAudio = false,
      this.isDoc = false,
      this.isQr = false,
      this.onQrClick,
        this.albumlocation = 0,
        this.isLoading =false,
      this.show3dImage = true,
      this.isImmersive = false,
      this.showPreview = false,
        this.showDistance = true,
      this.onPreviewClick,
      this.onShareClick
      });

  @override
  Widget build(BuildContext context) {
    print("Distance in : $distance");
    // print('SiteItemCustomWidget data: '
    //     'imageLink=$imageLink, '
    //     'siteName=$siteName, '
    //     'siteLocation=$siteLocation, '
    //     'distance=$distance, '
    //     'isQr=$isQr, '
    //     'isDoc=$isDoc, '
    //     'isAudio=$isAudio, '
    //     'isImmersive=$isImmersive, '
    //     'show3dImage=$show3dImage, '
    //     'isLoading=$isLoading');
    return Skeletonizer(
      enabled: isLoading,
        child: Container(
      padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 140,
            height: 100,

            child: Center(
              child: imageLink.isNotEmpty
                  ? imageLink.endsWith('.glb')
                  ? ModelViewerWidget(modelUrl: imageLink)
                  : ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: CachedNetworkImage(
                  imageUrl: imageLink,
                  fit: BoxFit.cover,
                  width: 120,
                  height: 100,
                  placeholder: (context, url) => Skeletonizer(
                    enabled: true,
                    child: Container(
                      width: 24,
                      height: 24,
                      color: Colors.white,
                    ),
                  ),
                  errorWidget: (context, url, error) => Container(
                    width: 120,
                    height: 100,
                    color: Colors.grey[300],
                    child: Icon(Icons.broken_image, color: Colors.grey[600]),
                  ),
                ),
              ): Container(
                width: 120,
                height: 100,
                color: Colors.grey[300],
                child: Icon(Icons.image_not_supported, color: Colors.grey[600]),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    siteName,
                    // siteName.capitalize(),
                    maxLines: 1,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontSize: 20,
                        color: Theme.of(context).appBarTheme.backgroundColor == Colors.black ? Colors.white : Colors.black),
                  ),
                  Text(siteLocation.isNotEmpty ? "label_site_created_by".tr(args: [siteLocation]) : "",
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontSize: 16,
                          color: Colors.grey,
                          fontWeight: FontWeight.normal)),
                  if (showDistance)
                  if (albumlocation != 2)
                    Text(distance.isNotEmpty ? "label_km_away".tr(args: [distance]) : "",
                        style: Theme.of(context).textTheme.displaySmall
                            ?.copyWith(fontWeight: FontWeight.normal, fontSize: 18)),

                  4.heightBox,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      if (isQr)SvgPicture.asset(kQrIcon,height: 18,width: 18,),
                        // IconButton(
                        //
                        //   icon: SvgPicture.asset(kQrIcon),
                        //   onPressed: onQrClick,
                        // ),
                      if (isQr) const SizedBox(width: 10),
                      if (isAudio) SvgPicture.asset(kAudioFile,height: 18,width: 18,),
                      if (isAudio) const SizedBox(width: 10),
                      if (isDoc) SvgPicture.asset(kDocFile,height: 18,width: 18,),
                      if(isImmersive) const SizedBox(width: 10),
                      if(isImmersive) SvgPicture.asset(kImmersiveIcon,height: 18,width: 18,)
                    ],
                  ),
                  25.heightBox,
                  if (showPreview)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                      TextButton(
                        onPressed: onShareClick,
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: const Size(0, 30),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Text(
                          "Share",
                          style: TextStyle(
                            color: Colors.blue.shade600,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: onPreviewClick,
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: const Size(0, 30),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Text(
                          "Preview",
                          style: TextStyle(
                            color: Colors.blue.shade600,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],)


                ]),
          ),
        ],
      ),
    )
    );
  }
}
