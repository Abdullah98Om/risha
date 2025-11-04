import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/controller/auth/cubit/login_cubit.dart';
import 'package:risha/core/routers/routers_name.dart';
import 'package:risha/core/utility/app_string.dart';
import 'package:risha/core/widgets/loader.dart';
import 'package:risha/view/widgets/my_snack_bar.dart';
import '../../../../controller/auth/cubit/login_state.dart';
import '../../../../core/di/dependancy_injection.dart';
import '../../../../core/theme/app_color.dart';
import '../../../../core/widgets/my_button.dart';
import '../../../widgets/my_text_field.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _loginKey = GlobalKey<FormState>();
  TextEditingController emailLoginTextEditingController =
      TextEditingController(text: "");
  TextEditingController passwordLoginTextEditingController =
      TextEditingController(text: "");
  clearText() {
    emailLoginTextEditingController.clear();
    passwordLoginTextEditingController.clear();
  }

  @override
  void dispose() {
    emailLoginTextEditingController.dispose();
    passwordLoginTextEditingController.dispose();
    super.dispose();
  }

  bool _isSecure = true;
  bool _emailValidion = true;
  bool _passwordValidion = true;

  bool validationForm() {
    if (_emailValidion && _passwordValidion) {
      return true;
    } else {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<LoginCubit>(),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: BlocConsumer<LoginCubit, LoginState>(
          listener: (context, state) {
            if (state is LoginErrorState) {
              mySnackBar(
                  title: AppString.login,
                  body: state.message,
                  context: context);
            } else if (state is LoginSuccessState) {
              clearText();
              Navigator.pushNamedAndRemoveUntil(
                  context, RoutesName.indexPage, (route) => false);
            }
          },
          builder: (context, state) {
            return Form(
              key: _loginKey,
              child: Column(children: [
                SizedBox(height: 16.h),
                // Email
                MyTextFieldWithTitle(
                    title: AppString.email,
                    validator: (p0) {
                      if (p0.isEmpty) {
                        setState(() {
                          _emailValidion = false;
                        });
                      } else {
                        setState(() {
                          _emailValidion = true;
                        });
                      }
                    },
                    hintText: AppString.enterEmail,
                    onSubmitted: (p1) {},
                    onChanged: (p0) {},
                    keyboardType: TextInputType.emailAddress,
                    icon: Icons.email,
                    errorValid: _emailValidion,
                    errorMessage: _emailValidion
                        ? ''
                        // : emailLoginTextEditingController.text.isEmpty?

                        : AppString.enterEmail,
                    // : AppString.unvalidEnterEmail,
                    textEditingController: emailLoginTextEditingController),

                SizedBox(height: 16.h),
                // Password
                MyTextFieldWithTitle(
                  title: AppString.password,
                  onSubmitted: (p1) {
                    // login();
                  },
                  secure: _isSecure,
                  validator: (p0) {
                    if (p0.isEmpty) {
                      setState(() {
                        _passwordValidion = false;
                      });
                    } else {
                      setState(() {
                        _passwordValidion = true;
                      });
                    }
                  },
                  errorValid: _passwordValidion,
                  errorMessage:
                      _passwordValidion ? "" : AppString.enterPassword,
                  hintText: AppString.enterPassword,
                  onChanged: (p0) {},
                  icon: Icons.password,
                  keyboardType: TextInputType.visiblePassword,
                  textEditingController: passwordLoginTextEditingController,
                  textInputAction: TextInputAction.done,
                  suffixIcon: InkWell(
                    onTap: () {
                      setState(() {
                        _isSecure = !_isSecure;
                      });
                    },
                    child: Icon(
                      _isSecure ? Icons.visibility : Icons.visibility_off,
                      color: AppColor.primaryColor.withOpacity(0.3),
                    ),
                  ),
                ),
                SizedBox(height: 16.h),
                // Forget password
                SizedBox(
                  width: MediaQuery.sizeOf(context).width,
                  child: InkWell(
                    onTap: () {
                      Navigator.pushReplacementNamed(
                          context, RoutesName.forgotPasswordPage);
                      // Get.toNamed("/${MyPages.forgotPasswordPage}");
                    },
                    child: Text(
                      "هل نسيت كلمة المرور ؟",
                      maxLines: 1,
                      textAlign: TextAlign.end,
                      style: TextStyle(
                          color: AppColor.color2,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
                SizedBox(height: 32.h),

                // login Button
                (state is LoginLoadingState)
                    ? Center(child: loader())
                    : MyButton(
                        title: "تسجيل دخول",
                        onTap: () {
                          if (_loginKey.currentState!.validate()) {
                            if (validationForm()) {
                              context.read<LoginCubit>().login(
                                  emailLoginTextEditingController.text,
                                  passwordLoginTextEditingController.text);
                            }
                          }
                        },
                      ),
                SizedBox(height: 16.h),

                // SignUp new Account
                InkWell(
                  onTap: () {
                    Navigator.pushReplacementNamed(context, RoutesName.signUp);
                    // Get.offNamed("/${MyPages.signUp}");
                  },
                  child: Text(
                    "أنشاء حساب جديد ؟",
                    style: TextStyle(
                        color: AppColor.primaryColor,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(height: 16.h),
              ]),
            );
          },
        ),
      ),
    );
  }
}
