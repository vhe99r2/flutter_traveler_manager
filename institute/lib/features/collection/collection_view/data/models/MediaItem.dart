import 'dart:io';

import '../../../collection_create_new_item/data/models/collectionDetail/OrganizationCollectionImages.dart';

class MediaItem {
  final File displayFile;    // shown in UI (thumbnail for video, image for photo)
  final bool isVideo;
  final File? rawVideoFile;  // only set when isVideo == true
  // set for server-side items

  const MediaItem({
    required this.displayFile,
    required this.isVideo,
    this.rawVideoFile
  });


}