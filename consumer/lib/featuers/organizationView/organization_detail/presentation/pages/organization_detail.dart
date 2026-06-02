import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo/core/constant/colors.dart';
import 'package:tmo/core/util/show_snackbar.dart';
import 'package:tmo/featuers/organizationView/organization_detail/data/models/get_organization_detail_response.dart';
import 'package:tmo/featuers/organizationView/organization_detail/presentation/bloc/organization_detail_bloc.dart';
import 'package:tmo/featuers/organizationView/organization_detail/presentation/bloc/organization_detail_event.dart';
import 'package:tmo/featuers/organizationView/organization_detail/presentation/bloc/organization_detail_state.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:get_it/get_it.dart';
import 'package:tmo/core/services/sharedPreference.dart';
import 'package:tmo/featuers/explore/data/models/ticket_invite_response.dart';
import 'package:tmo/featuers/explore/domain/use_cases/check_payment_status_usecase.dart';
import 'package:tmo/featuers/explore/presentation/bloc/bottom_sheet/traveller_dialog_bloc.dart';
import 'package:tmo/featuers/explore/presentation/widgets/scanner/scanner_check_invitations_direction.dart';
import 'package:tmo/featuers/explore/presentation/widgets/scanner/scanner_how_many_travelers.dart';
import 'package:tmo/featuers/explore/presentation/widgets/site_preview_modal.dart';
import 'package:tmo/featuers/explore/presentation/widgets/site_preview_modal_free.dart';
class OrganizationDetailScreen extends StatefulWidget {
  static const String name = "OrganizationDetail";

  const OrganizationDetailScreen({super.key});

  @override
  State<OrganizationDetailScreen> createState() =>
      _OrganizationDetailScreenState();
}

class _OrganizationDetailScreenState extends State<OrganizationDetailScreen> {
  bool isEditMode = false;
  bool hasChanges = false;
  int _selectedSegment = 0;
  GetOrganizationDetailData? organizationDetailData;
  List<TmoSites>? siteItems = [];
  List<OrganizationFollowers>? organizationFollowers = [];
  bool _showAllSites = false;
  bool _showAllTravelers = false;
  String? userEmail;
  LatLng? _center = null;
  bool locationPermission = false;
  bool isClickForLocationSetting = false;

  @override
  void initState() {
    super.initState();
    _loadUserEmail();
    _getUserLocation();
    var organizationsId =
        context.read<OrganizationDetailBloc>().organizationsitem?.id ?? 0;
    context
        .read<OrganizationDetailBloc>()
        .add(GetOrganizationDetailEvent(organizationsId));
  }

  void _loadUserEmail() async {
    userEmail = await UserPreferences.getUserEmail();
    setState(() {});
  }

