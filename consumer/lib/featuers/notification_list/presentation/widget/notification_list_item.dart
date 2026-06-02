import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../core/extension/color_code_extension.dart';
import '../../../../widgets/common_class.dart';


class NotificationListItem extends StatelessWidget {
  final int? itemId;
  final String? name;
  final String? siteName;
  final String? siteImage;
  final String? shareByUserImage;
  final String? message;
  final bool isOrganization;

  // The data type can be customized
  final int index;
  final Function() onTap;
  final Function() onLongPress;


  const NotificationListItem({
    super.key,
    required this.itemId,
    required this.name,
    required this.siteName,
    required this.siteImage,
    required this.isOrganization,
    required this.shareByUserImage,
    required this.message,
    required this.index,
    required this.onTap,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    print(shareByUserImage);
    return GestureDetector(
      onTap: () {
        onTap(); // Passing the item data when tapped
      },
      onLongPress: () {
        onLongPress(); // Action for long press
      },
      child: Container(

        margin: const EdgeInsets.symmetric(horizontal: 2),// Dynamic color
        padding: const EdgeInsets.fromLTRB(5, 8, 5, 8),
        decoration: BoxDecoration(
          color: CommonClass.getColorForIndex(context, index),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          children: [
            /// LEFT SIDE (50%)
            Expanded(
              flex: 1,
              child: Row(
                children: [
                    isOrganization  ? ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: (shareByUserImage?.trim().isNotEmpty ?? false) ? CachedNetworkImage(
                      imageUrl:shareByUserImage??"",
                      height: 40,
                      width: 40,
                      fit: BoxFit.cover,
                      placeholder: (context, url) =>
                      const SizedBox(
                          height: 40,
                          width: 40,
                          child: Center(
                              child: CircularProgressIndicator(
                                  strokeWidth: 2))),
                      errorWidget: (context, url, error) =>
                      const Icon(Icons.image_not_supported, size: 40),
                    ) : const SizedBox(
                      height: 40,
                      width: 40,
                      child: Icon(Icons.image_not_supported, size: 40),
                    ),
                  )
                      : CircleAvatar(
                    radius: 24,
                    backgroundImage: (shareByUserImage?.trim().isNotEmpty ?? false) ? CachedNetworkImageProvider(
                        shareByUserImage??"",
                  ) : null,
                    child: (shareByUserImage?.trim().isNotEmpty ?? false) ? null : const Icon(Icons.person, size: 24),
                  ),

                  const SizedBox(width: 10),

                  /// Name + Action
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name ?? "",
                          overflow: TextOverflow.ellipsis,
                          style:Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(fontSize: 12,fontWeight: FontWeight.bold),
                        ),

                        const SizedBox(height: 4),
                        Text(
                          message??"",
                          overflow: TextOverflow.ellipsis,
                          style:  Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(fontSize: 12,),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),

            /// RIGHT SIDE (50%)
            Expanded(
              flex: 1,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  /// Site Image
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: (siteImage?.trim().isNotEmpty ?? false) ? CachedNetworkImage(
                      imageUrl: siteImage??"",
                      height: 40,
                      width: 48,
                      fit: BoxFit.cover,
                      errorWidget: (context, url, error) =>
                      const Icon(Icons.image_not_supported, size: 40),
                    ) : const SizedBox(
                      height: 40,
                      width: 48,
                      child: Icon(Icons.image_not_supported, size: 40),
                    ),
                  ),

                  const SizedBox(width: 8),

                  /// Site Name
                  Flexible(
                    child: Text(
                     siteName??"",
                      textAlign: TextAlign.right,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontSize: 12,fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
