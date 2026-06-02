import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/util/Debouncer.dart';
import 'package:tmo_institution/features/collection/collection_barcode/data/models/CreateBarcodeData.dart';
import 'package:tmo_institution/features/collection/collection_barcode/presentation/bloc/collection_barcode_bloc.dart';
import 'package:tmo_institution/features/collection/collection_barcode/presentation/bloc/collection_barcode_event.dart';
import 'package:tmo_institution/features/collection/collection_barcode/presentation/bloc/collection_barcode_state.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../../../../../widgets/data_unavialble_widget.dart';

class CollectionBarcodeListScreen extends StatefulWidget {
  static const String name = "BarcodeList";
  const CollectionBarcodeListScreen({super.key});

  @override
  State<CollectionBarcodeListScreen> createState() =>
      _CollectionBarcodeListScreenState();
}

class _CollectionBarcodeListScreenState
    extends State<CollectionBarcodeListScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  bool isLoadingMore = false;
  String? barcodeImage = "";
  CreateBarcodeData? createBarcodeData;
  CreateBarcodeData? oldBarcodeData;
  final _debouncer = Debouncer(milliseconds: 1000);
  bool isSelectedBarcode = false;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    createBarcodeData = context.read<CollectionBarcodeBloc>().createBarcodeData;
    if (createBarcodeData == null) {
      context.read<CollectionBarcodeBloc>().add(CreateBarcodeEvent());
    } else {
      oldBarcodeData = createBarcodeData;
      barcodeImage = createBarcodeData?.barcodeLink!;
      isSelectedBarcode = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CollectionBarcodeBloc, CollectionBarcodeState>(
        builder: (context, state) {
      EasyLoading.dismiss();
      if (state is BarcodeListLoading) {
        // if (barcodeImage == "") {
        //   EasyLoading.show(status: 'Loading...'.tr());
        // }
      } else if (state is BarcodeListSuccess) {
        barcodeImage = state.response.data ?? "";

        //  barcodeImage = state.response
      } else if (state is BarcodeListFail) {
        try {
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBarNoInternet(context);

          } else if (state.failure is CacheFailure) {
            print(" CacheFailure no token");
          }
        } catch (e) {
          print("Exception no token");
        }
      }
      return mainUi(context);
    }, listener: (context, state) {
      if (state is BarcodeListLoading) {
        if (barcodeImage == "") {
          EasyLoading.show(status: 'Loading...'.tr());
        }
      }else if (state is DeleteBarcode) {
        isSelectedBarcode = false;
        barcodeImage = "";
        createBarcodeData = null;
      } else if (state is CreateBarcodeSuccess) {
        if (barcodeImage!.isNotEmpty) {
          showSnackBar(context, "message_barcode_replace_successfully".tr());
        }
        createBarcodeData = state.response.data;
        context.read<CollectionBarcodeBloc>().createBarcodeData =
            createBarcodeData;
        barcodeImage = createBarcodeData?.barcodeLink ?? "";
      }
    });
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
                  if (isSelectedBarcode&&oldBarcodeData != null) {
                    context.pop(oldBarcodeData);
                  } else {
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
                )),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 10),
              child: TextButton(
                  onPressed: () {
                    if (barcodeImage == "") {
                      context
                          .read<CollectionBarcodeBloc>()
                          .add(CreateBarcodeEvent());
                    } else {
                      context.pop(createBarcodeData);
                    }
                  },
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero, // Remove padding
                    minimumSize: const Size(
                        0, 0), // Set the minimum size to match the icon size
                  ),
                  child: (barcodeImage == "")
                      ? const SizedBox(
                          width: 30,
                          height: 30,
                          child: Icon(
                            Icons.add,
                            color: Colors.blue,
                          ),
                        )
                      : Text(
                          "btn_save".tr(),
                          style: const TextStyle(color: Colors.blue),
                        )),
            ),
          )
        ],
      ),
    );
  }

  Widget mainUi(BuildContext context) {
    var isShowingLoading = context.read<CollectionBarcodeBloc>().totalPage >
        context.read<CollectionBarcodeBloc>().currentPage;
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;

    return SafeArea(
      child: Container(
          color: Theme.of(context).appBarTheme.backgroundColor,
          child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                customHeader(),
                // searchBar(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 5, 16, 16),
                  child: Text("label_barcode_header".tr(),
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.w600)),
                ),
                (barcodeImage == "")
                    ? const DataUnavialbleWidget()
                    : Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Center(
                                child: Container(
                                  padding: const EdgeInsets.all(10.0),
                                  color: Colors.white,
                                  child: Image.network(
                                    barcodeImage ?? "",
                                    errorBuilder: (BuildContext context,
                                        Object exception,
                                        StackTrace? stackTrace) {
                                      return Text('Error'.tr());
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                (barcodeImage != "")
                    ? Padding(
                        padding: const EdgeInsets.fromLTRB(5, 0, 5, 0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextButton(
                              onPressed: () {
                                showDeletePopUp(context);
                              },
                              child: Text(
                                'delete'.tr(),
                                style: const TextStyle(color: Colors.red),
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                showReplacePopUp(context);
                              },
                              child: Text(
                                'btn_replace'.tr(),
                                style: const TextStyle(color: Colors.blue),
                              ),
                            ),
                          ],
                        ),
                      )
                    : Container(),
              ])),
    );
  }

  Padding searchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 5, 16, 16),
      child: SizedBox(
        height: 40,
        child: TextField(
          controller: _searchController,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(fontSize: 18),
          onChanged: (value) {
            _debouncer.run(() {
              context.read<CollectionBarcodeBloc>().totalPage = 1;
              context.read<CollectionBarcodeBloc>().currentPage = 1;
              context.read<CollectionBarcodeBloc>().search = value;
              context
                  .read<CollectionBarcodeBloc>()
                  .add(GetBarcodeListDataEvent());
            });
          },
          decoration: InputDecoration(
            contentPadding: EdgeInsets.zero,
            hintText: 'hint_txt_search'.tr(),
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _searchController.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      _searchController.clear();
                      context.read<CollectionBarcodeBloc>().totalPage = 1;
                      context.read<CollectionBarcodeBloc>().currentPage = 1;
                      context.read<CollectionBarcodeBloc>().search = "";
                      context
                          .read<CollectionBarcodeBloc>()
                          .add(GetBarcodeListDataEvent());
                    },
                  )
                : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
          ),
        ),
      ),
    );
  }

  void showDeletePopUp(BuildContext context1) {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text('alt_dlg_delete_barcode_title'.tr()),
        content: Text('alt_dlg_delete_barcode_description'.tr()),
        actions: <Widget>[
          CupertinoDialogAction(
            child: Text('dialog_btn_cancel'.tr()),
            onPressed: () => Navigator.of(context).pop(),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () {
              context1.read<CollectionBarcodeBloc>().add(DeleteBarcodeEvent());
              Navigator.of(context).pop();
            },
            child: Text('delete'.tr()),
          ),
        ],
      ),
    );
  }

  void showReplacePopUp(BuildContext context1) {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text('alt_dlg_replace_barcode_title'.tr()),
        content: Text('alt_dlg_replace_barcode_description'.tr()),
        actions: <Widget>[
          CupertinoDialogAction(
            child: Text('dialog_btn_cancel'.tr()),
            onPressed: () => Navigator.of(context).pop(),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () {
              context1.read<CollectionBarcodeBloc>().add(CreateBarcodeEvent());
              Navigator.of(context).pop();
            },
            child: Text('btn_dlg_replace'.tr()),
          ),
        ],
      ),
    );
  }
}