  _getUserLocation() async {
    bool serviceEnabled;
    LocationPermission permission;
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Re-verify after a short delay to prevent transient UI flash
      await Future.delayed(const Duration(milliseconds: 300));
      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        if (mounted) {
          setState(() {
            locationPermission = false;
          });
        }
        isClickForLocationSetting = true;
        context.read<OrganizationDetailBloc>().add(OrganizationGetDefaultLocation());
        return;
      }
    }
    permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      permission = await Geolocator.requestPermission();
      if (permission != LocationPermission.whileInUse &&
          permission != LocationPermission.always) {
        setState(() {
          locationPermission = false;
        });
        return;
      }
    }
    locationPermission = true;
    context.read<OrganizationDetailBloc>().add(OrganizationFetchCurrentLocationEvent());
  }

  @override
  Widget build(BuildContext context) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;
    return BlocConsumer<OrganizationDetailBloc, OrganizationDetailState>(
      builder: (context, state) {
        if (state is OrganizationDetailUpdated) {
          print("object");
        }
        if (state is OrganizationDetailLoading) {
          // Show a loading indicator
          EasyLoading.show(status: 'Loading...'.tr());
        }
        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                customHeader(),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        // Top Section: Architecture Museum Header
                        Stack(
                          children: [
                            // Background Image
                            Container(
                              height: 115,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: (organizationDetailData?.bannerImage?.isNotEmpty ?? false)
                                      ? NetworkImage(organizationDetailData?.bannerImage ?? "")
                                      : const AssetImage('assets/other_images/temp.png') as ImageProvider,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            // Centered Text
                            SizedBox(
                              height: 115,
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment
                                      .center, // Centers vertically
                                  crossAxisAlignment: CrossAxisAlignment
                                      .center, // Aligns horizontally
                                  mainAxisSize: MainAxisSize
                                      .max, // Only takes space required
                                  children: [
                                    Text(
                                      organizationDetailData?.name ?? "",
                                      style:  const TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                        shadows: [
                                          Shadow(
                                            offset: Offset(0, 1),
                                            blurRadius: 3,
                                            color: Colors.black54,
                                          ),
                                          Shadow(
                                            offset: Offset(0, 2),
                                            blurRadius: 6,
                                            color: Colors.black45,
                                          ),
                                        ]
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    Text(
                                      "${organizationDetailData?.city??""} ,${organizationDetailData?.country??""}",
                                      style:  const TextStyle(
                                        fontSize: 17,
                                        color: Colors.white,
                                          shadows: [
                                            Shadow(
                                              offset: Offset(0, 1),
                                              blurRadius: 3,
                                              color: Colors.black54,
                                            ),
                                            Shadow(
                                              offset: Offset(0, 2),
                                              blurRadius: 6,
                                              color: Colors.black45,
                                            ),
                                          ]
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        // Description Section
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Text(organizationDetailData?. description??  "",
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 16,),
                          ),
                        ),

                        // Sites Section
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Column(
                            children: [
                              Text(
                                "sites".tr(),
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "${siteItems?.length} ${"sites".tr()}",
                                style:
                                    const TextStyle(fontSize: 14, color: Colors.grey),
                              ),
                            ],
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: Column(
                            children: [
                              ..._siteBuildGridFromItems(
                                items:
                                    siteItems, // Pass your list of items here
                                maxVisibleItems: 3, // Maximum items to display
                              ),
                            ],
                          ),
                        ),

                        // Travelers Section
                        Column(
                          children: [
                            Text(
                              "travelers".tr(),
                              style: const TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                            Text(
                              "${organizationFollowers?.length} ${"connected".tr()}",
                              style:
                                  const TextStyle(fontSize: 14, color: Colors.grey),
                            ),
                          ],
                        ),

                        // Travelers Icons
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 20, 20, 25),
                          child: Column(
                            children: [
                              ..._travelerBuildGridFromItems(
                                items:
                                    organizationFollowers, // Pass your list of items here
                                maxVisibleItems: 7, // Maximum items to display
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        );
      },
      listener: (BuildContext context, OrganizationDetailState state) {
        EasyLoading.dismiss();
        if (state is AddOrganizationDetailSuccess) {
          final mediaBloc = context.read<OrganizationDetailBloc>();
          organizationDetailData = state.organizationDetailData;
          siteItems?.addAll(state.organizationDetailData?.tmoSites ?? []);
          organizationFollowers?.addAll(
              state.organizationDetailData?.organizationFollowers ?? []);
          EasyLoading.dismiss();
        } else if (state is OrganizationFollowSuccess) {
          showSnackBar(context, state.messageSuccess.toString());
          organizationDetailData?.isFollow =
              !(organizationDetailData!.isFollow ?? false);
        } else if (state is OrganizationSitePreviewByDeeplinkState) {
          EasyLoading.dismiss();
          context.read<OrganizationDetailBloc>().add(
            CheckPaymentStatusOfSiteListEvent(
              CheckPaymentStatusParams(siteId: state.site.tmoSiteId ?? 0),
              state.site,
            ),
          );
        } else if (state is OrganizationFreeSiteState) {
          EasyLoading.dismiss();
          showModalBottomSheet(
            context: context,
            elevation: 4.0,
            useRootNavigator: true,
            enableDrag: false,
            isScrollControlled: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(18),
                topRight: Radius.circular(18),
              ),
            ),
            builder: (context) => BlocProvider<TravellerDialogBloc>(
              create: (context) => GetIt.instance.get<TravellerDialogBloc>(),
              child: FractionallySizedBox(
                heightFactor: 0.68,
                child: SitePreviewModalFree(data: state.item, latlng: _center),
              ),
            ),
          );
        } else if (state is OrganizationCheckPaymentStatusState) {
          EasyLoading.dismiss();
          final item = state.item;
          final sitePaymentStatus = item.paymentStatus == 1;
          bool isPaid = state.response.data?.paymentStatus == 'success';
          final TicketInviteData? paymentData = state.response.data;
          
          if (isPaid) {
            showCustomModalBottomSheet(
              context,
              BlocProvider<TravellerDialogBloc>(
                create: (context) => GetIt.instance.get(),
                child: ScannerCheckInvitationsDirection(
                  data: item,
                  otherData: [
                    {"adult": paymentData?.adults.toString() ?? "0"},
                    {"children": paymentData?.childrens.toString() ?? "0"},
                    {"experienceType": paymentData?.type ?? ""},
                    {"language": paymentData?.siteLanguage.toString() ?? "1"},
                    {"ticketId": paymentData?.id.toString() ?? ""}
                  ],
                  userEmail: userEmail ?? "",
                ),
              ),
            );
          } else {
            if (sitePaymentStatus) {
              showModalBottomSheet(
                context: context,
                elevation: 4.0,
                useRootNavigator: true,
                isDismissible: false,
                enableDrag: false,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(18),
                      topRight: Radius.circular(18)),
                ),
                builder: (context) =>
                    SitePreviewModal(data: item, latlng: _center),
              );
            } else {
              showModalBottomSheet(
                context: context,
                elevation: 4.0,
                useRootNavigator: true,
                isDismissible: false,
                enableDrag: false,
                isScrollControlled: true,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(18),
                      topRight: Radius.circular(18)),
                ),
                builder: (context) => BlocProvider<TravellerDialogBloc>(
                  create: (context) => GetIt.instance.get<TravellerDialogBloc>(),
                  child: FractionallySizedBox(
                    heightFactor: 0.7,
                    child: ScannerHowManyTravelers(
                      data: item,
                      userEmail: userEmail,
                    ),
                  ),
                ),
              );
            }
          }
        }
      },
    );
  }

  Widget customHeader() {
    return SizedBox(
      height: 54,
      child: Stack(
        children: [
          SizedBox(
            width: 80,
            child: TextButton(
              onPressed: () {
                context.pop();
                // final OrganizationDetailBloc = context.read<OrganizationDetailBloc>();
                // final List<dynamic> OrganizationDetailItems = [
                //   OrganizationDetailBloc.selectedFiles, // Local files
                //   (OrganizationDetailBloc
                //       .organizationDocuments), // Online images, or empty list if none
                //   (OrganizationDetailBloc.deleteOrganizationDocuments.isNotEmpty
                //       ? OrganizationDetailBloc.deleteOrganizationDocuments
                //       : []), // Delete Online images
                // ];
                // context.pop(OrganizationDetailItems);
              },
              child: Stack(
                alignment: Alignment.centerLeft,
                children: [
                  const Positioned(
                    left: 0,
                    child: Icon(
                      Icons.arrow_back_ios,
                      color: Colors.blue,
                      size: 18, // Adjust size as per your requirement
                    ),
                  ),
                  Positioned(
                    left: 14, // Offset text a bit to overlap with the icon
                    child: Text(
                      'btn_text_back'.tr(),
                      style: const TextStyle(
                        color: Colors.blue,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: IconButton(onPressed: () async{
                  final value = await showMenu(
                    context: context,
                    position: const RelativeRect.fromLTRB(100, 10, 0, 0),
                    items:  [
                      PopupMenuItem(
                        value: 'connect',
                        padding: EdgeInsets.zero,
                        height: 32,
                        child: Center(
                          child: Text((organizationDetailData?.isFollow ?? false)
                            ? "disconnect".tr()
                          : "connect".tr(),textAlign: TextAlign.center,),
                        )
                      ),
                    ],
                  );

                  if (value == 'connect') {
                              EasyLoading.show(status: 'Processing...'.tr());
                      try {
                        context.read<OrganizationDetailBloc>().add(
                            FlllowOrganizationEvent(
                                context.read<OrganizationDetailBloc>().organizationsitem?.id.toString() ?? "",
                                !(organizationDetailData?.isFollow ?? false)
                            )
                        );
                        // Wait for the operation to complete
                        await Future.delayed(const Duration(milliseconds: 800));
                        EasyLoading.dismiss();
                        if (mounted) {
                          context.pop(true);
                        }
                      } catch (e) {
                        EasyLoading.dismiss();
                        if (mounted) {
                          showSnackBar(context, "Operation failed");
                        }
                      }
                  }
                }, icon: const Icon(Icons.more_horiz,color: Colors.grey,size: 32,))
            
            // Row(
            //   mainAxisSize: MainAxisSize
            //       .min, // Makes the row only as wide as its children
            //   children: [
            //     TextButton(
            //         onPressed: () async {
            //           EasyLoading.show(status: 'Processing...'.tr());
            //           try {
            //             context.read<OrganizationDetailBloc>().add(
            //                 FlllowOrganizationEvent(
            //                     context.read<OrganizationDetailBloc>().organizationsitem?.id.toString() ?? "",
            //                     !(organizationDetailData?.isFollow ?? false)
            //                 )
            //             );

            //             // Wait for the operation to complete
            //             await Future.delayed(const Duration(milliseconds: 800));
            //             EasyLoading.dismiss();
            //             if (mounted) {
            //               context.pop(true);
            //             }
            //           } catch (e) {
            //             EasyLoading.dismiss();
            //             if (mounted) {
            //               showSnackBar(context, "Operation failed");
            //             }
            //           }
            //         },
            //         child: Text(
            //           (organizationDetailData?.isFollow ?? false)
            //               ? "disconnect".tr()
            //               : "connect".tr(),
            //           style: const TextStyle(color: Colors.blue),
            //         ))
            //   ],
            // ),
          ),
        ],
      ),
    );
  }

  List<Widget> _siteBuildGridFromItems({
    required List<TmoSites>? items,
    required int maxVisibleItems,
  }) {
    int totalItems = items?.length ?? 0;
    int visibleItems = _showAllSites ? totalItems : (totalItems > maxVisibleItems ? maxVisibleItems : totalItems);
    bool hasMore = totalItems > maxVisibleItems && !_showAllSites;

    return [
      GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1,
          mainAxisSpacing: 8.0,
          crossAxisSpacing: 8.0,
        ),
        itemCount: visibleItems + (hasMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index < visibleItems) {
            return _buildSiteItem(
              siteItem: items?[index],
              imagePath: items?[index].imageLink ?? '',
              title: items?[index].photoAlbumName ?? '',
              subtitle: items?[index].location ?? '',
            );
          } else {
            return GestureDetector(
              onTap: () {
                setState(() {
                  _showAllSites = true;
                });
              },
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 50),
                  child: Text(
                    "+ ${totalItems - maxVisibleItems} ${"more".tr()}",
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.blueAccent,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            );
          }
        },
      ),
      if (_showAllSites && totalItems > maxVisibleItems)
        TextButton(
          onPressed: () {
            setState(() {
              _showAllSites = false;
            });
          },
          child: Text("show_less".tr()),
        ),
    ];
  }

  Widget _buildSiteItem({
    required TmoSites? siteItem,
    required String imagePath,
    required String title,
    required String subtitle,
  }) {
    return GestureDetector(
      onTap: () {
        if (siteItem?.id != null) {
          context.read<OrganizationDetailBloc>().add(
            OrganizationSiteDeeplinkEvent(siteId: siteItem!.id.toString()),
          );
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 150,
            height: 100,
            child: userProfile(imagePath),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          Text(
            subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _travelerBuildGridFromItems({
    required List<OrganizationFollowers>? items,
    required int maxVisibleItems,
  }) {
    int visibleItems = (items?.length ?? 0) > maxVisibleItems
        ? maxVisibleItems
        : (items?.length ?? 0);

    return [
      GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          childAspectRatio: 1,
          mainAxisSpacing: 40.0,
          crossAxisSpacing: 40.0,
        ),
        itemCount:
            visibleItems + ((items?.length ?? 0) > maxVisibleItems ? 1 : 0),
        itemBuilder: (context, index) {
          if (index < visibleItems) {
            return userProfile(
              items?[index].profileImage ?? '',
            );
          } else {
            return Center(
              child: Text(
                "+ ${(items?.length ?? 0) - maxVisibleItems}",
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.blueAccent,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            );
          }
        },
      ),
    ];
  }

  // Widget for Traveler Icons
  Widget userProfile(String? profileImage) {
    return ((profileImage ?? "") != "")
        ? Image.network(
            (profileImage ?? ""),
            fit: BoxFit.fill,
            loadingBuilder: (BuildContext context, Widget child,
                ImageChunkEvent? loadingProgress) {
              if (loadingProgress == null) return child;
              return Center(
                child: CircularProgressIndicator(
                  color: kCommonButtonBackgroundColor,
                  value: loadingProgress.expectedTotalBytes != null
                      ? loadingProgress.cumulativeBytesLoaded /
                          loadingProgress.expectedTotalBytes!
                      : null,
                ),
              );
            },
          )
        : const CircleAvatar(
            backgroundImage: AssetImage('assets/other_images/user.png'),
          );
  }
}

void showCustomModalBottomSheet(BuildContext context, Widget child) async {
  await showGeneralDialog(
    context: context,
    barrierLabel: "label_barrier".tr(),
    barrierDismissible: false,
    useRootNavigator: true,
    barrierColor: Colors.black.withOpacity(0.5),
    transitionDuration: const Duration(milliseconds: 300),
    pageBuilder: (context, anim1, anim2) {
      return Align(
        alignment: Alignment.bottomCenter,
        child: Material(
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(18),
              topRight: Radius.circular(18),
            ),
          ),
          child: child,
        ),
      );
    },
    transitionBuilder: (context, anim1, anim2, child) {
      return SlideTransition(
        position: Tween(
          begin: const Offset(1, 0), // Start from right
          end: Offset.zero,
        ).animate(anim1),
        child: child,
      );
    },
  );
}
