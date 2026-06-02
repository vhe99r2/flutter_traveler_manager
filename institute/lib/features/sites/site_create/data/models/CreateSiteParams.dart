import 'package:gallery_saver_plus/files.dart';
import 'package:intl/intl.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/region_level/region_level_data_items.dart';
import 'package:tmo_institution/features/sites/site_duplicate/data/models/language/language_data_items.dart';

class CreateSiteParams {
  int? id;
  List<CreateSiteOrganizationCollectionImages>? organizationCollectionImages;
  String? photoAlbumName;
  int? albumLocation;
  bool? multilingual;
  String? thankyouMessage;
  String? downloadableMessage;
  int? organizationViewer;
  int? organizationSubcollectionId;
  int? parentSiteId;
  int? statusType;
  String? albumLongitude;
  String? albumLatitude;
  num? currentLatitude;
  num? currentLongitude;
  int? individualUserPrice;
  int? smallGroupPrice;
  int? largeGroupPrice;
  String? albumDescription;
  String? siteAddress;
  String? contentType;
  String? regionName;
  int? regionLevelId;
  int? languageId;
  LanguageDataItems? languageDataItems;
  bool? isChildSite;
  RegionLevelDataItems ? regionLevelDataItems;
  List<num>? specificUsersId=[];
  bool? status;
  bool? isDraft;
  num? childPrice;
  num? adultPrice;
  bool? isFree;
  num? addressComponentId;
  // Map<String, dynamic>? selectedAddressComponent;
  List<Map<String, dynamic>>? addressComponents;
  // AddressComponent? addressComponents;

  CreateSiteParams(
      {this.id,
      this.organizationCollectionImages,
      this.photoAlbumName,
      this.albumLocation,
      this.thankyouMessage,
      this.downloadableMessage,
      this.organizationViewer,
      this.organizationSubcollectionId,
        this.parentSiteId,
      this.statusType,
      this.isDraft,
      this.albumLongitude,
      this.albumLatitude,
       this.currentLatitude,
      this.currentLongitude,
      this.individualUserPrice,
      this.smallGroupPrice,
      this.largeGroupPrice,
      this.albumDescription,
      this.contentType,
        this.regionName,
        this.regionLevelId,
        this.regionLevelDataItems,
        this.languageDataItems,
      this.isChildSite,
        this.languageId,
      this.status,
      this.specificUsersId,
      this.multilingual,
        this.siteAddress,
        this.childPrice,
        this.adultPrice,
        this.isFree,
        this.addressComponentId,
        // this.selectedAddressComponent,
        this.addressComponents,
      });

