import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tmo_institution/core/constant/strings.dart';
import 'package:tmo_institution/core/error/exceptions.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/core/util/show_snackbar.dart';
import 'package:tmo_institution/features/explore/presentation/widgets/site_item_custom_widget.dart';
import 'package:tmo_institution/features/sites/site_create/presentation/pages/site_create_screen.dart';
import 'package:tmo_institution/features/sites/site_item/presentation/pages/site_item_screen.dart';

import '../../../../core/extension/color_code_extension.dart';
import '../../../../core/services/locationService.dart';
import '../../../../core/util/Debouncer.dart';
import '../../data/models/tmo_site_near_by_items.dart';

class PropertyListModal extends StatefulWidget {
  final _debouncer = Debouncer(milliseconds: 1000);
  final ScrollController? controller;
  final TextEditingController searchController;
  final String tmoSitesAvailable;
  final Function(String searched) searchedString;
  final Function(TmoSiteNearByItems item) indexClicked;
  final Function() emptySearchString;
  final Function() createSite;
  final List<TmoSiteNearByItems> list;
  final FocusNode searchFocusNode;

  PropertyListModal(
      {super.key,
      required this.controller,
      required this.searchController,
      required this.tmoSitesAvailable,
      required this.searchedString,
      required this.emptySearchString,
      required this.createSite,
      required this.indexClicked,
      required this.list,
      required this.searchFocusNode});

  @override
  State<PropertyListModal> createState() => _PropertyListModalState();
}

