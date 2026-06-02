import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';

class CollectionCommonAction {
  static void showActionSheet(BuildContext context, BuildContext context1,
      int index, bool isSelectedIndex, Function editData, Function deleteData) {
    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) => CupertinoActionSheet(
        title:  Text('selected_item_options'.tr()),
        actions: <CupertinoActionSheetAction>[
          CupertinoActionSheetAction(
            onPressed: () {
              Navigator.pop(context);
              editData(index);
            },
            child:  Text('edit'.tr()),
          ),
          CupertinoActionSheetAction(
            onPressed: () {
              Navigator.pop(context);
              if (isSelectedIndex) {
                showNoDeletePopUp(context, index, deleteData);
                return;
              }
              showDeletePopUp(context1, index, deleteData);
            },
            isDestructiveAction: true,
            child:  Text('delete'.tr()),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () {
            Navigator.pop(context);
          },
          child:  Text('cancel'.tr()),
        ),
      ),
    );
  }

  static void showDeletePopUp(
      BuildContext context, int index, Function deleteData) {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title:  Text('delete_item_heading'.tr()),
        content:  Text('delete_item_description'.tr()),
        actions: <Widget>[
          CupertinoDialogAction(
            child:  Text('cancel'.tr()),
            onPressed: () => Navigator.of(context).pop(),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () {
              deleteData(index);
              Navigator.of(context).pop();
            },
            child:  Text('delete'.tr()),
          ),
        ],
      ),
    );
  }

  static void showNoDeletePopUp(
      BuildContext context, int index, Function deleteData) {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title:  Text("can_not_delete_item_heading".tr()),
        content:  Text("can_not_delete_item_description".tr()),
        actions: <Widget>[
          CupertinoDialogAction(
            child:  Text('text_ok'.tr()),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }


  static void showUpdateNewVersionPopUp(
      BuildContext context, int index, Function deleteData) {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title:  Text("dialog_duplicate_site_create".tr()),
        content:  Text("dialog_duplicate_site_update_content".tr()),
        actions: <Widget>[
          CupertinoDialogAction(
            child:  Text('text_ok'.tr()),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }

}