  // CreateSiteParams.fromJson(Map<String, dynamic> json) {
  //   if (json['organization_collection_images'] != null) {
  //     organizationCollectionImages = <CreateSiteOrganizationCollectionImages>[];
  //     json['organization_collection_images'].forEach((v) {
  //       organizationCollectionImages!
  //           .add(CreateSiteOrganizationCollectionImages.fromJson(v));
  //     });
  //   }
  //   if (json['OrganizationTmoSitePhoto'] != null) {
  //     organizationCollectionImages = <CreateSiteOrganizationCollectionImages>[];
  //     json['OrganizationTmoSitePhoto'].forEach((v) {
  //       organizationCollectionImages!
  //           .add(CreateSiteOrganizationCollectionImages.fromJson(v));
  //     });
  //   }
  //
  //   if (json['site_viewers'] != null) {
  //     specificUsersId = <num>[];
  //     json['site_viewers'].forEach((v) {
  //       specificUsersId!.add(v);
  //     });
  //   }else{
  //     specificUsersId = <num>[];
  //   }
  //   if(json['regionLevel']!=null){
  //     regionLevelDataItems= RegionLevelDataItems.fromJson(json['regionLevel']);
  //   }else{
  //     regionLevelDataItems=null;
  //   }
  //
  //   if(json['languageId']!=null){
  //     languageDataItems=LanguageDataItems.fromJson(json['languageId']);
  //   }else{
  //     languageDataItems=null;
  //   }
  //   if (json['address_component'] != null) {
  //     addressComponents = List<Map<String, dynamic>>.from(json['address_component']);
  //   } else {
  //     addressComponents = null;
  //   }
  //
  //
  //   id = json['id'];
  //   photoAlbumName = json['photo_album_name'];
  //   isChildSite = json['isChildSite'];
  //   regionName = json['region_name'];
  //   regionLevelId=json['region_level_id'];
  //   albumLocation = json['album_location'];
  //   thankyouMessage = json['thankyou_message'];
  //   downloadableMessage = json['downloadable_message'];
  //   organizationViewer = json['organization_viewer'];
  //   organizationSubcollectionId = json['organization_subcollection_id'];
  //   parentSiteId = json['parent_site_id']??0;
  //   statusType = json['status_type'];
  //   isDraft = json['is_draft'];
  //   albumLongitude = json['album_longitude'];
  //   albumLatitude = json['album_latitude'];
  //
  //   individualUserPrice = json['individual_user_price'];
  //   smallGroupPrice = json['small_group_price'];
  //   largeGroupPrice = json['large_group_price'];
  //   albumDescription = json['album_description'];
  //   siteAddress = json['site_address'];
  //   contentType = json['content_type'];
  //   specificUsersId = json['site_viewers'];
  //   languageId = json['language'];
  //   status = json['status'];
  //   multilingual = json['multilingual'];
  //   childPrice = json['child_price'];
  //   adultPrice = json['adult_price'];
  //   isFree = json['is_free'];
  //   // addressComponentId = json['address_component_id'];
  //   addressComponents = json['address_component'];
  // }
  CreateSiteParams.fromJson(Map<String, dynamic> json) {
    if (json['organization_collection_images'] != null) {
      organizationCollectionImages = <CreateSiteOrganizationCollectionImages>[];
      json['organization_collection_images'].forEach((v) {
        organizationCollectionImages!
            .add(CreateSiteOrganizationCollectionImages.fromJson(v));
      });
    }
    if (json['OrganizationTmoSitePhoto'] != null) {
      organizationCollectionImages = <CreateSiteOrganizationCollectionImages>[];
      json['OrganizationTmoSitePhoto'].forEach((v) {
        organizationCollectionImages!
            .add(CreateSiteOrganizationCollectionImages.fromJson(v));
      });
    }

    if (json['site_viewers'] != null) {
      specificUsersId = <num>[];
      json['site_viewers'].forEach((v) {
        specificUsersId!.add(v);
      });
    } else {
      specificUsersId = <num>[];
    }

    // FIX: Properly parse regionLevel data
    if (json['regionLevel'] != null) {
      regionLevelDataItems = RegionLevelDataItems.fromJson(json['regionLevel']);
    } else {
      regionLevelDataItems = null;
    }

    // FIX: Properly parse language data
    if (json['languageId'] != null) {
      languageDataItems = LanguageDataItems.fromJson(json['languageId']);
    } else {
      languageDataItems = null;
    }

    // FIX: Properly parse address components - check both possible field names
    if (json['address_component'] != null) {
      addressComponents = List<Map<String, dynamic>>.from(json['address_component']);
      print("=== PARSED ADDRESS COMPONENTS ===");
      print("Number of components: ${addressComponents!.length}");
      for (var component in addressComponents!) {
        print("Component: id=${component['id']}, long_name=${component['long_name']}, types=${component['types']}, is_selected=${component['is_selected']}");
      }
      print("=== END PARSED ADDRESS COMPONENTS ===");
    } else if (json['address_components'] != null) {
      addressComponents = List<Map<String, dynamic>>.from(json['address_components']);
    } else {
      addressComponents = null;
      print("No address components found in response");
    }

    // Parse all fields
    id = json['id'];
    photoAlbumName = json['photo_album_name'];
    isChildSite = json['isChildSite'];
    regionName = json['region_name'];
    regionLevelId = json['region_level_id'];
    albumLocation = json['album_location'];
    thankyouMessage = json['thankyou_message'];
    downloadableMessage = json['downloadable_message'];
    organizationViewer = json['organization_viewer'];
    organizationSubcollectionId = json['organization_subcollection_id'];
    parentSiteId = json['parent_site_id'] ?? 0;
    statusType = json['status_type'];
    isDraft = json['is_draft'];
    albumLongitude = json['album_longitude'];
    albumLatitude = json['album_latitude'];
    individualUserPrice = json['individual_user_price'];
    smallGroupPrice = json['small_group_price'];
    largeGroupPrice = json['large_group_price'];
    albumDescription = json['album_description'];
    siteAddress = json['site_address'];
    contentType = json['content_type'];
    specificUsersId = json['site_viewers'];
    languageId = json['language'];
    status = json['status'];
    multilingual = json['multilingual'];
    childPrice = json['child_price'];
    adultPrice = json['adult_price'];
    isFree = json['is_free'];
    addressComponentId = json['address_component_id'];

    // Debug print to see what's being parsed
    print("=== PARSED SITE DATA ===");
    print("ID: $id");
    print("Name: $photoAlbumName");
    print("Region Name: $regionName");
    print("Region Level ID: $regionLevelId");
    print("Address Components: $addressComponents");
    print("=== END PARSED SITE DATA ===");
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (organizationCollectionImages != null) {
      data['organization_collection_images'] = organizationCollectionImages!.map((v) => v.toJson()).toList();
    }
    if (specificUsersId != null) {
      data['site_viewers'] = specificUsersId!.map((id) => id).toList();
    }else{
      data['site_viewers'] =<num>[];
    }
    data['id'] = id;
    data['photo_album_name'] = photoAlbumName;
    data['album_location'] = albumLocation;
    if(regionName!=null){
      data['region_name'] = regionName;
      data['region_level_id'] = regionLevelId;
    }
    // if (regionLevelDataItems != null) {
    //   data['regionLevel'] = regionLevelDataItems!.toJson();
    // }
    data['isChildSite'] = isChildSite;
    data['content_type'] = contentType?.toUpperCase();
    data['thankyou_message'] = thankyouMessage;
    data['downloadable_message'] = downloadableMessage;
    data['organization_viewer'] = organizationViewer;
    data['organization_subcollection_id'] = organizationSubcollectionId;
    data['parent_site_id'] = parentSiteId??0;
    data['status_type'] = statusType;
    data['is_draft'] = isDraft;
    data['album_longitude'] = albumLongitude;
    data['album_latitude'] = albumLatitude;
    data['individual_user_price'] = individualUserPrice;
    data['small_group_price'] = smallGroupPrice;
    data['large_group_price'] = largeGroupPrice;
    data['album_description'] = albumDescription;
    data['site_address'] = siteAddress;
    data['language'] = languageId;
    data['status'] = status;
    data['multilingual'] = multilingual;
    data['child_price'] = childPrice;
    data['adult_price'] = adultPrice;
    data['is_free'] = isFree;
    data['address_component_id'] = addressComponentId;
    // if (selectedAddressComponent != null) {
    //   data['address_component'] = selectedAddressComponent;
    // }
    // if (id != null && id! > 0) { // This means it's an update
    //   data['address_component_id'] = addressComponentId;
    //   if (selectedAddressComponent != null) {
    //     data['address_component'] = selectedAddressComponent;
    //   }
    // }

    // Use the same format for both create and update
    if (addressComponents != null && addressComponents!.isNotEmpty) {
      data['address_component'] = addressComponents!.map((component) {
        // Ensure each component has an id (0 for create, existing id for update)
        final componentMap = Map<String, dynamic>.from(component);

        // For CREATE: set id to 0, for UPDATE: keep existing id
        if (id == null || id == 0) {
          // CREATE operation
          componentMap['id'] = 0;
          print("CREATE MODE - Setting id to 0 for component: ${componentMap['long_name']}");
        } else {
          // UPDATE operation - keep existing id if present, otherwise set to 0
          if (componentMap['id'] == null) {
            componentMap['id'] = 0;
            print("UPDATE MODE - Setting id to 0 for component: ${componentMap['long_name']}");
          } else {
            print("UPDATE MODE - Keeping existing id ${componentMap['id']} for component: ${componentMap['long_name']}");
          }
        }

        return componentMap;
      }).toList();

      print("Final address_components being sent: ${data['address_component']}");
    } else {
      data['address_component'] = [];
      print("No address components to send");
    }
    return data;
  }

