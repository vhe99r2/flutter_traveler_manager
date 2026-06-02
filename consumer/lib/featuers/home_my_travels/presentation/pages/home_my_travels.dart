import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo/core/extension/color_code_extension.dart';
import 'package:tmo/core/extension/number_extension.dart';
import 'package:tmo/core/util/map_utils.dart';
import 'package:tmo/featuers/explore/presentation/widgets/custom_marker.dart';
import 'package:tmo/featuers/explore/presentation/widgets/widget_to_map_icon.dart';
import 'package:tmo/featuers/home_my_travels/domain/usecases/get_home_my_travels_usecases.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../data/models/home_my_travels_items.dart';
import '../bloc/home_my_travels_bloc.dart';
import '../bloc/home_my_travels_event.dart';
import '../bloc/home_my_travels_state.dart';
import '../widgets/custom_seletced_marker.dart';

class HomeMyTravelsScreen extends StatefulWidget {
  static const String name = "HomeMyTravels";
  const HomeMyTravelsScreen({super.key});

  @override
  State<HomeMyTravelsScreen> createState() => _HomeMyTravelsScreenState();
}

class _HomeMyTravelsScreenState extends State<HomeMyTravelsScreen> {
  late GoogleMapController _mapController;
  bool _isFirstSliderInteraction = true;
  // Changed slider logic - now based on site index instead of year
  double _sliderValue = 0;
  int _currentSiteIndex = 0;
  List<HomeMyTravelsItems> _sortedSites = []; // Sites sorted by visit date

  LatLng _center = const LatLng(30.666373, 76.63552);
  List<HomeMyTravelsItems> _homeMyTravelsItems = [];
  HomeMyTravelsItems? _selectedItem;
  String? _selectedMarkerId;

  final Set<Marker> _markers = {};
  final Map<String, BitmapDescriptor> _cachedSelectedIcons = {};
  final Map<String, BitmapDescriptor> _cachedUnselectedIcons = {};

  @override
  void initState() {
    super.initState();
    context.read<HomeMyTravelsBloc>()
      ..add(FetchCurrentLocationMyTravelsEvent())
      ..add(GetHomeMyTravelsEvent(GetHomeMyTravelsParams(year: "")));
    // _initializeScreen();
  }

  @override
  void dispose() {
    super.dispose();
    EasyLoading.dismiss();
  }
  // void _initializeScreen() {
  //
  // }

  // Sort sites by visit date and prepare slider
  // void _prepareSitesAndSlider() {
  //   final highlightedSites = _homeMyTravelsItems
  //       .where((site) => site.isHighlighted == true)
  //       .toList();
  //   debugPrint('All image links for markers:');
  //   for (var site in highlightedSites) {
  //     debugPrint('Site ID: ${site.tmoSiteId}, Image: ${site.imageLink}');
  //   }
  //   // Sort sites by visit date (earliest first)
  //   highlightedSites.sort((a, b) {
  //     if (a.visitedYear == null || a.visitedYear.toString().isEmpty) return 1;
  //     if (b.visitedYear == null || b.visitedYear.toString().isEmpty) return -1;
  //
  //     try {
  //       final dateA = DateTime.parse(a.visitedYear.toString()!);
  //       final dateB = DateTime.parse(b.visitedYear.toString());
  //       return dateA.compareTo(dateB);
  //     } catch (e) {
  //       return 0;
  //     }
  //   });
  //
  //   setState(() {
  //     _sortedSites = highlightedSites;
  //     _sliderValue = 0;
  //     _currentSiteIndex = 0;
  //
  //     // Auto-select first site if available
  //     if (_sortedSites.isNotEmpty) {
  //       _selectedItem = _sortedSites.first;
  //       _selectedMarkerId = _sortedSites.first.tmoSiteId.toString();
  //     }
  //   });
  // }

