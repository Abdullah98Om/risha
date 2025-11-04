import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/controller/auth/profile/profile_cubit.dart';
import 'package:risha/core/routers/routers_name.dart';
import 'package:risha/core/theme/app_color.dart';
import 'package:risha/core/utility/app_string.dart';
import 'package:risha/core/utility/constant.dart';
import 'package:risha/core/utility/media_query.dart';
import 'package:risha/core/utility/validation_rules.dart';
import 'package:risha/core/widgets/loader.dart';
import 'package:risha/core/widgets/my_button.dart';
import 'package:risha/core/widgets/my_network_image.dart';
import 'package:risha/view/widgets/appbar/my_main_appbar.dart';
import 'package:risha/view/widgets/empty_text_widget.dart';
import 'package:risha/view/widgets/my_snack_bar.dart';
import 'package:risha/view/widgets/my_text_field.dart';

import '../../../core/utility/picked_image.dart';

class MyProfile extends StatefulWidget {
  const MyProfile({super.key});

  @override
  State<MyProfile> createState() => _MyProfileState();
}

class _MyProfileState extends State<MyProfile> {
  final _key = GlobalKey<FormState>();

  TextEditingController fnameTextEditingController = TextEditingController();
  TextEditingController lnameTextEditingController = TextEditingController();
  TextEditingController phoneTextEditingController = TextEditingController();
  TextEditingController locationTextEditingController = TextEditingController();

//////////////////////////
  bool fnameValid = true;
  bool lnameValid = true;
  bool phoneValid = true;

  bool validationForm() {
    if (fnameValid && lnameValid && phoneValid) {
      return true;
    } else {
      return false;
    }
  }

  @override
  void dispose() {
    fnameTextEditingController.dispose();
    lnameTextEditingController.dispose();
    phoneTextEditingController.dispose();
    locationTextEditingController.dispose();
    super.dispose();
  }

  void clearText() {
    fnameTextEditingController.clear();
    lnameTextEditingController.clear();
    phoneTextEditingController.clear();
    locationTextEditingController.clear();
  }

  @override
  void initState() {
    context.read<ProfileCubit>().getUser();
    super.initState();
  }

  pickImage(context) async {
    final img = await AppPickedImage.pickImage();
    if (img != null) {
      showImg(context, img.path);
    } else {
      mySnackBar(
          context: context,
          icon: Icons.person,
          title: AppString.imgAccount,
          body: AppString.emptyImgAccount);
    }
  }