  Map<String, dynamic> currentLocationToJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['latitude'] = currentLatitude;
    data['longitude'] = currentLongitude;
    return data;
  }
}

class CreateSiteOrganizationCollectionImages {
  int? id;
  int? organizationTmoSitePhotoId;
  int? imageSource;
  int? organizationCollectionId;
  int? imageRepositoryId;
  int? videoId;
  int? objectImageId;
  String? videoLink;
  String? audioFileLink;
  String? imageTitle;
  String? description;
  String? imageLatitude;
  String? imageLongitude;
  String? location;
  String? people;
  String? thumbnail;
  num? year;
  double? locationBearing;
  String? objects;
  String? themes;
  bool? isSaveEnabled;
  bool? qrGeneration;
  bool? isImmersiveContent;
  bool? isTitleImage;
  String? imageLink;
  int? generatedId;
  bool? isVideo;
  int?  imageOrder;

  CreateSiteOrganizationCollectionImages(
      {this.id,
        this.organizationTmoSitePhotoId,
      this.imageSource,
      this.organizationCollectionId,
      this.imageRepositoryId,
      this.videoId,
        this.objectImageId,
      this.videoLink,
      this.audioFileLink,
      this.imageTitle,
      this.description,
      this.imageLatitude,
      this.imageLongitude,
      this.location,
      this.people,
      this.year,
      this.locationBearing,
      this.objects,
      this.themes,
      this.isSaveEnabled,
      this.qrGeneration,
      this.isImmersiveContent,
      this.isTitleImage,
      this.imageLink,
        this.thumbnail,
      this.isVideo ,
      this.generatedId,
      this.imageOrder,
      });


