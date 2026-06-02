import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/core/extension/string_extension.dart';
import 'package:tmo_institution/widgets/collection/model_viewer_widget.dart';

import '../../../../core/constant/images.dart';

class SiteItemCustomWidget extends StatelessWidget {
  final String imageLink;
  final String siteName;
  final String siteLocation;
  final String distance;
  final bool isQr, isDoc, isAudio, isImmersive;
  final bool isLoading;

  const SiteItemCustomWidget(
      {super.key,
      this.imageLink = "",
      this.siteName = "",
      this.siteLocation = "",
      this.distance = "0.2",
      this.isAudio = false,
      this.isDoc = false,
      this.isQr = false,
        this.isLoading = false,
      this.isImmersive = false});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: isLoading,
        child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 140,
            height: 100,
            child: Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  (imageLink ?? "Error").endsWith('.glb')
                      ? ModelViewerWidget(modelUrl: (imageLink ?? "Error"))
                      : Container(
                          width: 120,
                          height: 100,
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(8),
                            image: DecorationImage(
                              image: NetworkImage(imageLink ?? ""),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                ],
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
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontSize: 20,
                      color: Theme.of(context).appBarTheme.backgroundColor == Colors.black
                          ? Colors.white
                          : Colors.black),
                ),
                Text("by $siteLocation",
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontSize: 16,
                        color: Colors.grey,
                        fontWeight: FontWeight.normal)),
                Text(
                  '$distance away',
                  style: Theme.of(context).textTheme.displaySmall
                      ?.copyWith(fontWeight: FontWeight.normal, fontSize: 18),
                ),
                4.heightBox,
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    if (isQr) SvgPicture.asset(kQrIcon),
                    if (isQr) const SizedBox( width: 10),
                    if (isAudio) SvgPicture.asset(kAudioFile),
                    if (isAudio) const SizedBox(width: 10),
                    if (isDoc) SvgPicture.asset(kDocFile),
                    if(isImmersive) const SizedBox(width: 10),
                    if(isImmersive) SvgPicture.asset(kImmersiveIcon),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ));

  }
}
