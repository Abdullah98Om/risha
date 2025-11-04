import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/controller/auth/cubit/register_cubit.dart';
import 'package:risha/core/di/dependancy_injection.dart';
import 'package:risha/core/routers/routers_name.dart';
import 'package:risha/core/theme/app_color.dart';
import 'package:risha/core/utility/app_image_url.dart';
import 'package:risha/core/utility/app_string.dart';
import 'package:risha/core/utility/validation_rules.dart';
import 'package:risha/core/widgets/loader.dart';
import 'package:risha/view/widgets/my_snack_bar.dart';
import '../../../core/widgets/back_icon_widget.dart';
import '../../../core/utility/constant.dart';
import '../../../core/widgets/my_button.dart';
import '../../widgets/appbar/my_main_appbar.dart';
import '../../widgets/my_text_field.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _key = GlobalKey<FormState>();
  TextEditingController emailTextEditingController = TextEditingController();
  TextEditingController password1TextEditingController =
      TextEditingController();
  TextEditingController password2TextEditingController =
      TextEditingController();
  TextEditingController fnameTextEditingController = TextEditingController();
  TextEditingController lnameTextEditingController = TextEditingController();
  TextEditingController phoneTextEditingController = TextEditingController();

  bool _isSecure = true;
  bool _isSecure2 = true;