  CreateSiteOrganizationCollectionImages.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    organizationTmoSitePhotoId = json['organization_tmo_site_photo_id'] ??
        json['organization_tmo_site_id'];
    imageSource = json['image_source'];
    organizationCollectionId = json['organization_collection_id'];
    imageRepositoryId = json['image_repository_id'];
    audioFileLink = json['audio_file_link'] ?? "";
    videoId = json['video_id'] ?? 0;
    objectImageId = json['object_image_id'] ?? 0;
    videoLink = json['video_link'] ?? "";
    imageTitle = json['image_title'];
    thumbnail = json['thumbnail'] ?? "";
    description = json['description'];
    imageLatitude = json['image_latitude'] ?? "";
    imageLongitude = json['image_longitude'] ?? "";
    location = json['location'] ?? "";
    people = json['people'] ?? "";
    year = json['year'] ?? 0;
    locationBearing = json['location_bearing'] ?? 0.0;
    objects = json['objects'] ?? "";
    themes = json['themes'] ?? "";
    isSaveEnabled = json['is_save_enabled'] ?? false;
    qrGeneration = json['qr_generation'] ?? false;
    isImmersiveContent = json['is_immersive_content'] ?? false;
    isTitleImage = json['is_title_image'] ?? false;
    imageLink = json['image_link'];
    isVideo= json['is_video'] ?? false;
    generatedId = json['generated_id'] ?? 0;
    imageOrder=json['image_order']??0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id ?? 0;
    data['organization_tmo_site_photo_id'] = organizationTmoSitePhotoId;
    data['image_source'] = imageSource;
    data['organization_collection_id'] = organizationCollectionId ?? 0;
    data['image_repository_id'] = imageRepositoryId ?? 1;
    data['audio_file_link'] = audioFileLink;
    data['video_id'] = videoId ?? 0;
    data['object_image_id'] = objectImageId ?? 0;
    data['video_link'] = videoLink ?? "";
    data['image_title'] = imageTitle??"";
    data['thumbnail'] = thumbnail ??"";
    data['description'] = description??"";
    data['image_latitude'] = imageLatitude ?? "";
    data['image_longitude'] = imageLongitude ?? "";
    data['location'] = location ?? "";
    data['people'] = people ?? "";
    data['year'] = year ?? 0;
    data['location_bearing'] = locationBearing ?? 0.0;
    data['objects'] = objects ?? "";
    data['themes'] = themes ?? "";
    data['is_save_enabled'] = isSaveEnabled ?? false;
    data['qr_generation'] = qrGeneration ?? false;
    data['is_immersive_content'] = isImmersiveContent ?? false;
    data['is_title_image'] = isTitleImage ?? false;
    data['is_video'] = isVideo ?? false;
    data['image_link'] = imageLink;
    data['generated_id'] = generatedId ?? 0;
    data['image_order']=imageOrder;
    return data;
  }
}



class AddressComponent {
  int? id;
  String? longName;
  String? shortName;
  String? types;
  String? createdAt;
  String? updatedAt;

  AddressComponent({
    this.id,
    this.longName,
    this.shortName,
    this.types,
    this.createdAt,
    this.updatedAt,
  });

  AddressComponent.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    longName = json['long_name'];
    shortName = json['short_name'];
    types = json['types'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['long_name'] = longName;
    data['short_name'] = shortName;
    data['types'] = types;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}