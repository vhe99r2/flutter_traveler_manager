import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo/featuers/explore/presentation/bloc/explore_bloc.dart';
import 'package:tmo/featuers/traveler_user_detail/data/model/treveler_user_data.dart';
import 'package:tmo/featuers/explore/data/models/tmo_site_near_by_items.dart';
import 'package:tmo/featuers/explore/domain/use_cases/check_payment_status_usecase.dart';
import '../../../../core/constant/colors.dart';
import 'package:tmo/featuers/traveler_user_detail/data/model/TmoSites.dart';
import '../../data/model/TravelersConnected.dart';
import '../bloc/traveler_user_detail_bloc.dart';
import 'package:get_it/get_it.dart';
import '../../../explore/presentation/widgets/site_preview_modal.dart';
import '../../../explore/presentation/widgets/site_preview_modal_free.dart';
import '../../../explore/presentation/widgets/scanner/scanner_check_invitations_direction.dart';
import '../../../explore/presentation/widgets/scanner/scanner_how_many_travelers.dart';
import '../../../explore/presentation/bloc/bottom_sheet/traveller_dialog_bloc.dart';
import '../../../../core/services/sharedPreference.dart';
import '../../../explore/data/models/ticket_invite_response.dart';

class TravelerUserDetailScreen extends StatefulWidget {

  static const String name = "travelerUserDetail";
  final String? userId;
  const TravelerUserDetailScreen({super.key,this.userId});

  @override
  State<TravelerUserDetailScreen> createState() => _TravelerUserDetailScreenState();
}

class _TravelerUserDetailScreenState extends State<TravelerUserDetailScreen> {
  int _selectedSegment = 0;
  TrevelerUserData? trevelerUserData;
  List<TmoSites>? siteItems = [];
  List<TravelersConnected>? organizationFollowers = [];
  bool _showAllSites = false;
  bool _showAllTravelers = false;
  String? userEmail;
  LatLng? _center= null;
  bool locationPermission = false;
  bool isClickForLocationSetting = false;
  @override
  void initState() {
    super.initState();
    _loadUserEmail();
    context
        .read<TravelerUserDetailBloc>()
        .add(GetTravelerUserDetailEvent(int.parse(widget.userId!)));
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
        context.read<TravelerUserDetailBloc>().add(TravelerGetDefaultLocation());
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
    context.read<TravelerUserDetailBloc>().add(TravelerFetchCurrentLocationEvent());

  }


