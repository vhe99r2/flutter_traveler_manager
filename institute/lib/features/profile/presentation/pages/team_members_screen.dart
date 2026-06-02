import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:tmo_institution/core/constant/colors.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/features/profile/data/models/member/TeamMemberItems.dart';
import 'package:tmo_institution/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:tmo_institution/features/profile/presentation/pages/email_password_screen.dart';
import 'package:tmo_institution/features/profile/presentation/pages/personal_information_screen.dart';
import 'package:tmo_institution/features/profile/presentation/pages/profile_photo_screen.dart';

import '../../../../core/constant/images.dart';
import '../../../../widgets/common_class.dart';
import '../../../../widgets/data_unavialble_widget.dart';
import '../../../../widgets/tab_bar_section_tile.dart';
import '../../../../widgets/text_with_bottom_and_suffix.dart';
import '../../../collection/collection_item/data/models/CollectionItemData.dart';
import '../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../../signin/presentation/pages/signin_screen.dart';

class TeamMembersScreen extends StatefulWidget {
  static const String name = "TeamMembers";

  const TeamMembersScreen({super.key});

  @override
  State<TeamMembersScreen> createState() => _TeamMembersScreenState();
}

class _TeamMembersScreenState extends State<TeamMembersScreen> {
  final _formKey = GlobalKey<FormState>();
  bool clearText = false;
  final List<TeamMemberItems> teamMemberList = <TeamMemberItems>[];
  final ScrollController _scrollController = ScrollController();
  bool isLoadingMore = false;
  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(GetTeamMemberEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileBloc, ProfileState>(
      builder: (context, state) {
        if (state is ChangePasswordProgress && teamMemberList.isEmpty) {
          return _buildSkeletonView(context);
        }
        else if (state is GetTeamMemberListSuccess) {
          teamMemberList.addAll(state.teamMemberList);
        }

        return Scaffold(
            appBar: AppBar(
              backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
              leading: IconButton(
                icon: Icon(Icons.arrow_back,
                    color: Theme.of(context).iconTheme.color),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
              title: Text(
                'label_header_team_members'
                    .tr(), // Replace with your actual screen name
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              centerTitle: true,
            ),
            body: SafeArea(
              child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Column(
                    children: [
                      10.heightBox,
                      (teamMemberList.isEmpty && !isLoadingMore)
                          ? const DataUnavialbleWidget()
                          : Expanded(
                              child: Container(
                                color: Theme.of(context)
                                    .appBarTheme
                                    .backgroundColor,
                                child: ListView.separated(
                                  controller: _scrollController,
                                  itemCount: teamMemberList.length,
                                  itemBuilder: (context, index) {
                                    if (index < teamMemberList.length) {
                                      return GestureDetector(
                                        onTap: () {},
                                        child: Container(
                                          color: CommonClass.getColorForIndex(
                                              context, index),
                                          padding: const EdgeInsets.fromLTRB(
                                              20, 16, 25, 16),
                                          child: Row(
                                            children: [
                                              SizedBox(
                                                  height: 40,
                                                  width: 40,
                                                  child: userProfile(teamMemberList[index].profileImage)),
                                              const SizedBox(width: 20),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    textAlign: TextAlign.center,
                                                    ((teamMemberList[index]
                                                                    .firstName
                                                                    ?.isNotEmpty ??
                                                                false) ||
                                                            (teamMemberList[
                                                                        index]
                                                                    .lastName
                                                                    ?.isNotEmpty ??
                                                                false))
                                                        ? "${teamMemberList[index].firstName} ${teamMemberList[index].lastName}"
                                                            .trim()
                                                        : "${teamMemberList[index].firstName}"
                                                            .trim(), // Adjusted to handle both types
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .bodySmall
                                                        ?.copyWith(
                                                            fontWeight:
                                                                FontWeight
                                                                    .bold),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    maxLines: 1,
                                                  ),
                                                  Text(
                                                    textAlign: TextAlign.center,
                                                    ((teamMemberList[index]
                                                        .organizationMemberRoles?.name ??"")), // Adjusted to handle both types
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .labelSmall,
                                                    overflow:
                                                    TextOverflow.ellipsis,
                                                    maxLines: 1,
                                                  )
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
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
                                      height: 5,
                                      color: Colors.transparent,
                                    );
                                  },
                                ),
                              ),
                            ),
                    ],
                  )),
            ));
      },
      listener: (context, state) {
        EasyLoading.dismiss();
        // if (state is ChangePasswordProgress) {
        //   EasyLoading.show(status: "Loading...".tr());
        // }
         if (state is GetTeamMemberListSuccess) {}
      },
    );
  }
}

Widget _buildSkeletonView(BuildContext context) {
  return SafeArea(
    child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(left: 10, right: 10),
              child: Row(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Skeletonizer(
                        child: Container(
                          height: 30,
                          width: 20,
                          color: Colors.white,
                        )),
                  ),
                  SizedBox(width: 50),
                  Align(
                    alignment: Alignment.center,
                    child: Skeletonizer(
                        child: Text(
                          "Team Members",
                          style: TextStyle(fontSize: 22),
                        )),
                  ),
                ],
              ),
            ),
            30.heightBox,
            Column(
              children: [
                Skeletonizer(
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 10,
                    itemBuilder: (context, index) => Column(
                      children: [
                        Container(
                          height: 55,
                          width: MediaQuery.of(context).size.width * 0.95,
                          color: Colors.white,
                        ),
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ],
        )),
  );
}

Widget userProfile(String? profileImage) {
  return ((profileImage ?? "") != "")
      ? Image.network(
          (profileImage ?? ""),
          fit: BoxFit.fitHeight,
          loadingBuilder: (BuildContext context, Widget child,
              ImageChunkEvent? loadingProgress) {
            if (loadingProgress == null) return child;
            return Center(
              child: CircularProgressIndicator(
                color: kCommonButtonBackgroundColor,
                value: loadingProgress.expectedTotalBytes != null
                    ? loadingProgress.cumulativeBytesLoaded /
                        loadingProgress.expectedTotalBytes!
                    : null,
              ),
            );
          },
        )
      : const CircleAvatar(
          backgroundImage: AssetImage('assets/profile/profile_picture.png'),
        );
}
