import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:path/path.dart' as path;
import 'package:flutter/material.dart';
import 'package:tmo_institution/features/collection/collection_3D_detail/presentation/bloc/collection_three_dimension_detail_bloc.dart';
import 'package:tmo_institution/features/collection/collection_3D_detail/presentation/bloc/collection_three_dimension_detail_event.dart';
import 'package:tmo_institution/features/collection/collection_3D_detail/presentation/bloc/collection_three_dimension_detail_state.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/OrganizationCollectionImages.dart';
import 'package:tmo_institution/widgets/collection/model_viewer_widget.dart';

import '../../../collection_item_type/data/models/CollectionItemTypeListDataItem.dart';

class CollectionThreeDimensionDetailScreen extends StatefulWidget {
  static const String name = "CollectionThreeDimensionDetail";

  final OrganizationCollectionImages? showFile;

  const CollectionThreeDimensionDetailScreen(
      {super.key, required this.showFile});

  @override
  State<CollectionThreeDimensionDetailScreen> createState() =>
      _CollectionThreeDimensionDetailScreenState();
}

class _CollectionThreeDimensionDetailScreenState
    extends State<CollectionThreeDimensionDetailScreen> {
  late final String nameOfItem;
  bool _initialized = false;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      final args = GoRouterState.of(context).extra as List;
      nameOfItem = args[4] as String;
      _initialized = true;
    }
    print("linr 50");
    print(nameOfItem);
  }
  @override
  Widget build(BuildContext context) {
    // final childCollections = context
    //     .read<CollectionThreeDimensionDetailBloc>()
    //     .editItem
    //     !.organizationChildCollection?[0].name ?? "";
    return BlocConsumer<CollectionThreeDimensionDetailBloc,
        CollectionThreeDimensionDetailState>(
      builder: (context, state) {
        if (state is CollectionThreeDimensionDetailInitial) {}
        if (state is CollectionThreeDimensionDetailLoading) {
          // Show a loading indicator
          EasyLoading.show(status: 'Loading...'.tr());
        }
        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                customHeader(),
                // Padding(
                //   padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                //   child: Text(
                //     path.basename(""),
                //     style: Theme.of(context).textTheme.labelLarge,
                //   ),
                // ),


                Container(
                  width: double.infinity, // ensures full width
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                        child: Text(
                          nameOfItem?? "",
                          textAlign: TextAlign.left,
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                      ),
                    ],
                  ),
                ),




                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: AspectRatio(
                        aspectRatio: 1,
                        child: ModelViewerWidget(
                            modelUrl: widget.showFile?.imageLink ?? "")),
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(5, 0, 5, 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: () {
                          deletePopUp(context);
                        },
                        child: Text(
                          'delete'.tr(),
                          style: const TextStyle(color: Colors.red),
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'btn_add_note'.tr(),
                          style: const TextStyle(color: Colors.blue),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
      listener:
          (BuildContext context, CollectionThreeDimensionDetailState state) {
        if (state is CollectionThreeDimensionDetailSuccess) {
          EasyLoading.dismiss();
          context.pop(widget.showFile!);
        } else if (state is CollectionThreeDimensionDetailFailure) {
          EasyLoading.dismiss();
        }
      },
    );
  }

  Widget customHeader() {
    return SizedBox(
      height: 54,
      child: Stack(
        children: [
          TextButton(
            onPressed: () {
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
                    'txt_header_three_dimension'.tr(),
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
        ],
      ),
    );
  }

  deletePopUp(BuildContext mainContext) {
    return showCupertinoDialog(
      context: mainContext,
      builder: (context) => CupertinoAlertDialog(
        title: Text('delete_three_d_image_dlg_title'.tr()),
        content: Text('delete_three_d_image_dlg_description'.tr()),
        actions: <Widget>[
          CupertinoDialogAction(
            child: Text('cancel'.tr()),
            onPressed: () => Navigator.of(context).pop(),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () {
              Navigator.of(context).pop();
              // context.pop(widget.showFile!);
              if (widget.showFile?.id == null) {
                context.pop(widget.showFile!);
                return;
              }

              final bloc =
                  mainContext.read<CollectionThreeDimensionDetailBloc>();

              // Check if the bloc is still open before adding the event
              if (!bloc.isClosed) {
                bloc.add(DeleteFilesEvent(widget.showFile!));
              } else {
                print(
                    "delete image ----> ${mainContext.read<CollectionThreeDimensionDetailBloc>().isClosed}");
              }
            },
            child: Text('delete'.tr()),
          ),
        ],
      ),
    );
  }

  bool isOnlineUrl(String url) {
    return url.startsWith('http://') || url.startsWith('https://');
  }
}