  @override
  Widget build(BuildContext context) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;
    return BlocConsumer<TravelerUserDetailBloc, TravelerUserDetailState>(
      builder: (context, state) {
        if (state is TravelerDetailLoading) {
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
                                  image: (trevelerUserData?.bannerImage?.isNotEmpty ?? false)
                                      ? NetworkImage(trevelerUserData?.bannerImage ?? "")
                                      : const AssetImage('assets/other_images/temp.png') as ImageProvider,
                                  fit: BoxFit.cover,
                                ),
                              ),

                              child: Padding(
                                padding: const EdgeInsets.only(top: 25),
                                child: Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                                      child: SizedBox(
                                        height: 60,
                                        width: 60,
                                        child: Container(
                                          padding: const EdgeInsets.all(2), // Border width
                                          decoration: const BoxDecoration(
                                            color: Colors.white, // Border color
                                            shape: BoxShape.circle,
                                          ),
                                          child: CircleAvatar(
                                            backgroundImage: trevelerUserData?.profileImage!=null
                                                ? NetworkImage(trevelerUserData!.profileImage!)
                                                : AssetImage(
                                                'assets/profile/profile_picture.png'), // Replace with your profile image
                                          ),
                                        ),
                                      ),
                                    ),
                                    Expanded(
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
                                              "${trevelerUserData?.firstName??""} ${trevelerUserData?.lastName??""}",
                                              style: const TextStyle(
                                                fontSize: 22,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white,
                                              ),
                                              textAlign: TextAlign.center,
                                            ),
                                            Text(
                                              trevelerUserData
                                                  ?.countryName ??
                                                  "",
                                              style: const TextStyle(
                                                fontSize: 17,
                                                color: Colors.white,
                                              ),
                                              textAlign: TextAlign.center,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 80),
                                    // Add some padding on the right to balance the layout
                                  ],
                                ),
                              ),
                            ),
                            // Centered Text
                          ],
                        ),
                        // Description Section
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Text(trevelerUserData?.profileSummary??  "",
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
      listener: (BuildContext context, TravelerUserDetailState state) {
        if (state is TravelerDetailLoading) {
            // Loading is handled by builder
        } else if (state is TravelerUserDetailSuccessState) {
          EasyLoading.dismiss();
          trevelerUserData=state.response.data;
          siteItems=trevelerUserData?.tmoSites;
          organizationFollowers=trevelerUserData?.travelersConnected;
        } else if (state is TravelerSitePreviewByDeeplinkState) {
          EasyLoading.dismiss();
          context.read<TravelerUserDetailBloc>().add(
            CheckPaymentStatusOfSiteListEvent(
              CheckPaymentStatusParams(siteId: state.site.tmoSiteId ?? 0),
              state.site,
            ),
          );
        } else if (state is TravelerFreeSiteState) {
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
        } else if (state is TravelerCheckPaymentStatusState) {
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
                // final travelersItemBloc = context.read<TravelersItemBloc>();
                // final List<dynamic> travelersItemItems = [
                //   TravelersItemBloc.selectedFiles, // Local files
                //   (TravelersItemBloc
                //       .organizationDocuments), // Online images, or empty list if none
                //   (TravelersItemBloc.deleteOrganizationDocuments.isNotEmpty
                //       ? TravelersItemBloc.deleteOrganizationDocuments
                //       : []), // Delete Online images
                // ];
                context.pop();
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
          Center(
            child: Text("",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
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
              siteItem: items![index],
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
    required TmoSites siteItem,
    required String imagePath,
    required String title,
    required String subtitle,
  }) {
    return GestureDetector(
      onTap: () {
        if (siteItem.id != null) {
          context.read<TravelerUserDetailBloc>().add(
            TravelerSiteDeeplinkEvent(siteId: siteItem.id?.toString() ?? "")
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
    required List<TravelersConnected>? items,
    required int maxVisibleItems,
  }) {
    int totalItems = items?.length ?? 0;
    int visibleItems = _showAllTravelers ? totalItems : (totalItems > maxVisibleItems ? maxVisibleItems : totalItems);
    bool hasMore = totalItems > maxVisibleItems && !_showAllTravelers;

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
        itemCount: visibleItems + (hasMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index < visibleItems) {
            return travelerUserrProfile(
                items?[index].consumerDetails?[0].profileImage ?? ''
            );
          } else {
            return GestureDetector(
              onTap: () {
                setState(() {
                  _showAllTravelers = true;
                });
              },
              child: Center(
                child: Text(
                  "+ ${totalItems - maxVisibleItems}",
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.blueAccent,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }
        },
      ),
      if (_showAllTravelers && totalItems > maxVisibleItems)
        TextButton(
          onPressed: () {
            setState(() {
              _showAllTravelers = false;
            });
          },
          child: Text("show_less".tr()),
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



  // Widget for Traveler Icons
  Widget travelerUserrProfile(String? profileImage, {double size = 72}) {
    final url = profileImage?.trim() ?? "";

    if (url.isEmpty) {
      return CircleAvatar(
        radius: size / 2,
        backgroundImage: const AssetImage('assets/profile/profile_picture.png'),
      );
    }

    return CircleAvatar(
      radius: size / 2,
      backgroundColor: Colors.grey.shade200,
      child: ClipOval(
        child: CachedNetworkImage(
          imageUrl: url,
          width: size,
          height: size,
          fit: BoxFit.cover,
          placeholder: (_, __) => Center(
            child: SizedBox(
              width: size * 0.4,
              height: size * 0.4,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
          errorWidget: (_, __, ___) => const CircleAvatar(
            backgroundImage: AssetImage('assets/profile/profile_picture.png'),
          ),
        ),
      ),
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