//////////////////////////
  bool fnameValid = true;
  bool lnameValid = true;

  bool emailValid = true;
  bool pass1Valid = true;
  bool pass2Valid = true;
  bool phoneValid = true;

  bool validationForm() {
    if (fnameValid &&
        lnameValid &&
        emailValid &&
        pass1Valid &&
        pass2Valid &&
        phoneValid) {
      return true;
    } else {
      return false;
    }
  }

  @override
  void dispose() {
    emailTextEditingController.dispose();
    password1TextEditingController.dispose();
    password2TextEditingController.dispose();
    fnameTextEditingController.dispose();
    lnameTextEditingController.dispose();
    phoneTextEditingController.dispose();

    super.dispose();
  }

  void clearText() {
    emailTextEditingController.clear();
    password1TextEditingController.clear();
    password2TextEditingController.clear();
    fnameTextEditingController.clear();
    lnameTextEditingController.clear();
    phoneTextEditingController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<RegisterCubit>(),
      child: Scaffold(
        appBar: const NoAppBar(),
        backgroundColor: AppColor.backgroundColor,
        body: ListView(
          children: [
            Stack(
              children: [
                // Positioned.fill(child: Container(color: Colors.black)),
                // cover
                Container(
                  width: MediaQuery.sizeOf(context).width,
                  // height: MediaQuery.sizeOf(context).height * 0.3,
                  padding: EdgeInsets.all(16.h),
                  decoration: const BoxDecoration(gradient: linearGradient1),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          width: 130.0.w,
                          height: 130.0.w,
                          margin: EdgeInsets.only(
                            top: 24.0.h,
                            bottom: 48.0.w,
                          ),
                          clipBehavior: Clip.antiAlias,
                          decoration: BoxDecoration(
                              color: AppColor.primaryColor,
                              shape: BoxShape.circle,
                              boxShadow: [productShadow]),
                          child: Image.asset(AppImageUrl.logoWhite,
                              fit: BoxFit.contain),
                        ),
                      ),
                      // SizedBox(height: MediaQuery.sizeOf(context).height * 0.15),
                      Text(
                        "أنشاء حساب جديد ..",
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 24.sp,
                            fontWeight: FontWeight.w900),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        "أنشئ حسابك الآن وانطلق معنا ..",
                        style: TextStyle(
                            color: AppColor.greyColor,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400),
                      ),
                      SizedBox(height: 32.h),
                    ],
                  ),
                ),

                if (Navigator.canPop(context)) const BackIconWidget(),
              ],
            ),
            // Form
            BlocConsumer<RegisterCubit, RegisterState>(
              listener: (context, state) {
                if (state is RegisterSuccessState) {
                  mySnackBar(
                      title: AppString.register,
                      body: AppString.registerDone,
                      // type: ContentType.success,
                      context: context);
                  clearText();
                  Navigator.pushNamedAndRemoveUntil(
                      context, RoutesName.login, (route) => false);
                } else if (state is RegisterErrorState) {
                } else if (state is RegisterLoadingState) {}
              },
              builder: (context, state) {
                return Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Form(
                    key: _key,
                    child: Column(children: [
                      SizedBox(height: 16.h),

                      // First Name
                      MyTextFieldWithTitle(
                          title: AppString.firstName,
                          onSubmitted: (p1) {},
                          validator: (p0) {
                            setState(() {
                              fnameValid = p0.isNotEmpty;
                            });
                          },
                          errorMessage:
                              fnameValid ? "" : AppString.enterFirstName,
                          hintText: AppString.enterFirstName,
                          onChanged: (p0) {},
                          icon: Icons.person,
                          errorValid: fnameValid,
                          textEditingController: fnameTextEditingController),
                      SizedBox(height: 16.h),

                      // Last Name
                      MyTextFieldWithTitle(
                          title: AppString.lastName,
                          onSubmitted: (p1) {},
                          validator: (p0) {
                            setState(() {
                              lnameValid = p0.isNotEmpty;
                            });
                          },
                          errorMessage:
                              lnameValid ? "" : AppString.enterLastName,
                          hintText: AppString.enterLastName,
                          onChanged: (p0) {},
                          errorValid: lnameValid,
                          icon: Icons.person,
                          textEditingController: lnameTextEditingController),
                      SizedBox(height: 16.h),

                      // Email
                      MyTextFieldWithTitle(
                          title: AppString.email,
                          validator: (p0) {
                            if (p0.isEmpty) {
                              setState(() {
                                emailValid = false;
                              });
                            } else if (!AppValidationRules.emailValidation
                                .hasMatch(p0)) {
                              setState(() {
                                emailValid = false;
                              });
                            } else {
                              setState(() {
                                emailValid = true;
                              });
                            }
                          },
                          errorMessage: emailValid
                              ? ""
                              : emailTextEditingController.text.isEmpty
                                  ? AppString.enterEmail
                                  : AppString.unvalidEnterEmail,
                          onSubmitted: (p1) {},
                          hintText: AppString.enterEmail,
                          keyboardType: TextInputType.emailAddress,
                          onChanged: (p0) {},
                          errorValid: emailValid,
                          icon: Icons.email,
                          textEditingController: emailTextEditingController),
                      SizedBox(height: 16.h),

                      // phone
                      MyTextFieldWithTitle(
                          title: AppString.phone,
                          onSubmitted: (p1) {},
                          validator: (p0) {
                            if (p0.isNotEmpty) {
                              if (!AppValidationRules.iraqiPhoneValidation
                                  .hasMatch(p0)) {
                                setState(() {
                                  phoneValid = false;
                                });
                              } else {
                                setState(() {
                                  phoneValid = true;
                                });
                              }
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
                          hintText: "07xxxxxxxxx , +964770xxxxxxxx",
                          onChanged: (p0) {},
                          errorValid: phoneValid,
                          icon: Icons.phone_iphone,
                          keyboardType: TextInputType.phone,
                          maxLength: 11,
                          textEditingController: phoneTextEditingController),
                      SizedBox(height: 16.h),

                      // Password
                      MyTextFieldWithTitle(
                          title: AppString.password,
                          onSubmitted: (p1) {},
                          validator: (p0) {
                            if (p0.isEmpty) {
                              setState(() {
                                pass1Valid = false;
                              });
                            } else if (!AppValidationRules.passwordValidation
                                .hasMatch(p0)) {
                              setState(() {
                                pass1Valid = false;
                              });
                            } else {
                              setState(() {
                                pass1Valid = true;
                              });
                            }
                          },
                          errorMessage: pass1Valid
                              ? ""
                              : password1TextEditingController.text.isEmpty
                                  ? AppString.enterPassword
                                  : AppString.unvalidEnterPassword,
                          suffixIcon: InkWell(
                            onTap: () {
                              setState(() {
                                _isSecure = !_isSecure;
                              });
                            },
                            child: Icon(
                              _isSecure
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: AppColor.primaryColor.withOpacity(0.3),
                            ),
                          ),
                          secure: _isSecure,
                          errorValid: pass1Valid,
                          hintText: AppString.enterPassword,
                          onChanged: (p0) {},
                          icon: Icons.password,
                          textInputAction: TextInputAction.next,
                          keyboardType: TextInputType.visiblePassword,
                          textEditingController:
                              password1TextEditingController),
                      SizedBox(height: 16.h),

                      // Password conf
                      MyTextFieldWithTitle(
                          title: AppString.passwordAgain,
                          validator: (p0) {
                            if (p0.isEmpty ||
                                password2TextEditingController.text !=
                                    password1TextEditingController.text) {
                              setState(() {
                                pass2Valid = false;
                              });
                            } else {
                              setState(() {
                                pass2Valid = true;
                              });
                            }
                          },
                          errorMessage: pass2Valid
                              ? ""
                              : password2TextEditingController.text.isEmpty
                                  ? AppString.enterPassword
                                  : AppString.passwordNotEquel,
                          suffixIcon: InkWell(
                            onTap: () {
                              setState(() {
                                _isSecure2 = !_isSecure2;
                              });
                            },
                            child: Icon(
                              _isSecure2
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: AppColor.primaryColor.withOpacity(0.3),
                            ),
                          ),
                          secure: _isSecure2,
                          hintText: AppString.enterePasswordAgain,
                          onChanged: (p0) {},
                          icon: Icons.password,
                          errorValid: pass2Valid,
                          onSubmitted: (p1) {},
                          textInputAction: TextInputAction.done,
                          keyboardType: TextInputType.visiblePassword,
                          textEditingController:
                              password2TextEditingController),

                      SizedBox(height: 32.h),

                      // login Button
                      (state is RegisterLoadingState)
                          ? Center(child: loader())
                          : MyButton(
                              title: "أنشاء حساب جديد",
                              onTap: () {
                                if (_key.currentState!.validate()) {
                                  if (validationForm()) {
                                    context.read<RegisterCubit>().register(
                                        email: emailTextEditingController.text,
                                        password:
                                            password1TextEditingController.text,
                                        firstName:
                                            fnameTextEditingController.text,
                                        lastName:
                                            lnameTextEditingController.text,
                                        phone: phoneTextEditingController.text);
                                  }
                                }
                              },
                            ),
                      SizedBox(height: 16.h),

                      // SignUp new Account
                      InkWell(
                        onTap: () {
                          Navigator.pushReplacementNamed(
                              context, RoutesName.login);
                          // Get.offNamed("/${MyPages.login}");
                        },
                        child: Text(
                          "هل لديك حساب بالفعل ؟",
                          style: TextStyle(
                              color: AppColor.primaryColor,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      SizedBox(height: 16.h),
                    ]),
                  ),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}
