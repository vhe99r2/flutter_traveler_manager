import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/features/sites/specific_users/data/models/SpecificUserData.dart';
import 'package:tmo_institution/features/sites/specific_users/presentation/bloc/specific_users_bloc.dart';
import 'package:tmo_institution/widgets/data_unavialble_widget.dart';

import '../../../../../core/error/failures.dart';
import '../../../../../core/util/Debouncer.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../widgets/SpecificUserListItem.dart';

class SpecificUserListScreen extends StatefulWidget {
  static const String name = "SpecificUserList";
  const SpecificUserListScreen({super.key});

  @override
  State<SpecificUserListScreen> createState() => _SpecificUserListScreenState();
}

class _SpecificUserListScreenState extends State<SpecificUserListScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool isLoadingMore = false;
  final List<SpecificUserData> collectionLocationList = <SpecificUserData>[];
  final _debouncer = Debouncer(milliseconds: 1000);

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    if (context.read<SpecificUsersBloc>().selectedUser.isNotEmpty) {
      collectionLocationList
          .addAll(context.read<SpecificUsersBloc>().selectedUser);
      context.read<SpecificUsersBloc>().add(GetSpecificUserEvent());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SpecificUsersBloc, SpecificUsersState>(
        builder: (context, state) {
      EasyLoading.dismiss();
      if (state is SpecificUsersLoadingState) {
        if (collectionLocationList.isEmpty) {
          EasyLoading.show(status: 'Loading...'.tr());
        }
      } else if (state is GetSpecificUserSuccessState) {
        if (collectionLocationList.isEmpty) {
          collectionLocationList.addAll(state.response.data!);
        } else {
          collectionLocationList
              .removeWhere((item) => item.isSelected == false);
          state.response.data?.forEach((item) {
            print("Processing user");
            // Check if userId already exists in collectionLocationList
            bool exists = collectionLocationList
                .any((oldItem) => oldItem.userId == item.userId);

            if (!exists) {
              print("User not found, adding user: ${item.username}");
              collectionLocationList.add(item);
            }
          });
        }
      }

      return mainUi(context);
    }, listener: (context, state) {
      if (state is GetSpecificUserFailureState) {
        try {
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBar(context, "error_message_no_internet_available".tr());
          } else if (state.failure is CacheFailure) {
            print(" CacheFailure no token");
          }
        } catch (e) {
          print("Exception no token");
        }
      } else if (state is SelectUserSuccessState) {}
    });
  }

  Widget mainUi(BuildContext context) {
    return SafeArea(
      child: Container(
          color: Theme.of(context).appBarTheme.backgroundColor,
          child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                customHeader(),
                searchBar(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 5, 16, 16),
                  child: Text("specific_users".tr(),
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.w600)),
                ),
                (collectionLocationList.isEmpty)
                    ? const DataUnavialbleWidget()
                    : Expanded(
                        child: ListView.separated(
                          itemCount: collectionLocationList.length,
                          itemBuilder: (context1, index) {
                            if (index < collectionLocationList.length) {
                              return SpecificUserListItem(
                                  profileImage: collectionLocationList[index]
                                          .profileImage ??
                                      "",
                                  userName:
                                      collectionLocationList[index].username,
                                  email: collectionLocationList[index].email,
                                  index: index,
                                  onTap: () {
                                    collectionLocationList[index].isSelected =
                                        !collectionLocationList[index]
                                            .isSelected;
                                    selectedUser(index);
                                  },
                                  onLongPress: () {},
                                  isSelected:
                                      collectionLocationList[index].isSelected
                                  // Check if the item is selected
                                  );
                            } else {
                              return const Center(
                                child: Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: CircularProgressIndicator(),
                                ),
                              );
                            }
                          },
                          separatorBuilder: (context, index) {
                            return const Divider(
                              height: 2,
                              color: Colors.transparent,
                            );
                          },
                        ),
                      ),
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
              context.read<SpecificUsersBloc>().search = value;
              context.read<SpecificUsersBloc>().add(GetSpecificUserEvent());
            });
          },
          decoration: InputDecoration(
            contentPadding: EdgeInsets.zero,
            hintText: 'hint_txt_search'.tr(),
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _searchController.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _searchController.clear();
                      context.read<SpecificUsersBloc>().search = "";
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
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 10),
              child: TextButton(
                onPressed: () {
                  collectionLocationList
                      .removeWhere((item) => item.isSelected == false);
                  context.pop(collectionLocationList);
                },
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero, // Remove padding
                  minimumSize: const Size(
                      0, 0), // Set the minimum size to match the icon size
                ),
                child: Text(
                  "btn_save".tr(),
                  style: const TextStyle(color: Colors.blue),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void selectedUser(int index) {
    context
        .read<SpecificUsersBloc>()
        .add(SelectUserEvent(collectionLocationList[index]));
  }
}
