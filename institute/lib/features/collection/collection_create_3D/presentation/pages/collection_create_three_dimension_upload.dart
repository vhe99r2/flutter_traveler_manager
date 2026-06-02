import 'dart:async';
import 'dart:ffi';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/features/collection/collection_create_3D/presentation/bloc/collection_create_three_dimension_bloc.dart';
import 'package:tmo_institution/features/collection/collection_create_3D/presentation/bloc/collection_create_three_dimension_state.dart';
import 'package:tmo_institution/widgets/collection/model_viewer_widget.dart';
import 'package:tmo_institution/widgets/site_create/site_create_bottom_dot.dart';

import '../../../../../core/error/failures.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../bloc/collection_create_three_dimension_event.dart';

class CollectionCreateThreeDimensionReviewScreen extends StatefulWidget {
  static const String name = "CollectionCreateThreeDimensionReview";
  String? taskId;

  CollectionCreateThreeDimensionReviewScreen({super.key, this.taskId});

  @override
  State<CollectionCreateThreeDimensionReviewScreen> createState() =>
      _CollectionCreateThreeDimensionReviewScreenState();
}

class _CollectionCreateThreeDimensionReviewScreenState
    extends State<CollectionCreateThreeDimensionReviewScreen> {
  Timer? _timer;
  num progress = 0;
  bool loading = true;
  String? image3dUrl = "";

  @override
  void initState() {
    super.initState();
    progress = 0;
    _timer = Timer.periodic(const Duration(seconds: 10), (timer) {
      print('Still timer');
      context
          .read<CollectionCreateThreeDimensionBloc>()
          .add(UpdateFilesTaskEvent(widget.taskId!));
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    ModalRoute.of(context)?.addScopedWillPopCallback(() async {
      // Handle iOS swipe back or back button press here
      print("User triggered back or swipe event");
      return true; // Allow the navigation
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CollectionCreateThreeDimensionBloc,
        CollectionCreateThreeDimensionState>(
      builder: (context, state) {
        if (state is CollectionCreateThreeDimensionInitial) {}
        if (state is CollectionCreateThreeDimensionLoading) {
          // Show a loading indicator
          //  EasyLoading.show(status: 'Loading...'.tr());
        } else if (state is TaskStatusSuccessResponse) {
          EasyLoading.dismiss();
          progress = state.response.data!.progress!;
          if (state.response.data!.status == "SUCCEEDED") {
            image3dUrl = state.response.data?.modelUrls?.glb;
            print("---$image3dUrl");
            loading = false;
            _timer?.cancel();
          } else if (state.response.data!.status == "IN_PROGRESS") {
            loading = true;
          } else {
            loading = false;
            _timer?.cancel();
          }

          // showSnackBar(context,
          //     "Progress ${state.response.data?.progress}  and Status ${state.response.data?.status}");
        }
        return Scaffold(
          body: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                customHeader(),
                const SizedBox(height: 15),
                Center(
                  child: Text("label_review_three_d_file".tr(),
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontSize: 16, fontWeight: FontWeight.normal),
                      textAlign: TextAlign.center),
                ),
                100.heightBox,
                Expanded(
                  child: Center(
                    child: Container(
                      height: 300,
                      width: 300,
                      decoration: BoxDecoration(
                          color: image3dUrl!.isNotEmpty
                              ? Colors.black
                              : Colors.grey),
                      child: Stack(
                        children: [
                          image3dUrl!.isNotEmpty
                              ? ModelViewerWidget(modelUrl: image3dUrl!)
                              : 1.heightBox,
                          loading == true
                              ? Positioned(
                                  bottom: 60,
                                  right: 20,
                                  left: 20,
                                  child: LinearProgressIndicator(
                                    backgroundColor: Colors.white,
                                    value: (progress / 100).toDouble(),
                                    minHeight: 20,
                                    valueColor:
                                        const AlwaysStoppedAnimation<Color>(
                                            Colors.blue),
                                  ),
                                )
                              : 1.heightBox
                        ],
                      ),
                    ),
                  ),
                ),
                100.heightBox,
                SiteBottomDot(
                    currentIndex: 1,
                    totalCount: 2,
                    onBack: () {
                      context.pop();
                    },
                    onNext: () {
                      print("next click");
                      if (image3dUrl!.isNotEmpty) {
                        context.pop(image3dUrl);
                      } else {}
                    }),
              ],
            ),
          ),
        );
      },
      listener:
          (BuildContext context, CollectionCreateThreeDimensionState state) {
        if (state is CollectionCreateThreeDimensionLoading) {
          // EasyLoading.show(status: "Loading...");
        } else if (state is TaskStatusSuccessResponse) {
        } else if (state is CollectionCreateThreeDimensionFailure) {
          EasyLoading.dismiss();
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBarNoInternet(context);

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
          Center(
            child: Text("label_txt_create_three_d_object".tr(),
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  bool isOnlineUrl(String url) {
    return url.startsWith('http://') || url.startsWith('https://');
  }
}
