import 'package:flutter/material.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/features/sites/site_item/data/models/TmoSiteDataItems.dart';
import 'package:tmo_institution/widgets/collection/model_viewer_widget.dart';

import '../../../../../core/extension/color_code_extension.dart';

class GridItemTmoSite extends StatelessWidget {
  final Function(TmoSiteDataItems? data) onClick;

  final TmoSiteDataItems? siteItemList;

  const GridItemTmoSite(
      {super.key, required this.siteItemList, required this.onClick});

  @override
  Widget build(BuildContext context) {
    print("Is Draft--->   ${siteItemList?.isDraft}");
    print("child price ${siteItemList?.childPrice}");
    print("adult price ${siteItemList?.adultPrice}");
    print("status type ${siteItemList?.distance}");

    return Container(
      margin: EdgeInsets.zero,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
      color: Theme.of(context).appBarTheme.backgroundColor == Colors.white
          ? HexColor.fromHex("#F0F0F0")
          : HexColor.fromHex("#202020"),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Stack(alignment: Alignment.center, children: [
              (siteItemList?.mainImage ?? "Error").endsWith('.glb')
                  ? SizedBox(
                    width: 140,
                    height: 90,
                      child: ModelViewerWidget(
                          modelUrl: (siteItemList?.mainImage ?? "Error")),
                    )
                  : Image.network(
                      (siteItemList?.mainImage ?? "Error"),
                      fit: BoxFit.cover,
                      width: 140,
                      height: 90,
                      errorBuilder: (BuildContext context, Object exception, StackTrace? stackTrace) {
                        return const Text('Error');
                      },
                    ),

              // Image.network(
              //   siteItemList?.mainImage ?? "Error",
              //   width: 140,
              //   height: 90,
              //   fit: BoxFit.fitWidth,
              //   errorBuilder: (BuildContext context, Object exception,
              //       StackTrace? stackTrace) {
              //     return const Text('Error');
              //   },
              // ),
              Align(
                alignment: Alignment.center,
                child: IconButton(
                  icon: Icon(
                    Icons.play_arrow,
                    color: HexColor.fromHex("#235DE3"),
                    size: 70,
                  ),
                  onPressed: () {
                    onClick(siteItemList);
                  },
                ),
              )
            ]),
          ),
          8.widthBox,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${siteItemList?.photoAlbumName}",
                  style: Theme.of(context).textTheme.bodyMedium!
                      .copyWith(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  "${siteItemList?.createdAt?.substring(0, 10)}${(siteItemList?.organizationName ?? "").isNotEmpty ? " by " : ""}${siteItemList?.organizationName ?? ""} ${siteItemList?.imageCount ?? ""} media items,  ${siteItemList?.distance??"0.2 km"} , ${siteItemList?.siteAddress??"City, Province, Country"} ",
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.normal,
                      color: HexColor.fromHex("#808080")),
                ),
                Text(
                  siteItemList?.isDraft ?? false
                      ? "Draft"
                      : siteItemList?.statusType ?? "Pending",
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.normal,
                      color: siteItemList?.statusType?.toLowerCase() == "active"
                          ? HexColor.fromHex("#008000")
                          : siteItemList?.statusType?.toLowerCase() == "paused"
                              ? HexColor.fromHex("#800000")
                              : HexColor.fromHex("#FF8000")),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
