import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:tmo_institution/features/version/presentation/bloc/version_bloc.dart';

class VersionScreen extends StatefulWidget {
  static const String name = "Version";

  const VersionScreen({super.key});

  @override
  State<VersionScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<VersionScreen> {


  @override
  void initState() {
    super.initState();
     context.read<VersionBloc>().add(CheckVersion());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<VersionBloc, VersionState>(
        listener: (context, state) {
          if (state is GetAppVersionSuccess) {
            EasyLoading.dismiss();
          } else if (state is VersionFail) {
            EasyLoading.dismiss();
            print("${state.failure.props.first}");
          } else if (state is VersionLoading) {
            EasyLoading.show();
          }
        },
        child: Scaffold(
            body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Column(
              children: [
                _buildCustomHeader(context),
                Expanded(
                  child: Center(
                    child: BlocBuilder<VersionBloc, VersionState>(
                      builder: (context, state) {
                        if (state is GetAppVersionSuccess) {
                          final packageInfo = state.packageInfo;
                          return Text(
                            "${"label_version".tr()} ${packageInfo.version} (${packageInfo.buildNumber})",
                            textAlign: TextAlign.center,
                          );
                        } else if (state is VersionFail) {
                          print("state.failure.props.first");
                          return Text(
                            "Failed to load version info:\n${state.failure.props.first}",
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.red),
                          );
                        } else {
                          return const SizedBox.shrink();
                        }
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        )));
  }

  Widget _buildCustomHeader(BuildContext context) {
    return SizedBox(
      height: 54,
      child: Stack(
        children: [
          SizedBox(
            width: 120,
            child: TextButton(
              onPressed: () => Navigator.pop(context),
              child: Stack(
                alignment: Alignment.centerLeft,
                children: [
                  Positioned(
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
                      'label_about'.tr(),
                      style: TextStyle(
                        color: Colors.blue,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Center(
            child: Text(
              "label_version".tr(),
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
