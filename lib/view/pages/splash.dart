import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/controller/splash/cubit/splash_cubit.dart';
import 'package:risha/core/widgets/loader.dart';
import 'package:risha/core/routers/routers_name.dart';

import '../../core/theme/app_color.dart';
import '../../core/utility/app_image_url.dart';

class Splash extends StatelessWidget {
  const Splash({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SplashCubit(),
      child: Scaffold(
        backgroundColor: AppColor.primaryColor,
        body: BlocListener<SplashCubit, SplashState>(
          listener: (context, state) {
            if (state is SplashLoggingState) {
              Navigator.pushNamedAndRemoveUntil(
                  context, RoutesName.indexPage, (route) => false);
            } else if (state is SplashNotLoggingState) {
              Navigator.pushNamedAndRemoveUntil(
                  context, RoutesName.login, (route) => false);
            }
          },
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // logo
                Container(
                  padding: EdgeInsets.all(8.w),
                  width: MediaQuery.of(context).size.width * 0.5,
                  height: MediaQuery.of(context).size.width * 0.5,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(
                          MediaQuery.of(context).size.width * 0.45)),
                  child: ClipRRect(
                      child:
                          Image.asset(AppImageUrl.logo, fit: BoxFit.contain)),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.05,
                ),
                loader(color: Colors.white),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.05,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
