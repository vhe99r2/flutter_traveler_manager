import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';

import '../../core/services/media/media_service_interface.dart';

class ImagePickerActionSheet extends StatelessWidget {
  const ImagePickerActionSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoActionSheet(
      actions: <Widget>[
        CupertinoActionSheetAction(
          child: Text('dialog_txt_take_photo'.tr()),
          onPressed: () => Navigator.of(context).pop(AppImageSource.camera),
        ),
        CupertinoActionSheetAction(
          child: Text('dialog_txt_upload_from_gallery'.tr()),
          onPressed: () => Navigator.of(context).pop(AppImageSource.gallery),
        ),
      ],
      cancelButton: CupertinoActionSheetAction(
        child: Text('cancel'.tr()),
        onPressed: () => Navigator.of(context).pop(),
      ),
    );
  }
}
