import 'package:flutter/material.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';

import '../../data/models/tmo_site_near_by_items.dart';

class TmoSitesAlbumItem extends StatefulWidget {
  final TmoSiteNearByItems items;
  const TmoSitesAlbumItem({super.key, required this.items});

  @override
  State<TmoSitesAlbumItem> createState() => _TmoSitesAlbumItemState();
}

class _TmoSitesAlbumItemState extends State<TmoSitesAlbumItem> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade300, width: 0.5),
        ),
      ),
      child: Row(
        children: [
          // Image
          Container(
            width: 50,
            height: 30,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              image: DecorationImage(
                image: NetworkImage(widget.items.imageLink ?? ""),
                fit: BoxFit.fitHeight,
              ),
            ),
          ),

          16.widthBox,
          // Title and Subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.items.photoAlbumName ?? "",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                4.heightBox,
                Text(
                  "by ${widget.items.createdByUser}",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 14,
                        // color: Colors.grey,
                        color: Colors.grey,
                      ),
                ),
              ],
            ),
          ),
          // Distance
          const Text(
            '.5 km',
            style: TextStyle(
              fontSize: 14,
              color: Colors.blue,
            ),
          ),
        ],
      ),
    );
  }
}
