import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo/core/extension/number_extension.dart';
import '../../../../core/constant/images.dart';
import '../../../../core/theme/bloc/theme_bloc.dart';
import '../../../../widgets/text_with_bottom_and_suffix.dart';
import '../bloc/profile_bloc.dart';


class ProfileSettingScreen extends StatefulWidget {
  static const String name = "ProfileSetting";

  const ProfileSettingScreen({Key? key}) : super(key: key);

  @override
  State<ProfileSettingScreen> createState() => ProfileSettingScreenState();
}

class ProfileSettingScreenState extends State<ProfileSettingScreen> {
  final _formKey = GlobalKey<FormState>();
  bool clearText = false;
  bool isDarkTheme=false;
  
  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(ProfileLoadTheme());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
             if(state is ProfileThemeChangeState){
               isDarkTheme=state.themeMode==ThemeMode.dark?true:false;
             }
          return Scaffold(
              appBar: AppBar(
                backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
                leading: IconButton(
                  icon: Icon(Icons.arrow_back, color: Theme.of(context).iconTheme.color),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
                title: Text(
                  'label_personal_settings'.tr(), // Replace with your actual screen name
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                centerTitle: true,
              ),
              body: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2,horizontal: 16),
                  child:Column(
                    children: [

                      10.heightBox,
                      UnderlinedTextWithSuffix(
                        text: "Appearance",
                        onTap: (){
                        }, suffix: null,
                      ),

                      //   TabBarSectionTile(text: "Profile",onTap:(String value){
                      //
                      // } ),
                      // Divider(height: 2,color: kLightCommonTextColor,),

                      5.heightBox,

                      UnderlinedTextWithSuffix(
                        text: "label_dark_theme".tr(),
                        suffix: Switch(
                          value: isDarkTheme,
                          onChanged: (bool value) { 
                             context.read<ProfileBloc>().add(ProfileChangeTheme(value?ThemeMode.dark:ThemeMode.light));
                             BlocProvider.of<ThemeBloc>(context).add(ChangeTheme(value?ThemeMode.dark:ThemeMode.light));
                          },
                        ),
                        onTap: (){
                         // context.read<ThemeBloc>().add(ChangeTheme(state.themeMode==ThemeMode.dark?ThemeMode.dark:ThemeMode.light));
                        },
                      ),
                    ],
                  ) ,
                ),
              ));
        });
  }
}
