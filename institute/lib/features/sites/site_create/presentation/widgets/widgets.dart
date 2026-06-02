import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:geocoding/geocoding.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/CreateSiteParams.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo_institution/features/sites/site_create/domain/usecases/get_site_name_avaiablity_usecases.dart';
import 'package:tmo_institution/features/sites/site_create/presentation/bloc/site_create_bloc.dart';
import 'package:tmo_institution/features/sites/site_create/presentation/bloc/site_create_event.dart';
import 'package:tmo_institution/features/sites/site_create/presentation/bloc/site_create_state.dart';
import 'package:tmo_institution/features/sites/site_create/presentation/pages/site_langauge_screen.dart';
import 'package:tmo_institution/features/sites/site_create/presentation/pages/site_region_level_screen.dart';
import 'package:tmo_institution/features/sites/site_duplicate/data/models/language/language_data_items.dart';
import 'package:tmo_institution/features/sites/site_select_media/presentation/pages/site_select_media_screen.dart';
import 'package:tmo_institution/features/sites/specific_users/data/models/SpecificUserData.dart';
import 'package:tmo_institution/features/sites/specific_users/presentation/pages/specific_user_list_screen.dart';
import 'package:tmo_institution/widgets/LocationServicesComponent.dart';
import 'package:tmo_institution/widgets/common_class.dart';
import 'package:tmo_institution/widgets/site_create/site_create_bottom_dot.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/extension/color_code_extension.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../data/models/region_level/region_level_data_items.dart';

class SiteCreateViewScreen extends StatefulWidget {
  static const String name = "SiteCreateView";

  const SiteCreateViewScreen({super.key});

  @override
  _SiteCreateViewScreenState createState() => _SiteCreateViewScreenState();
}

class _SiteCreateViewScreenState extends State<SiteCreateViewScreen> {
  final _formKey = GlobalKey<FormState>();
  bool isEditMode = false;
  String _location = 'indoors'.tr();
  bool _isLocationIndoor = true;
  bool isAnyThingUpdate = false;
  String _access = 'this_organization'.tr();
  String content_type = 'standard';
  LatLng? selectedLatLng = const LatLng(30.6747856, 76.56558);
  LatLng? currentLatLng= null;
  LatLng? onMapSelectedLastLocation=null;
  LocationSelectionType? selectionLocationType= LocationSelectionType.currentGPS;
  bool multilingual = true;
  bool isChildSite = false;
  bool isLocationRegionally = false;
  String childSite = 'adults'.tr();
  RegionLevelDataItems? regionLevelDataItems;
  LanguageDataItems? languageDataItems;

  final List<SpecificUserData> selectedUserList = <SpecificUserData>[];
  final TextEditingController _siteNameController = TextEditingController();
  final TextEditingController _sitDescriptionController = TextEditingController();
  final TextEditingController _sitRegionNameController = TextEditingController();


  @override
  void initState() {
    super.initState();
    isLocationRegionally=context.read<BottomNavigationBloc>().isRegionally;
    currentLatLng=context.read<BottomNavigationBloc>().currentLocation;
    selectedLatLng=currentLatLng ;
    print("Status--->${isLocationRegionally}");
    if(isLocationRegionally){
      _location = 'regionally'.tr();
    }
    _checkLocationPermission();
    print("Site id  --- ${context.read<SiteCreateBloc>().siteId}");
    int? siteId= context.read<SiteCreateBloc>().siteId;
    if(siteId!=null&&siteId>0){
      isEditMode=true;
      context.read<SiteCreateBloc>().add(GetSiteCreateDetailEvent(siteId));
    }

  }
  Future<Map<String, dynamic>?> _getAddressComponentsFromLatLng(LatLng latLng) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        latLng.latitude,
        latLng.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark placemark = placemarks[0];

        // Create address components map
        Map<String, dynamic> addressComponents = {};

        if (placemark.locality != null && placemark.locality!.isNotEmpty) {
          addressComponents['locality'] = {
            "long_name": placemark.locality!,
            "short_name": placemark.locality!,
            "types": "locality"
          };
        }