class _PropertyListModalState extends State<PropertyListModal> {
  // _searchTomSites(String searchKey) {
  //   print(searchKey);
  //   widget._debouncer.run(() {
  //     if (searchKey.length > 1) {
  //       widget.searchedString(searchKey);
  //     } else if (searchKey.isEmpty) {
  //       widget.emptySearchString();
  //     }
  //     FocusManager.instance.primaryFocus?.unfocus();
  //   });
  // }
  _searchTomSites(String searchKey) async {
    if (!await _checkLocationBeforeAction()) return;

    widget._debouncer.run(() {
      if (searchKey.length > 1) {
        widget.searchedString(searchKey);
      } else if (searchKey.isEmpty) {
        widget.emptySearchString();
      }
      FocusManager.instance.primaryFocus?.unfocus();
    });
  }
  @override
  Widget build(BuildContext context) {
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
                  margin:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  child: Row(
                    children: [
                      InkWell(
                        onTap: () async {
                          if (await _checkLocationBeforeAction()) {
                            if ((await isLogin())) {
                              context.pushNamed(SiteItemScreen.name);
                            } else {
                              showSnackBar(
                                  context, "alt_msg_please_sign_in".tr());
                            }
                          }
                        },
                        child: SizedBox(
                          width: MediaQuery.of(context).size.width * 0.4,
                          child: Text("labale_show_our_sites".tr(),
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                      color: HexColor.fromHex("#007AFF"),
                                      fontSize: 17),
                          maxLines: 3,),
                        ),
                      ),
                      const Spacer(),
                      InkWell(
                          onTap: () async {
                            if (await _checkLocationBeforeAction()) {
                              if ((await isLogin())) {
                                widget.createSite();
                              } else {
                                showSnackBar(
                                    context, "alt_msg_please_sign_in".tr());
                              }
                            }
                          },
                          child: SizedBox(
                            width: MediaQuery.of(context).size.width * 0.4,
                            child: Text(
                              'create_a_site'.tr(),
                              textAlign: TextAlign.end,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                      color: HexColor.fromHex("#007AFF"),
                                      fontSize: 17),
                              maxLines: 3,

                            ),
                          )),
                      // InkWell(
                      //   onTap: () async {
                      //     // LocationService().initialize(); // call it only once
                      //     if ((await isLogin())) {
                      //       context.pushNamed(SiteItemScreen.name);
                      //     } else {
                      //       showSnackBar(
                      //           context, "alt_msg_please_sign_in".tr());
                      //     }
                      //   },
                      //   child: Text("Show Our Sites",
                      //       style: Theme.of(context)
                      //           .textTheme
                      //           .titleSmall
                      //           ?.copyWith(
                      //               color: HexColor.fromHex("#007AFF"),
                      //               fontSize: 17)),
                      // ),
                      // const Spacer(),
                      // InkWell(
                      //   onTap: () async {
                      //     // LocationService().initialize(); // call it only once
                      //     if ((await isLogin())) {
                      //       context.pushNamed(SiteCreateViewScreen.name);
                      //     } else {
                      //       showSnackBar(
                      //           context, "alt_msg_please_sign_in".tr());
                      //     }
                      //
                      //     //   BlocProvider.of<BottomNavigationBloc>(context).add(OnTabClickEvent(1));
                      //     //   GoRouter.of(context).go('/signin/organization?email=user@example.com&otp=123456');
                      //   },
                      //   child: Text(
                      //     'Create a Site',
                      //     style: Theme.of(context)
                      //         .textTheme
                      //         .titleSmall
                      //         ?.copyWith(
                      //             color: HexColor.fromHex("#007AFF"),
                      //             fontSize: 17),
                      //   ),
                      // ),
                    ],
                  ),
                ),

                Container(
                    margin: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 20),
                    child: Text(
                      widget.tmoSitesAvailable,
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge
                          ?.copyWith(fontSize: 24, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    )),

                Container(
                  margin:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  child: TextField(
                    controller: widget.searchController,
                    style: Theme.of(context).textTheme.bodySmall,
                    onChanged: _searchTomSites,
                    focusNode: widget.searchFocusNode,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 8),
                      border: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(15.0)),
                        // Change to 15.0
                        borderSide: BorderSide(
                            color:
                                Colors.transparent), // Transparent border side
                      ),
                      enabledBorder: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(15.0)),
                        // Change to 15.0
                        borderSide: BorderSide(
                            color:
                                Colors.transparent), // Transparent border side
                      ),
                      focusedBorder: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(15.0)),
                        // Change to 15.0
                        borderSide: BorderSide(
                            color:
                                Colors.transparent), // Transparent border side
                      ),
                      filled: true,
                      fillColor: HexColor.fromHex("#767680").withOpacity(0.24),
                      hintText: "hint_txt_search".tr(),
                      hintStyle: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: Theme.of(context).hintColor),
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: widget.searchController.text.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () {
                                widget.searchController.clear();
                                _searchTomSites("");
                              },
                            )
                          : null,
                    ),
                  ),
                ),

                // Expanded(
                //   child: CustomScrollView(
                //     controller: widget.controller,
                //     slivers: [
                //       // SliverToBoxAdapter(
                //       //   child: Center(
                //       //     child: Container(
                //       //       decoration: BoxDecoration(
                //       //         color: Theme.of(context).bottomSheetTheme.dragHandleColor,
                //       //         borderRadius: BorderRadius.all(Radius.circular(10)),
                //       //       ),
                //       //       height: 6,
                //       //       width: 40,
                //       //       margin: const EdgeInsets.fromLTRB(0, 15, 0, 5),
                //       //     ),
                //       //   ),
                //       // ),
                //       // SliverToBoxAdapter(
                //       //   child: Container(
                //       //     margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                //       //     child: Row(
                //       //       children: [
                //       //         Text("Show Our Sites",
                //       //             style: Theme.of(context).textTheme.titleSmall?.copyWith(
                //       //                 color: HexColor.fromHex("#007AFF"), fontSize: 17)),
                //       //         const Spacer(),
                //       //         InkWell(
                //       //           onTap: () {
                //       //             //   BlocProvider.of<BottomNavigationBloc>(context).add(OnTabClickEvent(1));
                //       //             //   GoRouter.of(context).go('/signin/organization?email=user@example.com&otp=123456');
                //       //           },
                //       //           child: Text(
                //       //             'Create a Site',
                //       //             style: Theme.of(context).textTheme.titleSmall?.copyWith(
                //       //                 color: HexColor.fromHex("#007AFF"), fontSize: 17),
                //       //           ),
                //       //         ),
                //       //       ],
                //       //     ),
                //       //   ),
                //       // ),
                //
                //       ListView.builder(
                //           itemCount: widget.list.length,
                //           itemBuilder: (context, index) {
                //             return InkWell(
                //               onTap: (){
                //                 widget.indexClicked(widget.list[index]);
                //               },
                //               child: TmoSitesAlbumItem(
                //                 items: widget.list[index],
                //               ),
                //             );
                //           })
                //     ],
                //   ),
                // ),
              ],
            ),
          ),

          // if(!widget.searchFocusNode.hasFocus)
          // SliverList.builder(
          //     itemCount: widget.list.length,
          //     itemBuilder: (context, index) {
          //       return InkWell(
          //         onTap: () {
          //           widget.indexClicked(widget.list[index]);
          //         },
          //         child: TmoSitesAlbumItem(
          //           items: widget.list[index],
          //         ),
          //       );
          //     }),

          // SliverList.builder(
          //     itemCount: widget.list.length,
          //     itemBuilder: (context, index) {
          //       return InkWell(
          //         onTap: () {
          //           // LocationService().initialize(); // call it only once
          //           widget.indexClicked(widget.list[index]);
          //         },
          //         child: Column(
          //           children: [
          //             Padding(
          //               padding: const EdgeInsets.symmetric(
          //                   horizontal: 8.0, vertical: 4.0),
          //               child: SiteItemCustomWidget(
          //                 imageLink: widget.list[index].imageLink ?? "",
          //                 siteName: "${widget.list[index].photoAlbumName}",
          //                 siteLocation: "${widget.list[index].createdByOrg}",
          //                 distance: "${widget.list[index].distance}",
          //                 isAudio: widget.list[index].audioLink != null,
          //                 isDoc: true,
          //                 isQr: widget.list[index].qrGeneration!=0,
          //               ),
          //             ),
          //             4.heightBox
          //           ],
          //         ),
          //       );
          //     })
          SliverList.builder(
              itemCount: widget.list.length,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () async {
                    if (await _checkLocationBeforeAction()) {
                      widget.indexClicked(widget.list[index]);
                    }
                  },
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8.0, vertical: 4.0),
                        child: SiteItemCustomWidget(
                          imageLink: widget.list[index].imageLink ?? "",
                          siteName: "${widget.list[index].photoAlbumName}",
                          siteLocation: "${widget.list[index].createdByOrg}",
                          distance: "${widget.list[index].distance}",
                          isAudio: widget.list[index].audioLink != null,
                          isDoc: true,
                          isQr: widget.list[index].qrGeneration != 0,
                          isImmersive: widget.list[index].isImmersiveSite != 0,
                        ),
                      ),
                      4.heightBox
                    ],
                  ),
                );
              })
        ],
      ),
    );
// return
  }
  Future<bool> _checkLocationBeforeAction() async {
    // Check if location services are enabled
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Show dialog to enable location
      await locationEnableSettingDialog(
        context,
            () async {
          if (mounted) context.pop();
          await Geolocator.openLocationSettings();
        },
            () {
          if (mounted) context.pop();
        },
      );
      return false;
    }

    // Check location permission status
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      // Request permission if not granted
      permission = await Geolocator.requestPermission();
      if (permission != LocationPermission.whileInUse &&
          permission != LocationPermission.always) {
        return false;
      }
    }

    return true;
  }
  @override
  Future<bool> isLogin() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    final jsonString = sharedPreferences.getString(cachedUser);

    if (jsonString != null) {
      return true;
    } else {
      return false;
    }
  }
}