  // void _prepareSitesAndSlider() {
  //   final highlightedSites = _homeMyTravelsItems
  //       .where((site) => site.isHighlighted == true)
  //       .toList();
  //
  //   // Sort sites by visitedYear (ascending order)
  //   highlightedSites.sort((a, b) {
  //     if (a.visitedYear == null) return 1; // nulls go to end
  //     if (b.visitedYear == null) return -1; // nulls go to end
  //     return a.visitedYear!.compareTo(b.visitedYear!);
  //   });
  //
  //   setState(() {
  //     _sortedSites = highlightedSites;
  //     _sliderValue = 0;
  //     _currentSiteIndex = 0;
  //
  //     // Auto-select first site if available
  //     if (_sortedSites.isNotEmpty) {
  //       _selectedItem = _sortedSites.first;
  //       _selectedMarkerId = _sortedSites.first.tmoSiteId.toString();
  //     }
  //   });
  // }
  void _prepareSitesAndSlider() {
    final highlightedSites = _homeMyTravelsItems
        .where((site) => site.isHighlighted == true)
        .toList();

    // Sort sites by visitedYear (ascending order)
    highlightedSites.sort((a, b) {
      if (a.visitedYear == null) return 1; // nulls go to end
      if (b.visitedYear == null) return -1; // nulls go to end
      return a.visitedYear!.compareTo(b.visitedYear!);
    });

    setState(() {
      _sortedSites = highlightedSites;
      _sliderValue = 0;
      _currentSiteIndex = 0;

      // Auto-select first site if available
      if (_sortedSites.isNotEmpty) {
        _selectedItem = _sortedSites.first;
        _selectedMarkerId = _sortedSites.first.tmoSiteId.toString();
      } else {
        _selectedItem = null;
        _selectedMarkerId = null;
      }
    });
  }
  Future<void> _createMarkers() async {
    final newMarkers = <Marker>{};
    final allLocations = <LatLng>[];

    // Add current location marker
  //  newMarkers.add(await _createCurrentLocationMarker());
    allLocations.add(_center);

    // Only add site markers and adjust camera if we have sites
    if (_sortedSites.isNotEmpty) {
      final defaultIcon = await _getDefaultIcon();
      for (final site in _sortedSites) {
        final position = LatLng(site.latitude ?? 0.0, site.longitude ?? 0.0);
        allLocations.add(position);

        newMarkers.add(Marker(
          markerId: MarkerId(site.tmoSiteId.toString()),
          position: position,
          icon: defaultIcon,
          onTap: () => _onMarkerTap(site),
        ));
      }

      // Update camera bounds to include all locations
      final bounds = _calculateBounds(allLocations);
      _mapController.animateCamera(
        CameraUpdate.newLatLngBounds(bounds, 100),
      );

      // Load custom icons asynchronously
      _loadCustomIcons(_sortedSites);
    } else {
      // When no sites, just show current location at a reasonable zoom level
      _mapController.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target: _center,
            zoom: 1.0, // Keep the initial zoom level
          ),
        ),
      );
    }

    setState(() {
      _markers.clear();
      _markers.addAll(newMarkers);
    });
  }
  // Future<void> _createMarkers() async {
  //   if (_sortedSites.isEmpty) return;
  //
  //   final newMarkers = <Marker>{};
  //   final allLocations = <LatLng>[];
  //
  //   // Add current location marker
  //   newMarkers.add(await _createCurrentLocationMarker());
  //   allLocations.add(_center);
  //
  //   // Add site markers
  //   final defaultIcon = await _getDefaultIcon();
  //   for (final site in _sortedSites) {
  //     final position = LatLng(site.latitude ?? 0.0, site.longitude ?? 0.0);
  //     allLocations.add(position);
  //
  //     newMarkers.add(Marker(
  //       markerId: MarkerId(site.tmoSiteId.toString()),
  //       position: position,
  //       icon: defaultIcon,
  //       onTap: () => _onMarkerTap(site),
  //     ));
  //   }
  //
  //   setState(() {
  //     _markers.clear();
  //     _markers.addAll(newMarkers);
  //   });
  //
  //   // Update camera bounds
  //   if (allLocations.isNotEmpty) {
  //     final bounds = _calculateBounds(allLocations);
  //     _mapController.animateCamera(
  //       CameraUpdate.newLatLngBounds(bounds, 100),
  //     );
  //   }
  //
  //   // Load custom icons asynchronously
  //   _loadCustomIcons(_sortedSites);
  // }

  Future<Marker> _createCurrentLocationMarker() async {
    return Marker(
      markerId: const MarkerId('current_location'),
      position: _center,
      icon: await BitmapDescriptor.fromAssetImage(
        const ImageConfiguration(size: Size(16, 16)),
        'assets/icons/location_current_pin.png',
      ),
      infoWindow: const InfoWindow(title: 'Current Location'),
    );
  }

  Future<BitmapDescriptor> _getDefaultIcon() async {
    return await BitmapDescriptor.fromAssetImage(
      const ImageConfiguration(size: Size(48, 48)),
      'assets/icons/location_pin.png',
    );
  }

  void _loadCustomIcons(List<HomeMyTravelsItems> sites) {
    for (final site in sites) {
      if (_isValidImageUrl(site.imageLink)) {
        _loadMarkerIcon(site);
      }
    }
  }

  Future<void> _loadMarkerIcon(HomeMyTravelsItems site) async {
    try {
      final markerId = site.tmoSiteId.toString();
      if (_cachedSelectedIcons.containsKey(markerId)) {
        debugPrint('Marker icon already cached for site ID: $markerId');
        return;
      }
      debugPrint('Loading marker icon for site ID: $markerId, URL: ${site.imageLink}');
      final imageBytes = await _getBytesFromUrl(site.imageLink!, 100);
      if (imageBytes == null) {
        debugPrint('Failed to load image bytes for site ID: $markerId');
        return;
      }
      final selectedIcon = await _createCustomMarkerIcon(imageBytes, true);
      final unselectedIcon = await _createCustomMarkerIcon(imageBytes, false);

      _cachedSelectedIcons[markerId] = selectedIcon;
      _cachedUnselectedIcons[markerId] = unselectedIcon;
      debugPrint('Successfully loaded and cached icon for site ID: $markerId');
      _updateMarkerIcon(site);
    } catch (e) {
      debugPrint('Error loading marker icon: $e');
    }
  }

  Future<BitmapDescriptor> _createCustomMarkerIcon(
      Uint8List imageBytes,
      bool isSelected,
      ) async {
    return await _createMarkerWidget(
        isSelected?CustomSelectedMarker(imagePath: imageBytes) :CustomMarker(imagePath: imageBytes),
      isSelected,
    ).toBitmapDescriptor(
      logicalSize:  isSelected? const Size(45, 45):const Size(30, 30),
      imageSize:  isSelected?const Size(70, 70):const Size(60, 60),
    );
  }
  void _updateMarkerIcon(HomeMyTravelsItems site) {
    final markerId = site.tmoSiteId.toString();
    final isSelected = markerId == _selectedMarkerId;
    final icon = isSelected
        ? _cachedSelectedIcons[markerId]
        : _cachedUnselectedIcons[markerId];

    if (icon == null) return;

    final updatedMarker = Marker(
      markerId: MarkerId(markerId),
      position: LatLng(site.latitude ?? 0.0, site.longitude ?? 0.0),
      icon: icon,
      onTap: () => _onMarkerTap(site),
    );

    setState(() {
      _markers.removeWhere((marker) => marker.markerId.value == markerId);
      _markers.add(updatedMarker);
    });
  }

  void _onMarkerTap(HomeMyTravelsItems site) {
    // Find the index of tapped site in sorted list
    final siteIndex = _sortedSites.indexWhere((s) => s.tmoSiteId == site.tmoSiteId);

    if (siteIndex != -1) {
      setState(() {
        _currentSiteIndex = siteIndex;
        _sliderValue = siteIndex.toDouble();
        _selectedMarkerId = site.tmoSiteId.toString();
        _selectedItem = site;
      });
      _updateAllMarkerStates();
      _moveCameraToSite(site);
    }
  }

  void _updateAllMarkerStates() {
    for (final site in _sortedSites) {
      final markerId = site.tmoSiteId.toString();
      if (_cachedSelectedIcons.containsKey(markerId)) {
        _updateMarkerIcon(site);
      }
    }
  }

  // New method to handle slider changes
  void _onSliderChange(double value) {
    final newIndex = value.round();
    if (newIndex >= 0 && newIndex < _sortedSites.length) {
      final selectedSite = _sortedSites[newIndex];

      setState(() {
        _sliderValue = value;
        _sliderValue = value;
        _currentSiteIndex = newIndex;
        _selectedMarkerId = selectedSite.tmoSiteId.toString();
        _selectedItem = selectedSite;
      });

      _updateAllMarkerStates();
      _moveCameraToSite(selectedSite);

      // Animate camera to selected site
      _mapController.animateCamera(
        CameraUpdate.newLatLng(
            LatLng(selectedSite.latitude ?? 0.0, selectedSite.longitude ?? 0.0)
        ),
      );
    }
  }
  void _moveCameraToSite(HomeMyTravelsItems site) {
    final position = LatLng(site.latitude ?? 0.0, site.longitude ?? 0.0);

    _mapController.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: position,
          zoom: 14.0, // Adjust this zoom level as needed
        ),
      ),
    );
  }
  LatLngBounds _calculateBounds(List<LatLng> locations) {
    double minLat = locations.first.latitude;
    double maxLat = locations.first.latitude;
    double minLng = locations.first.longitude;
    double maxLng = locations.first.longitude;

    for (final location in locations) {
      minLat = min(minLat, location.latitude);
      maxLat = max(maxLat, location.latitude);
      minLng = min(minLng, location.longitude);
      maxLng = max(maxLng, location.longitude);
    }

    return LatLngBounds(
      northeast: LatLng(maxLat, maxLng),
      southwest: LatLng(minLat, minLng),
    );
  }

  Widget _createMarkerWidget(Widget child, bool isSelected) {
    final shouldRotate = Platform.isAndroid && isSelected;

    return Transform.rotate(
      angle:  0.0,
      // angle: shouldRotate ? 0.0 : 0.0,

      child: ColorFiltered(
        colorFilter: isSelected
            ? const ColorFilter.mode(Colors.transparent, BlendMode.color)
            : const ColorFilter.matrix(<double>[
          0.2126, 0.7152, 0.0722, 0, 0,
          0.2126, 0.7152, 0.0722, 0, 0,
          0.2126, 0.7152, 0.0722, 0, 0,
          0, 0, 0, 1, 0,
        ]),
        child: Opacity(
          opacity: isSelected ? 1.0 : 0.4,
          child: child,
        ),
      ),
    );
  }
  Future<Uint8List?> _getBytesFromUrl(String url, int width) async {
    try {
      // Check if URL ends with .glb
      if (url.toLowerCase().endsWith('.glb')) {
        // Load default image for GLB files
        final byteData = await rootBundle.load('assets/other_images/default3d.png');
        return byteData.buffer.asUint8List();
      } else {
        // Original handling for standard images
        final data = await NetworkAssetBundle(Uri.parse(url)).load(url);
        final codec = await ui.instantiateImageCodec(
          data.buffer.asUint8List(),
          targetWidth: width,
        );
        final frameInfo = await codec.getNextFrame();
        return (await frameInfo.image.toByteData(format: ui.ImageByteFormat.png))
            ?.buffer
            .asUint8List();
      }
    } catch (e) {
      debugPrint('Error loading image from URL: $e');
      return null;
    }
  }

  bool _isValidImageUrl(String? url) {
    final isValid = url != null &&
        url.isNotEmpty &&
        (url.endsWith('.png') || url.endsWith('.jpg') || url.endsWith('.jpeg') || url.endsWith('.glb'));

    if (!isValid) {
      debugPrint('Invalid image URL: $url');
    }

    return isValid;
  }

  String _formatVisitDate(String dateString) {
    if (dateString.isEmpty) return "";
    try {
      final date = DateTime.parse(dateString);
      return "${date.year}/${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}";
    } catch (e) {
      return dateString;
    }
  }

  // Get earliest and latest visit years
  // String _getEarliestYear() {
  //   if (_sortedSites.isEmpty) return "2024";
  //
  //   final firstSite = _sortedSites.first;
  //   if (firstSite.visitedYear == null || firstSite.visitedYear.toString().isEmpty) return "2024";
  //
  //   try {
  //     final date = DateTime.parse(firstSite.visitedYear.toString());
  //     return date.year.toString();
  //   } catch (e) {
  //     return "2024";
  //   }
  // }

  // String _getLatestYear() {
  //   if (_sortedSites.isEmpty) return "2025";
  //
  //   final lastSite = _sortedSites.last;
  //   if (lastSite.visitedYear == null || lastSite.visitedYear.toString().isEmpty) return "2025";
  //
  //   try {
  //     final date = DateTime.parse(lastSite.visitedYear.toString());
  //     return date.year.toString();
  //   } catch (e) {
  //     return "2025";
  //   }
  // }

  // Get earliest and latest visit years from visitedYear
  String _getEarliestYear() {
    if (_sortedSites.isEmpty) return "";

    // Find the minimum visitedYear
    num? minYear;
    for (final site in _sortedSites) {
      if (site.visitedYear != null) {
        if (minYear == null || site.visitedYear! < minYear) {
          minYear = site.visitedYear;
        }
      }
    }

    return minYear?.toString() ?? "";
  }

  String _getLatestYear() {
    if (_sortedSites.isEmpty) return "";

    // Find the maximum visitedYear
    num? maxYear;
    for (final site in _sortedSites) {
      if (site.visitedYear != null) {
        if (maxYear == null || site.visitedYear! > maxYear) {
          maxYear = site.visitedYear;
        }
      }
    }

    return maxYear?.toString() ?? "";
  }
  Widget _buildSelectedItemInfo(bool isLightMode) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          _getSelectedItemYear(),
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: isLightMode ? Colors.black : Colors.white,
          ),
        ),
        5.heightBox,
        Text(
          _selectedItem?.siteAddress ?? "",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: isLightMode
                ? HexColor.fromHex("#707070")
                : HexColor.fromHex("#A0A0A0"),
          ),
        ),
        5.heightBox,
        Text(
          "${_selectedItem?.photoAlbumName ?? ""} by ${_selectedItem?.companyName ?? ""}",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.normal,
            color: isLightMode
                ? HexColor.fromHex("#707070")
                : HexColor.fromHex("#A0A0A0"),
          ),
        ),
        5.heightBox,
        Text(
          "${"traveled_on".tr()} ${_formatVisitDate(_selectedItem?.visitedAt ?? "")}",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.normal,
            color: isLightMode
                ? HexColor.fromHex("#505050")
                : HexColor.fromHex("#B0B0B0"),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeMyTravelsBloc, HomeMyTravelsState>(
      listener: _handleStateChanges,
      builder: (context, state) {
        if (state is HomeMyTravelsInitial || state is HomeMyTravelsLoading) {
          EasyLoading.show(status: 'Loading...');
        } else {
          EasyLoading.dismiss();
        }

        if (state is HomeMyTravelsFailure) {
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBar(context,
                "No Internet Available, Please check your internet connection");
          } else if (state.failure is CacheFailure) {
            // Handle if needed
          }
        }

        return Scaffold(
          body: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                _buildTitle(),
                _buildSiteCounter(),
                10.heightBox,
                _buildMap(),
                _buildBottomControls(),
              ],
            ),
          ),
        );
      },
    );
  }

  void _handleStateChanges(BuildContext context, HomeMyTravelsState state) {
    EasyLoading.dismiss();

    if (state is FetchCurrentLocationMyTravelsState) {
      setState(() {
        _center = LatLng(
          state.currentPosition.latitude,
          state.currentPosition.longitude,
        );
      });
      _createMarkers();
    } else if (state is GetHomeMyTravelsSuccess) {
      final data = state.getHomeMyTravelsResponse.data;
      setState(() {
        _homeMyTravelsItems = data?.sites ?? [];

        // Reset selection
        _selectedMarkerId = null;
        _selectedItem = null;

        // Clear caches
        _cachedSelectedIcons.clear();
        _cachedUnselectedIcons.clear();
      });

      _prepareSitesAndSlider(); // Prepare sorted sites and slider
      _createMarkers();
    }
    // Removed UpdateSliderChangeState handler as we no longer need it
  }

  Widget _buildTitle() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
      child: Text(
        "${"my_travels".tr()} ",
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // Widget _buildSiteCounter() {
  //   final highlightedCount = _homeMyTravelsItems
  //       .where((item) => item.isHighlighted == true).length;
  //
  //   if (highlightedCount == 0) return const SizedBox.shrink();
  //
  //   return Center(
  //     child: Text(
  //       '$highlightedCount ${"sites_visited".tr()}',
  //       textAlign: TextAlign.center,
  //       style: const TextStyle(
  //         fontSize: 20,
  //         fontWeight: FontWeight.bold,
  //       ),
  //       overflow: TextOverflow.ellipsis,
  //       maxLines: 1,
  //     ),
  //   );
  // }
  Widget _buildSiteCounter() {
    final highlightedCount = _homeMyTravelsItems
        .where((item) => item.isHighlighted == true).length;

    return Center(
      child: Text(
        '$highlightedCount ${"sites_visited".tr()}',
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        overflow: TextOverflow.ellipsis,
        maxLines: 1,
      ),
    );
  }
  String _getSelectedItemYear() {
    final visitedAt = _selectedItem?.visitedYear;
    if (visitedAt == null || visitedAt.toString().isEmpty) return "";
    try {
     // final date = DateTime.parse(visitedAt.toString());
      return visitedAt.toString();
    } catch (e) {
      return "";
    }
  }
  Widget _buildMap() {
    return Expanded(
      child: GoogleMap(
        onMapCreated: (controller) {
          _mapController = controller;
          _createMarkers();
        },
        initialCameraPosition: CameraPosition(
          target: _center,
          zoom: 8.0,
        ),
        markers: _markers,
        mapType: MapType.normal,
        style: MapUtils.mapStyleWhite,
        myLocationEnabled: true,
      ),
    );
  }
  // Widget _buildBottomControls() {
  //   final isLightMode = Theme.of(context).brightness == Brightness.light;
  //
  //   return Padding(
  //     padding: const EdgeInsets.only(top: 20, bottom: 15),
  //     child: Column(
  //       children: [
  //         if (_selectedItem != null) _buildSelectedItemInfo(isLightMode),
  //         _buildSlider(),
  //         _buildSliderLabels(),
  //       ],
  //     ),
  //   );
  // }
  Widget _buildBottomControls() {
    final isLightMode = Theme.of(context).brightness == Brightness.light;
    final hasSites = _sortedSites.isNotEmpty;

    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 15),
      child: Column(
        children: [
          if (hasSites && _selectedItem != null)
            _buildSelectedItemInfo(isLightMode),
          if (!hasSites)
            _buildNoSitesMessage(isLightMode),
          if (hasSites) _buildSlider(),
          if (hasSites) _buildSliderLabels(),
        ],
      ),
    );
  }

  // Add a new method to display message when no sites are visited
  Widget _buildNoSitesMessage(bool isLightMode) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
      child: Column(
        children: [
          Icon(
            Icons.location_off,
            size: 50,
            color: isLightMode ? Colors.grey[400] : Colors.grey[600],
          ),
          const SizedBox(height: 15),
          Text(
            "no_sites_visited".tr(),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: isLightMode ? Colors.grey[600] : Colors.grey[400],
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "start_exploring_prompt".tr(),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: isLightMode ? Colors.grey[500] : Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }

  // Widget _buildSlider() {
  //   if (_sortedSites.isEmpty) return const SizedBox.shrink();
  //
  //   return Slider(
  //     activeColor: Colors.blue,
  //     value: _sliderValue,
  //     min: 0,
  //     max: (_sortedSites.length - 1).toDouble(),
  //     divisions: _sortedSites.length > 1 ? _sortedSites.length - 1 : 1,
  //     // label: _selectedItem?.photoAlbumName ?? '',
  //     onChangeEnd: (value) {
  //       if (_isFirstSliderInteraction) {
  //         final index = value.round();
  //         if (index >= 0 && index < _sortedSites.length) {
  //           _onMarkerTap(_sortedSites[index]);
  //         }
  //         _isFirstSliderInteraction = false;
  //       }
  //     },
  //     onChanged: _onSliderChange,
  //   );
  // }

  Widget _buildSlider() {
    if (_sortedSites.isEmpty) return const SizedBox.shrink();

    return Slider(
      activeColor: Colors.blue,
      value: _sliderValue,
      min: 0,
      max: (_sortedSites.length - 1).toDouble(),
      divisions: _sortedSites.length > 1 ? _sortedSites.length - 1 : 1,
      onChangeEnd: (value) {
        if (_isFirstSliderInteraction) {
          final index = value.round();
          if (index >= 0 && index < _sortedSites.length) {
            _onMarkerTap(_sortedSites[index]);
          }
          _isFirstSliderInteraction = false;
        }
      },
      onChanged: _onSliderChange,
    );
  }

  Widget _buildSliderLabels() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(_getEarliestYear()),
          // Text("${_currentSiteIndex + 1}/${_sortedSites.length}"),
          Text(_getLatestYear()),
        ],
      ),
    );
  }
  Widget _buildHeader() {
    return SizedBox(
      height: 40,
      child: Align(
        alignment: Alignment.centerLeft,
        child: SizedBox(
          width: 90,
          child: TextButton(
            onPressed: () => context.pop(),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.arrow_back_ios, color: Colors.blue, size: 18),
                Text(
                  'btn_text_back'.tr(),
                  style: const TextStyle(
                    color: Colors.blue,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}