        if (placemark.subLocality != null && placemark.subLocality!.isNotEmpty) {
          addressComponents['sublocality'] = {
            "long_name": placemark.subLocality!,
            "short_name": placemark.subLocality!,
            "types": "sublocality"
          };
        }

        if (placemark.administrativeArea != null && placemark.administrativeArea!.isNotEmpty) {
          addressComponents['administrative_area_level_1'] = {
            "long_name": placemark.administrativeArea!,
            "short_name": placemark.administrativeArea!,
            "types": "administrative_area_level_1"
          };
        }

        if (placemark.subAdministrativeArea != null && placemark.subAdministrativeArea!.isNotEmpty) {
          addressComponents['administrative_area_level_2'] = {
            "long_name": placemark.subAdministrativeArea!,
            "short_name": placemark.subAdministrativeArea!,
            "types": "administrative_area_level_2"
          };
        }

        if (placemark.country != null && placemark.country!.isNotEmpty) {
          addressComponents['country'] = {
            "long_name": placemark.country!,
            "short_name": placemark.country!,
            "types": ["country"]
          };
        }
        print("Geocoding result for ${latLng.latitude}, ${latLng.longitude}:");
        print("Locality: ${placemark.locality}");
        print("SubAdmin: ${placemark.subAdministrativeArea}");
        print("Admin: ${placemark.administrativeArea}");
        print("Country: ${placemark.country}");
        print("Full address: ${placemark.toJson()}");
        return addressComponents;
      }
    } catch (e) {
      print("Geocoding error: $e");
    }
    return null;
  }
  Widget _buildRegionNameDropdown() {
    return FutureBuilder<Map<String, dynamic>?>(
      future: selectedLatLng != null
          ? _getAddressComponentsFromLatLng(selectedLatLng!)
          : Future.value(null),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const CircularProgressIndicator();
        }

        if (snapshot.hasError || !snapshot.hasData || snapshot.data!.isEmpty) {
          return const SizedBox.shrink();
        }

        final addressComponents = snapshot.data!;
        List<Map<String, dynamic>> availableOptions = [];

        if (addressComponents.containsKey('locality')) {
          availableOptions.add({
            'type': 'locality',
            'name': addressComponents['locality']['long_name'],
            'component': addressComponents['locality']
          });
        }
        if (addressComponents.containsKey('sublocality')) {
          availableOptions.add({
            'type': 'sublocality',
            'name': addressComponents['sublocality']['long_name'],
            'component': addressComponents['sublocality']
          });
        }
        if (addressComponents.containsKey('administrative_area_level_1')) {
          availableOptions.add({
            'type': 'administrative_area_level_1',
            'name': addressComponents['administrative_area_level_1']['long_name'],
            'component': addressComponents['administrative_area_level_1']
          });
        }
        if (addressComponents.containsKey('administrative_area_level_2')) {
          availableOptions.add({
            'type': 'administrative_area_level_2',
            'name': addressComponents['administrative_area_level_2']['long_name'],
            'component': addressComponents['administrative_area_level_2']
          });
        }

        return ButtonTheme(
          alignedDropdown: true,
          child: DropdownButtonFormField<String>(
            value: _sitRegionNameController.text.isNotEmpty
                ? availableOptions.firstWhere(
                  (option) => option['name'] == _sitRegionNameController.text,
              orElse: () => {'type': '', 'name': ''},
            )['type'].isNotEmpty
                ? "${availableOptions.firstWhere((option) => option['name'] == _sitRegionNameController.text)['type']}:${_sitRegionNameController.text}"
                : null
                : null,
            decoration: InputDecoration(
              labelText: 'Region Name',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
            isExpanded: true,
            items: availableOptions.map((option) {
              return DropdownMenuItem<String>(
                value: "${option['type']}:${option['name']}", // Unique value
                child: Container(
                  width: 200,
                  child: Text(
                    option['name'],
                    style: const TextStyle(fontSize: 14),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              );
            }).toList(),
            onChanged: (String? selectedValue) {
              if (selectedValue != null) {
                final parts = selectedValue.split(':');
                final selectedType = parts[0];
                final selectedName = parts[1];
                setState(() {
                  _sitRegionNameController.text = selectedName;
                  final selectedOption = availableOptions.firstWhere(
                        (option) => option['type'] == selectedType && option['name'] == selectedName,
                    orElse: () => {},
                  );
                  if (selectedOption.isNotEmpty) {
                    if(context.read<SiteCreateBloc>().paramsObj?.addressComponentId!=null){
                      selectedOption['component'].add({"address_component_id",context.read<SiteCreateBloc>().paramsObj?.addressComponentId});
                    }
                    // context.read<SiteCreateBloc>().paramsObj?.selectedAddressComponent = selectedOption['component'];
                    // print("Selected Address Component: ${context.read<SiteCreateBloc>().paramsObj?.selectedAddressComponent}");
                  }
                  isAnyThingUpdate = true;
                });
              }
            },
            validator: (value) {
              if (_location == 'regionally'.tr() && (value == null || value.isEmpty)) {
                return 'Please select a region name';
              }
              return null;
            },
          ),
        );
      },
    );
  }
  Future<String?> _getAddressFromLatLng(LatLng latLng) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        latLng.latitude,
        latLng.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark placemark = placemarks[0];
        // Format the address as needed
        String address = '';
        if (placemark.locality != null && placemark.locality!.isNotEmpty) {
          address = placemark.locality!;
        } else if (placemark.subAdministrativeArea != null && placemark.subAdministrativeArea!.isNotEmpty) {
          address = placemark.subAdministrativeArea!;
        } else if (placemark.administrativeArea != null && placemark.administrativeArea!.isNotEmpty) {
          address = placemark.administrativeArea!;
        }

        print("Geocoding result for ${latLng.latitude}, ${latLng.longitude}:");
        print("Locality: ${placemark.locality}");
        print("SubAdmin: ${placemark.subAdministrativeArea}");
        print("Admin: ${placemark.administrativeArea}");
        print("Country: ${placemark.country}");
        print("Full address: ${placemark.toJson()}");

        return address.isNotEmpty ? address : null;
      }
    } catch (e) {
      print("Geocoding error: $e");
    }
    return null;
  }
  Future<void> _checkLocationPermission() async {
    if (await CommonClass.requestLocationPermission(context,
        showPopUp: false)) {
      _updateCurrentLocation();
    }
  }

  void _updateCurrentLocation(){
    context.read<SiteCreateBloc>().add(GetCurrentLocationEvent());
  }

  @override
  void dispose() {
    // context.read<SiteCreateViewBloc>().close(); // Dispose of the Bloc here
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, Object? result) async {
        if (didPop) {
          return;
        }
        if (isAnyThingUpdate) {
          EditBackPopUp(context, () {
            checkUpdateData();
            context.pop();
          });
        } else {
          checkUpdateData();
          context.pop();
        }
      },
      child: BlocConsumer<SiteCreateBloc, SiteCreateState>(
        builder: (context, state) {
          print("State--->>");
          if (state is SiteCreatePopupLoading) {
            // Show a loading indicator
            EasyLoading.show(status: 'Loading...'.tr());
          }
          return Scaffold(
              body: SafeArea(
                child: Form(
                  key: _formKey,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).appBarTheme.backgroundColor,
                      borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(12)),
                    ),
                    child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          customHeader(),
                          Expanded(
                            child: SingleChildScrollView(
                              child: Column(
                                children: [
                                  buildDescription(
                                      "site_name".tr(), _siteNameController, 56,
                                      maxLines: 1, maxLength: 32),
                                  buildDescription("site_description".tr(),
                                      _sitDescriptionController, 112,
                                      maxLength: 400),
                                  siteLocated(),
                                ],
                              ),
                            ),
                          ),
                          SiteBottomDot(
                              currentIndex: 0,
                              totalCount: 6,
                              onBack: () {},
                              onNext: () {
                                if (_formKey.currentState!.validate()) {
                                  if(languageDataItems==null){
                                    showSnackBar(context, "Please select language");
                                    return;
                                  }
                                  if (isEditMode) {
                                    showSiteSelectMediaViewPopup();
                                  } else {
                                    context.read<SiteCreateBloc>().add(
                                        CheckSiteNameAvailableEvent(
                                            CheckSiteNameParams(
                                                name: _siteNameController.text)));
                                  }
                                }
                              }),
                        ]),
                  ),
                ),
              ));
        },
        listener: (context, state) {
          if (state is SiteCreateUpdateDataSuccess) {
            EasyLoading.dismiss();
            context.pop("Created");
            // Close the loading indicator
            showSnackBar(context, 'site_updated_successfully'.tr());
          } else if (state is SiteCreatePopupFailure) {
            EasyLoading.dismiss();
            print("State--->> ${state.failure.props.first}");
            if (state.failure is ExceptionFailure) {
              showSnackBar(context, state.failure.props.first.toString());
              //EasyLoading.showError(state.failure.props.first.toString());
            } else if (state.failure is NetworkFailure) {
              showSnackBar(context, "error_message_no_internet_available".tr());
            }
          } else if (state is SiteCreatePopupSuccess) {
            EasyLoading.dismiss();
            // Hide the loading indicator and show success message
            context.pop("Created");
            // Close the loading indicator
            showSnackBar(context, 'site_created_successfully'.tr());
          } else if (state is GetSiteNameAvailableSuccess) {
            showSiteSelectMediaViewPopup();
          } else if (state is GetCurrentLocationState) {
            currentLatLng = state.currentLatlng;
            if(onMapSelectedLastLocation==null){
              selectedLatLng= state.currentLatlng;
              onMapSelectedLastLocation=state.currentLatlng;
            }
            print(
                "Current latlng-- ${selectedLatLng?.latitude}   ${selectedLatLng?.longitude}");
          } else if (state is GetSelectedLocationState) {
            selectedLatLng = state.selectedtLatlng;
            onMapSelectedLastLocation= state.selectedtLatlng;
          } else if (state is GetSiteCreateDetailDataSuccess) {
            EasyLoading.dismiss();
            // context.read<SiteCreateBloc>().paramsObj =
            //     state.siteCreateDataItems;
            setEditData(state.siteCreateDataItems);
          }
        },
      ),
    );
  }
  setEditData( CreateSiteParams? editSiteData) {
    context.read<SiteCreateBloc>().paramsObj=editSiteData;

    _siteNameController.text = editSiteData?.photoAlbumName ?? "";
    _sitDescriptionController.text = editSiteData?.albumDescription ?? "";
    _sitRegionNameController.text= editSiteData?.regionName ?? "";
    regionLevelDataItems=editSiteData?.regionLevelDataItems;
    languageDataItems=editSiteData?.languageDataItems;
    if( editSiteData?.albumLocation==1){
      _isLocationIndoor = true;
      _location= 'indoors'.tr();
    }else if(editSiteData?.albumLocation==2){
      _isLocationIndoor = true;
      _location ='regionally'.tr();
    }else{
      _isLocationIndoor = false;
      _location ='outdoors'.tr();
    }
    _access = (editSiteData?.organizationViewer == 1) ? 'this_organization'.tr() : (editSiteData?.organizationViewer == 2) ? 'specific_users'.tr() : 'anyone'.tr();

    if(editSiteData?.isChildSite??false){
      childSite="children".tr();
    }else{
      childSite="adults".tr();
    }

    if (editSiteData?.contentType != null) {
      if (editSiteData?.contentType?.toLowerCase() == "shortened") {
        content_type = "shortened";
      } else {
        content_type = "standard";
      }
    }

    multilingual = editSiteData?.multilingual ?? false;
    if ((editSiteData?.albumLongitude ?? "0") != "0") {
      Future.delayed(const Duration(seconds: 1), () {
        selectedLatLng = LatLng(
          double.parse(editSiteData?.albumLatitude ?? "0"),
          double.parse(editSiteData?.albumLongitude ?? "0"),
        );

        if(selectedLatLng?.latitude==currentLatLng?.latitude&&
            selectedLatLng?.longitude==currentLatLng?.longitude){
          selectionLocationType=LocationSelectionType.currentGPS;
        }else{
          onMapSelectedLastLocation=selectedLatLng;
          selectionLocationType=LocationSelectionType.selectedFromMap;
        }
      });
    }

    setState(() {});
  }
  checkUpdateData(){
    context.read<BottomNavigationBloc>().isPageCollectionAddEdit = false;

  }
  void showSiteSelectMediaViewPopup() async {
    var paramsObj = context.read<SiteCreateBloc>().paramsObj;
    paramsObj?.organizationViewer = (_access == 'this_organization'.tr()) ? 1 : (_access == 'specific_users'.tr()) ? 2 : 3;

    print("user select  ${paramsObj?.organizationViewer}");
    if (paramsObj?.organizationViewer == 2) {
      List<num> specificUserId = <num>[];
      for (var item in selectedUserList) {
        specificUserId.add(item.userId!);
      }
      paramsObj?.specificUsersId = specificUserId;
    } else {
      paramsObj?.specificUsersId = null;
    }

    paramsObj?.albumLatitude = selectedLatLng?.latitude.toString();
    paramsObj?.albumLongitude = selectedLatLng?.longitude.toString();
    paramsObj?.photoAlbumName = _siteNameController.text;
    paramsObj?.albumDescription = _sitDescriptionController.text;
    paramsObj?.albumLocation = _isLocationIndoor?(_location=='regionally'.tr()?2:1):0;
    paramsObj?.languageId=languageDataItems?.id?.toInt();
    print(" LANGUAGE ID.........> ${paramsObj?.languageId}");
    paramsObj?.isChildSite=isChildSite;
    paramsObj?.multilingual = multilingual;
    paramsObj?.contentType= content_type;
    if(_location=='regionally'.tr()){
      paramsObj?.regionName = _sitRegionNameController.text;
      paramsObj?.regionLevelId=regionLevelDataItems?.id?.toInt();
    }
    if (isEditMode) {
      context.pushNamed(SiteSelectMediaViewScreen.name, extra: paramsObj);
    } else {
      // context.pushNamed(SiteSelectMediaViewScreen.name,
      //     extra: paramsObj);

      var data = await context.pushNamed(
        SiteSelectMediaViewScreen.name,
        extra: paramsObj,
      );

      if (data != null) {
        context.read<SiteCreateBloc>().paramsObj = data as CreateSiteParams;
      }
    }
  }

  Widget siteLocated() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(
          "where_is_this_site_location".tr(),
          style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 16),
        ),
        const SizedBox(height: 7),
        _buildRadioListTile(
          'indoors'.tr(),
          _location,
              (value) {
            setState(() {
              _isLocationIndoor = true;
              _location = value!;
              isAnyThingUpdate = true;
              context.read<BottomNavigationBloc>().isPageCollectionAddEdit = true;
            });
          },
        ),
        _buildRadioListTile(
          'outdoors'.tr(),
          _location,
              (value) {
            setState(() {
              isAnyThingUpdate = true;
              context.read<BottomNavigationBloc>().isPageCollectionAddEdit = true;
              _isLocationIndoor = false;
              _location = value!;
            });
          },
        ),

        if(isLocationRegionally) _buildRadioListTile(
          'regionally'.tr(),
          _location,
              (value) {
            setState(()  {
              isAnyThingUpdate = true;
              context.read<BottomNavigationBloc>().isPageCollectionAddEdit = true;
              _isLocationIndoor = true;
              _location = value!;
            });
          },
        ),

        if(_location == "regionally".tr())
          10.heightBox,
        if(_location == "regionally".tr()) buildButton(
            'Regional Level',
            rightText: regionLevelDataItems?.name??"", onTap: () async {
          var data = await context.pushNamed(
            SiteRegionLevelScreen.name,);
          if (data != null) {
            regionLevelDataItems = data as RegionLevelDataItems;
            setState(() {});
          }
        }),


        const SizedBox(height: 25),


        if (_isLocationIndoor&&selectedLatLng!=null)
          LocationServicesComponent(
            onClickCurrentLocation: () async {
              setState(() {
                selectedLatLng=currentLatLng;
                selectionLocationType=LocationSelectionType.currentGPS;
              });
              // Auto-fill region name for regional sites
              // if (_location == 'regionally'.tr() && selectedLatLng != null) {
              // final address = await _getAddressFromLatLng(selectedLatLng!);
              // if (address != null) {
              // setState(() {
              // _sitRegionNameController.text = address;
              // isAnyThingUpdate = true;
              // });
              // }
              // }

              if (_location == 'regionally'.tr() && selectedLatLng != null) {
                setState(() {});
              }
              // if (await CommonClass.requestLocationPermission(context)) {
              //   context.read<SiteCreateBloc>().add(GetCurrentLocationEvent());
              // }
            },
            onClickMapCenter: (value) async {
              setState(() {
                selectedLatLng = value;
                onMapSelectedLastLocation = value;
                selectionLocationType = LocationSelectionType.selectedFromMap;
              });
              print(
                  "Area latlng-- ${selectedLatLng?.latitude}   ${selectedLatLng
                      ?.longitude}");

              // Auto-fill region name for regional sites
              if (_location == 'regionally'.tr()) {
                final addressComponents = await _getAddressComponentsFromLatLng(
                    value);
                if (addressComponents != null && addressComponents.isNotEmpty) {
                  setState(() {

                  });
                } else {
                  // Fallback to simple address if components not available
                  final address = await _getAddressFromLatLng(value);
                  if (address != null) {
                    setState(() {
                      _sitRegionNameController.text = address;
                      isAnyThingUpdate = true;
                    });
                    print("Auto-filled region name: $addressComponents");
                  }
                }
              }
            },
            selectedLatlng: selectedLatLng,
            selectionType: selectionLocationType??LocationSelectionType.currentGPS,
            onClickMapLocationSelected: () {
              setState(() {
                selectionLocationType=LocationSelectionType.none;
              });
            },
          ),

        if(_location == "regionally".tr())
          _buildRegionNameDropdown(),
        // buildDescription(
        //    "Region Name", _sitRegionNameController, 56,
        //    maxLines: 1, maxLength: 32),
        if (_location == "indoors".tr() ||_location == "regionally".tr() ) const SizedBox(height: 25),
        Text(
          'who_can_access_this_site'.tr(),
          style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 16),
        ),
        const SizedBox(height: 7),
        _buildRadioListTile(
          'this_organization'.tr(),
          _access,
              (value) {
            setState(() {
              isAnyThingUpdate = true;
              context.read<BottomNavigationBloc>().isPageCollectionAddEdit =
              true;
              _access = value!;
            });
          },
        ),
        _buildRadioListTile(
          'Specific Users'.tr(),
          _access,
              (value) async {
            setState(() {
              _access = value!;
            });
            print("data --> ${selectedUserList.length}");
            var result = await context.pushNamed(SpecificUserListScreen.name,
                extra: selectedUserList);
            if (result != null) {
              print(
                  " selected user length-- ${(result as List<SpecificUserData>).length}");
              selectedUserList.clear();
              selectedUserList.addAll(result);
            }
          },
        ),
        // _buildRadioListTile(
        //   'Members',
        //   _access,
        //   (value) {
        //     setState(() {
        //       _access = value!;
        //     });
        //   },
        // ),
        _buildRadioListTile(
          'anyone'.tr(),
          _access,
              (value) {
            setState(() {
              isAnyThingUpdate = true;
              context.read<BottomNavigationBloc>().isPageCollectionAddEdit = true;
              _access = value!;
            });
          },
        ),

        const SizedBox(height: 16),
        Text(
          'is_this_site_for_adults_or_children'.tr(),
          style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 16),
        ),
        const SizedBox(height: 7),
        _buildRadioListTile(
          'adults'.tr(),
          childSite,
              (value) {
            setState(() {
              isAnyThingUpdate = true;
              context.read<BottomNavigationBloc>().isPageCollectionAddEdit = true;
              childSite = value!;
              isChildSite=false;
            });
          },
        ),

        _buildRadioListTile(
          'children'.tr(),
          childSite,
              (value) {
            setState(() {
              isAnyThingUpdate = true;
              context.read<BottomNavigationBloc>().isPageCollectionAddEdit = true;
              childSite = value!;
              isChildSite=true;
            });
          },
        ),

        const SizedBox(height: 16),
        Text(
          'what_is_the_length_of_the_content'.tr(),
          style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 16),
        ),
        const SizedBox(height: 7),

        _buildRadioListTile(
          'standard',
          content_type,
              (value) {
            setState(() {
              isAnyThingUpdate = true;
              context.read<BottomNavigationBloc>().isPageCollectionAddEdit = true;
              content_type = value!;
            });
          },
        ),

        _buildRadioListTile(
          'shortened',
          content_type,
              (value) {
            setState(() {
              isAnyThingUpdate = true;
              context.read<BottomNavigationBloc>().isPageCollectionAddEdit = true;
              content_type = value!;
            });
          },
        ),
        10.heightBox,
        buildButton(
            'Language',
            rightText: languageDataItems?.name??"", onTap: () async {
          var data = await context.pushNamed(
            SiteLanguageScreen.name,);
          if (data != null) {
            languageDataItems = data as LanguageDataItems;
            setState(() {});
          }
        }),
      ]),
    );
  }

  Widget buildDescription(
      String title, TextEditingController controller, double desHeight,
      {int maxLines = 4, int maxLength = 100}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 17),
              ),
              const SizedBox(height: 5),
              SizedBox(
                // height: controller.text == "" ? desHeight + 15 : desHeight,
                child: TextFormField(
                  maxLines: maxLines,
                  maxLength: maxLength,
                  controller: controller,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(fontSize: 17),
                  onChanged: (value) {
                    isAnyThingUpdate = true;
                    context.read<BottomNavigationBloc>().isPageCollectionAddEdit = true;
                  },
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.all(15),
                    hintText: 'hint_enter_text'.tr(),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    counterText: '',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'validation_message_this_field_cannot_be_empty'.tr();
                    }
                    return null;
                  },
                  onTapOutside: (PointerDownEvent event) {
                    FocusManager.instance.primaryFocus?.unfocus();
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
  // Helper method for RadioListTile
  Widget _buildRadioListTile(
      String title, String groupValue, ValueChanged<String?>? onChanged) {
    return GestureDetector(
      onTap: () {
        onChanged?.call(title);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Radio<String>(
              visualDensity: const VisualDensity(
                  horizontal: VisualDensity.minimumDensity,
                  vertical: VisualDensity.minimumDensity),
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              value: title,
              groupValue: groupValue,
              onChanged: onChanged,

              activeColor: Theme.of(context)
                  .textTheme
                  .labelSmall
                  ?.copyWith(fontSize: 16)
                  .color, // Allow changing directly
            ),
            const SizedBox(width: 30),
            Expanded(
              child: Text(
                title.tr(),
                style: Theme.of(context).textTheme.labelSmall
                    ?.copyWith(fontSize: 17),
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget buildButton(String title, {String? rightText, VoidCallback? onTap}) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;
    return GestureDetector(
      onTap: onTap, // Handle tap if not editable
      behavior: HitTestBehavior.opaque, // Ensures full area is touchable
      child: Column(
        children: [
          const SizedBox(height: 2),
          Container(
            color: isLightMode
                ? HexColor.fromHex("#F0F0F0")
                : HexColor.fromHex("#202020"),
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(
                    minWidth: 100, // Set the minimum width
                  ),
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 16),
                  ),
                ),
                16.widthBox,
                if ((rightText ?? "") != "")
                  Text(
                    rightText ?? "",
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(fontSize: 15),
                  ),
                const Spacer(),
                Icon(
                  size: 18,
                  Icons.arrow_forward_ios,
                  color: Theme.of(context).iconTheme.color,
                )
              ],
            ),
          ),
        ],
      ),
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
                  if (isAnyThingUpdate) {
                    EditBackPopUp(context, () {
                      checkUpdateData();
                      context.pop();
                    });
                  } else {
                    checkUpdateData();
                    context.pop();
                  }
                },
                child: Stack(
                  alignment: Alignment.centerLeft,
                  children: [
                    const Positioned(
                      left: 0,
                      child: Icon(
                        Icons.arrow_back_ios,
                        color: Colors.blue,
                        size: 18,
                      ),
                    ),
                    Positioned(
                      left: 14,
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
                )),
          ),
          Center(
            child: Text(isEditMode ? "edit_a_site".tr() : "create_a_site".tr(),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}
