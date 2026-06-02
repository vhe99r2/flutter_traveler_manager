import 'package:easy_localization/easy_localization.dart';
import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo/core/constant/colors.dart';
import 'package:tmo/featuers/add_traveler_connection/presentation/bloc/add_traveler_connection_bloc.dart';
import 'package:tmo/widgets/input_form_button.dart';
import 'package:tmo/widgets/input_text_form_field.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/show_snackbar.dart';

class TravelersAddConnectionScreen extends StatefulWidget {
  static const String name = "TravelersAddConnection";

  const TravelersAddConnectionScreen({super.key});

  @override
  State<TravelersAddConnectionScreen> createState() =>
      _TravelersAddConnectionScreenState();
}

class _TravelersAddConnectionScreenState
    extends State<TravelersAddConnectionScreen> {
  final TextEditingController emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AddTravelerConnectionBloc, AddTravelerConnectionState>(
      builder: (context, state) {
        return Scaffold(
          body: Form(
            key: _formKey,
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  customHeader(),
                  Expanded(
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center, // Centers vertically
                          crossAxisAlignment: CrossAxisAlignment.center, // Centers horizontally
                          children: [
                            Text("please_provide_an_email_address_or_username_to_add_as_a_connection".tr(),
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 24),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 55),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10.0),
                              child: InputTextFormField(
                                  controller: emailController,
                                  textInputAction: TextInputAction.next,
                                  hint: 'email_or_username'.tr(),
                                  validation: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "this_field_cannot_be_empty".tr();
                                    }

                                    // Username validation: Letters, numbers, underscores, 3-20 chars
                                    final usernameRegex = RegExp(r'^[a-zA-Z0-9_]{3,20}$');

                                    if (EmailValidator.validate(value) ||
                                        usernameRegex.hasMatch(value)) {
                                      return null; // Valid email or username
                                    } else {
                                      return "enter_a_valid_email_address_or_username".tr();
                                    }
                                  }),
                            ),
                            const SizedBox(height: 60),
                            InputFormButton(
                              color: kLightPrimaryColor,
                              cornerRadius: 8.0,
                              onClick: () {
                                if (_formKey.currentState!.validate()) {
                                  context.read<AddTravelerConnectionBloc>().add(
                                      AddConnectionEvent(emailController.text));
                                }
                              },
                              titleText: 'connect'.tr(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
      listener: (BuildContext context, AddTravelerConnectionState state) {
        if (state is AddConnectionSuccess) {
          EasyLoading.dismiss();
          showSnackBar(context, state.addPhotoResponse.message ?? "");
          context.pop();
          print("object");
        } else if (state is AddConnectionLoading) {
          // Show a loading indicator
          EasyLoading.show(status: 'Loading...'.tr());
        } else if (state is AddConnectionFailure) {
          EasyLoading.dismiss();
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
           showSnackBarNoInternet(context);
          }
        } else {}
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
                // final travelersItemBloc = context.read<TravelersItemBloc>();
                // final List<dynamic> travelersItemItems = [
                //   TravelersItemBloc.selectedFiles, // Local files
                //   (TravelersItemBloc
                //       .organizationDocuments), // Online images, or empty list if none
                //   (TravelersItemBloc.deleteOrganizationDocuments.isNotEmpty
                //       ? TravelersItemBloc.deleteOrganizationDocuments
                //       : []), // Delete Online images
                // ];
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
              ),
            ),
          ),
          Center(
            child: Text("add_a_connection".tr(),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}
