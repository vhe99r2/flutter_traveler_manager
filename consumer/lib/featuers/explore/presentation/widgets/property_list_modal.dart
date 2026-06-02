import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tmo/featuers/explore/presentation/widgets/scanner/scanner_how_many_travelers.dart';
import 'package:tmo/featuers/explore/presentation/widgets/site_item_custom_widget.dart';
import 'package:tmo/featuers/explore/presentation/widgets/site_preview_modal.dart';
import '../../../../core/extension/color_code_extension.dart';
import '../../../../core/util/Debouncer.dart';
import '../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../data/models/tmo_site_near_by_items.dart';

class PropertyListModal extends StatefulWidget {
  final _debouncer = Debouncer(milliseconds: 300);
  final ScrollController? controller;
  final TextEditingController searchController;
  final String tmoSitesAvailable;
  final Function(String searched) searchedString;
  final Function(TmoSiteNearByItems item) indexClicked;
  final Function() emptySearchString;
  final Function() onLoadMore;
  final List<TmoSiteNearByItems> list;
  final FocusNode searchFocusNode;
  final String? userEmail;
  final int countOfSite;
  final bool isMoreLoading;

  PropertyListModal(
      {super.key,
        required this.controller,
        required this.searchController,
        required this.tmoSitesAvailable,
        required this.searchedString,
        required this.emptySearchString,
        required this.onLoadMore,
        required this.indexClicked,
        required this.list,
        required this.searchFocusNode,
        required this.countOfSite,
        this.isMoreLoading = false,
        this.userEmail});

  @override
  State<PropertyListModal> createState() => _PropertyListModalState();
}

class _PropertyListModalState extends State<PropertyListModal> {
  String? userEmail;
  String tmoSitesAvailable = "label_no_site_found_this_area".tr();

  List<TmoSiteNearByItems> get sortedList {
    List<TmoSiteNearByItems> sorted = List.from(widget.list);
    sorted.sort((a, b) {
      // Handle null distances by putting them at the end
      if (a.distance == null && b.distance == null) return 0;
      if (a.distance == null) return 1;
      if (b.distance == null) return -1;
      return a.distance!.compareTo(b.distance!);
    });
    return sorted;
  }

  _searchTomSites(String searchKey) {
    print(searchKey);

    widget._debouncer.run(() {
      if (searchKey.length > 1) {
        widget.searchedString(searchKey);
      } else if (searchKey != null && searchKey.isEmpty) {
        widget.emptySearchString();
      }
      FocusManager.instance.primaryFocus?.unfocus();
    });
  }

  @override
  void initState() {
    super.initState();
    widget.controller?.addListener(() {
      if (widget.controller!.position.pixels >= widget.controller!.position.maxScrollExtent - 150) {
        if (!widget.isMoreLoading) {
          // Faster response - reduced to 300ms for responsiveness
          widget._debouncer.run(() {
            widget.onLoadMore();
          });
        }
      }
    });
  }


  @override
  Widget build(BuildContext context) {

      if(widget.countOfSite>0){
        tmoSitesAvailable = "label_exploer_sites_in_area".tr(args: ["${widget.countOfSite}"]);
      }else{
        tmoSitesAvailable = "label_no_site_found_this_area".tr();
      }
    print(widget.userEmail);
    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        color: Theme.of(context).bottomSheetTheme.backgroundColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
      ),
      child: CustomScrollView(
        controller: widget.controller,
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              children: [
                Center(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).bottomSheetTheme.dragHandleColor,
                      borderRadius: const BorderRadius.all(Radius.circular(10)),
                    ),
                    height: 6,
                    width: 40,
                    margin: const EdgeInsets.fromLTRB(0, 15, 0, 5),
                  ),
                ),
                Container(
                    margin: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 20),
                    child: Text(tmoSitesAvailable,
                      // widget.tmoSitesAvailable,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 24, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    )),
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  child: TextField(
                    cursorColor: Theme.of(context).textTheme.bodySmall?.color,
                    controller: widget.searchController,
                    style: Theme.of(context).textTheme.bodySmall,
                    onChanged: _searchTomSites,
                    focusNode: widget.searchFocusNode,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 8),
                      border: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(15.0)),
                        borderSide: BorderSide(
                            color: Colors.transparent),
                      ),
                      enabledBorder: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(15.0)),
                        borderSide: BorderSide(
                            color: Colors.transparent),
                      ),
                      focusedBorder: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(15.0)),
                        borderSide: BorderSide(
                            color: Colors.transparent),
                      ),
                      filled: true,
                      fillColor: HexColor.fromHex("#767680").withOpacity(0.24),
                      hintText: "hint_txt_search".tr(),
                      hintStyle: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(color: Theme.of(context).hintColor),
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: widget.searchController.text.isNotEmpty
                          ? IconButton(
                        icon: Icon(Icons.clear),
                        onPressed: () {
                          widget.searchController.clear();
                          _searchTomSites("");
                        },
                      )
                          : null,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SliverList.builder(
              itemCount: sortedList.length,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    widget.indexClicked(sortedList[index]);
                    print("Line 151");
                    print("${sortedList[index].createdByOrg}");
                    print("Distance of site : ${sortedList[index].distance!}");
                  },

                  child: SiteItemCustomWidget(

                    imageLink: sortedList[index].imageLink ?? "",
                    siteName: "${sortedList[index].photoAlbumName}",
                    siteLocation: "${sortedList[index].createdByOrg}",
                    distance: sortedList[index].distance!,
                    isAudio: sortedList[index].audioLink != null,
                    isDoc: true,
                    isQr: sortedList[index].qrGeneration!=0,
                    show3dImage: false,
                    albumlocation: sortedList[index].albumLocation ?? 0,
                    isImmersive: sortedList[index].isImmersiveSite != 0,
                    onQrClick: () => {
                      if(sortedList[index].paymentStatus==0){
                        showModalBottomSheet(
                            context: context,
                            elevation: 4.0,
                            useRootNavigator: true,
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(18),
                                  topRight: Radius.circular(18)),
                            ),
                            builder: (context) {
                              print("Under builder in modal ${widget.userEmail}");
                              return ScannerHowManyTravelers(
                                  data: sortedList[index],
                                  userEmail: widget.userEmail);
                            })
                      }
                    },
                  ),
                );
              }),
          if (widget.isMoreLoading)
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Center(
                  child: CupertinoActivityIndicator(),
                ),
              ),
            ),
        ],
      ),
    );
  }
}