  showImg(context, String img) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(""),
        content: Image.file(
          File(img),
          width: appWidth(context) * 0.7,
        ),
        actions: [
          MyButton(
              title: AppString.save,
              onTap: () {
                Navigator.pop(context);
                changeImgProfile(img);
              })
        ],
      ),
    );
  }

  void changeImgProfile(img) {
    context.read<ProfileCubit>().uploadImageProfile(img);
  }

  bool isFilled = false; // ✅ نستخدمه مرة واحدة لتفادي تكرار التحديث
  @override
  Widget build(BuildContext context) {
    print("build profillllllllllle");
    return Scaffold(
      appBar: myAppBar(title: AppString.account),
      body: BlocConsumer<ProfileCubit, ProfileState>(
        listener: (context, state) {
          if (state is ProfileSuccessState) {
            final user = state.user;

            // ✅ نملأ الكنترولرز مرة واحدة
            if (!isFilled) {
              fnameTextEditingController.text = user.firstName;
              lnameTextEditingController.text = user.lastName;
              phoneTextEditingController.text = user.phone;

              isFilled = true;
            }
          }
        },
        builder: (context, state) {
          if (state is ProfileSuccessState) {
            return ListView(
              children: [
                // user image or App icon (when no login)
                Container(
                  height: appHeight(context) * 0.25,
                  width: appWidth(context),
                  alignment: Alignment.centerRight,
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  decoration: const BoxDecoration(gradient: linearGradient1),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: () {
                          pickImage(context);
                        },
                        child: Center(
                          child: Stack(
                            children: [
                              Container(
                                width: 120.w,
                                height: 120.w,
                                // margin: EdgeInsets.only(
                                //     // top: 16.h,
                                //     // bottom: 24.h,
                                //     ),
                                padding: EdgeInsets.all(16.w),
                                clipBehavior: Clip.antiAlias,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    boxShadow: [productShadow]),
                                child: state.user.image != ""
                                    ? MyNetworkImage(url: state.user.image)
                                    : Icon(
                                        Icons.person,
                                        size: 100.sp,
                                      ),
                              ),
                              Positioned(
                                  right: 16.w,
                                  bottom: 0,
                                  child: Container(
                                    padding: EdgeInsets.all(8.w),
                                    decoration: const BoxDecoration(
                                        color: AppColor.color2,
                                        shape: BoxShape.circle),
                                    child: Icon(
                                      Icons.camera_alt,
                                      size: 23.sp,
                                      color: AppColor.primaryColor,
                                    ),
                                  ))
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        state.user.firstName,
                        textDirection: TextDirection.ltr,
                        textAlign: TextAlign.end,
                        maxLines: 2,
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 20.sp,
                            fontFamily: arFont,
                            fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        state.user.email,
                        textDirection: TextDirection.ltr,
                        textAlign: TextAlign.end,
                        maxLines: 2,
                        style: TextStyle(
                          color: AppColor.backgroundColor,
                          fontSize: 14.sp,
                        ),
                      )
                    ],
                  ),
                ),
                // Form
                Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Form(
                    key: _key,
                    child: Column(
                      children: [
                        SizedBox(height: 16.h),
                        // first Name
                        MyTextFieldWithTitle(
                          title: AppString.firstName,
                          textEditingController: fnameTextEditingController,
                          keyboardType: TextInputType.text,
                          validator: (p0) {
                            if (p0.isNotEmpty) {
                              setState(() {
                                fnameValid = true;
                              });
                            } else {
                              setState(() {
                                fnameValid = false;
                              });
                            }
                          },
                          errorMessage:
                              fnameValid ? "" : AppString.enterFirstName,
                          hintText: AppString.enterFirstName,
                          onChanged: (p0) {},
                          icon: Icons.person,
                          errorValid: fnameValid,
                          onSubmitted: (String p1) {},
                        ),
                        SizedBox(height: 16.h),

                        // last Nmae
                        MyTextFieldWithTitle(
                          title: AppString.lastName,
                          textEditingController: lnameTextEditingController,
                          keyboardType: TextInputType.text,
                          validator: (p0) {
                            if (p0.isNotEmpty) {
                              setState(() {
                                lnameValid = true;
                              });
                            } else {
                              setState(() {
                                lnameValid = false;
                              });
                            }
                          },
                          errorMessage:
                              lnameValid ? "" : AppString.enterLastName,
                          hintText: AppString.enterLastName,
                          onChanged: (p0) {},
                          icon: Icons.person,
                          errorValid: lnameValid,
                          onSubmitted: (String p1) {},
                        ),
                        SizedBox(height: 16.h),

                        // phone Number
                        MyTextFieldWithTitle(
                          title: AppString.phone,
                          keyboardType: TextInputType.phone,
                          textEditingController: phoneTextEditingController,
                          validator: (p0) {
                            if (p0.isNotEmpty &&
                                AppValidationRules.iraqiPhoneValidation
                                    .hasMatch(p0)) {
                              setState(() {
                                phoneValid = true;
                              });
                            } else {
                              setState(() {
                                phoneValid = false;
                              });
                            }
                          },
                          errorMessage: phoneValid
                              ? ""
                              : phoneTextEditingController.text.isEmpty
                                  ? AppString.enterPhone
                                  : AppString.errorPhoneValidation,
                          hintText: AppString.enterPhone,
                          onChanged: (p0) {},
                          icon: Icons.phone_android,
                          errorValid: phoneValid,
                          onSubmitted: (String p1) {},
                        ),
                        SizedBox(height: 32.h),

                        // Save Button
                        Center(
                          child: state is ProfileLoadingState
                              ? loader()
                              : SizedBox(
                                  // width: MediaQuery.of(context).size.width * 0.6,
                                  child: MyButton(
                                    title: AppString.save,
                                    textColor: Colors.white,
                                    color: AppColor.color2,
                                    onTap: () {
                                      if (_key.currentState!.validate()) {
                                        if (validationForm()) {
                                          if (state.user.firstName ==
                                                  fnameTextEditingController
                                                      .text &&
                                              state.user.lastName ==
                                                  lnameTextEditingController
                                                      .text &&
                                              state.user.phone ==
                                                  phoneTextEditingController
                                                      .text) {
                                            mySnackBar(
                                                title: AppString.noChanage,
                                                body: "",
                                                icon: Icons.info_outline,
                                                backgroundColor: Colors.amber,
                                                // type: ContentType.help,
                                                // color: Colors.green,
                                                context: context);
                                          } else {
                                            context
                                                .read<ProfileCubit>()
                                                .updateProfile(
                                                    fnameTextEditingController
                                                        .text,
                                                    lnameTextEditingController
                                                        .text,
                                                    phoneTextEditingController
                                                        .text);
                                          }
                                        }
                                      }
                                    },
                                  ),
                                ),
                        ),
                        SizedBox(height: 16.h),

                        // logout
                        Center(
                          child: SizedBox(
                            // width: MediaQuery.of(context).size.width * 0.6,
                            child: MyButton(
                              title: AppString.logout,
                              outline: true,
                              textColor: Colors.white,
                              color: AppColor.color2,
                              onTap: () {
                                context.read<ProfileCubit>().logout();
                                Navigator.pushNamedAndRemoveUntil(context,
                                    RoutesName.splash, (context) => false);
                              },
                            ),
                          ),
                        ),
                        SizedBox(height: 16.h),
                      ],
                    ),
                  ),
                )
              ],
            );
          } else if (state is ProfileLoadingState) {
            return Center(child: loader());
          } else if (state is ProfileErrorState) {
            return Center(child: EmptyText(txt: state.message));
          } else {
            return const Center(child: EmptyText(txt: AppString.error));
          }
        },
      ),
    );
  }
}
