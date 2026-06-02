import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tmo_institution/core/constant/images.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/features/sitePreview/data/models/SiteDetailData.dart';

class DirectionPreviewModal extends StatefulWidget {
  final SiteDetailData data;
  final int index;
  final String distance;
  final Function() onClosePress;
  final Function() onDirectionPress;
  final Function() onNextScreen;
  const DirectionPreviewModal(
      {super.key,
      required this.data,
      required this.distance,
      required this.onClosePress,
      required this.onDirectionPress,
      required this.onNextScreen,
      required this.index});

  @override
  State<DirectionPreviewModal> createState() => _DirectionPreviewModalState();
}

class _DirectionPreviewModalState extends State<DirectionPreviewModal> {
  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: isDarkMode? Colors.grey.shade900: Colors.white, // Background color of the container
        borderRadius: BorderRadius.only(topLeft: Radius.circular(12), topRight: Radius.circular(12)),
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
                  child: Text("cancel".tr(),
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
                    if (widget.index == 0)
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
                                image: DecorationImage(
                                  image: NetworkImage(widget
                                      .data
                                      .organizationTmoSitePhoto![widget.index]
                                      .imageLink!),
                                  fit: BoxFit.cover,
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
                            '${widget.data.photoAlbumName}',
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall
                                ?.copyWith(color: isDarkMode? Colors.white : Colors.black, fontSize: 20),
                          ),
                          Text(
                            '${widget.index + 1} of ${widget.data.organizationTmoSitePhoto?.length ?? 0}',
                            style: TextStyle(
                              color: isDarkMode? Colors.white : Colors.black,
                            ),
                          ),
                          Text(
                            '${widget.distance} away',
                            style: const TextStyle(
                              color: Colors.grey,
                            ),
                          ),
                          16.heightBox,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              SvgPicture.asset(kAudioFile, color: Colors.grey),
                              const SizedBox(
                                width: 10,
                              ),
                              // Icon(Icons.list, color: Colors.black),
                              SvgPicture.asset(kDocFile, color: Colors.grey),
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
                    widget.onDirectionPress();
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.blue,
                    minimumSize:
                        const Size(double.infinity, 50), // Same size as before
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(10), // Set corner radius here
                    ),
                  ),
                  child: Text(
                    'btn_directions_to_this_checkpoint'.tr(),
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall!
                        .copyWith(color:isDarkMode?Colors.black:  Colors.white),
                  ),
                ),
                8.heightBox,
                TextButton(
                  onPressed: () {
                    widget.onNextScreen();
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.green.shade500,
                    minimumSize:
                        const Size(double.infinity, 50), // Same size as before
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(10), // Set corner radius here
                    ),
                  ),
                  child: Text(
                    widget.index == 0
                        ? 'btn_begin_this_time_site'.tr()
                        : 'btn_continue_this_time_site'.tr(),
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall!
                        .copyWith(color: isDarkMode? Colors.black : Colors.white),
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
