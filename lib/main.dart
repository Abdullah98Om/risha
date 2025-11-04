import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:risha/controller/auth/profile/profile_cubit.dart';
import 'package:risha/controller/cart/cubit/cart_cubit.dart';
import 'package:risha/controller/product/cubit/products_section_cubit.dart';
import 'package:risha/controller/section/cubit/section_cubit.dart';
import 'package:risha/core/routers/routers.dart';
import 'package:risha/core/routers/routers_name.dart';
import 'package:risha/core/utility/storage/storage_key.dart';
import 'package:risha/core/utility/storage/storage_services.dart';
import 'controller/product/product/product_cubit.dart';
import 'controller/product/product/product_search/product_search_cubit.dart';
import 'controller/product/product_detaile/product_detailes_cubit.dart';
import 'core/theme/app_color.dart';
import 'core/utility/constant.dart';
import 'core/di/dependancy_injection.dart';

Future<void> initial() async {
  await Future.wait([
    GetStorage.init(),
    DependancyInjection.init(),
    MobileAds.instance.initialize()
  ]);
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await GetStorage.init();
  // await DependancyInjection.init();
  // await MobileAds.instance.initialize();
  await initial();
  // runApp(MyApp());

  runApp(MultiBlocProvider(
          providers: [
        BlocProvider<CartCubit>(create: (_) => getIt<CartCubit>()),
        BlocProvider<ProfileCubit>(create: (_) => getIt<ProfileCubit>()),
        BlocProvider<ProductCubit>(create: (_) => getIt<ProductCubit>()),
        BlocProvider<ProductsSectionCubit>(
            create: (_) => getIt<ProductsSectionCubit>()),
        BlocProvider<SectionCubit>(create: (_) => getIt<SectionCubit>()),
        BlocProvider<ProductDetailesCubit>(
            create: (_) => getIt<ProductDetailesCubit>()),
        BlocProvider<ProductSearchCubit>(
            create: (_) => getIt<ProductSearchCubit>()),
      ],
          child: DevicePreview(
              enabled: true, // يمكنك إيقافها عند الحاجة عن طريق جعلها false
              builder: (context) => const MyApp())) // استبدل بـ اسم تطبيقك
      );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    bool isSkipedOnBoarding =
        getIt<StorageServices>().getValue(AppStorageKey.isSkippedOnBoarding) ??
            false;
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: [
      SystemUiOverlay.bottom,
      SystemUiOverlay.top
    ]); // اظهار الشريط السفلي فقط

//     SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: [
//   SystemUiOverlay.top
// ]);

    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp, // التدوير
      DeviceOrientation.portraitDown,
    ]);
    return ScreenUtilInit(
      designSize: const Size(411, 890), // حجم التصميم الأصلي (حسب تصميمك)
      minTextAdapt: true, // يجعل النصوص متجاوبة
      splitScreenMode: true, // يدعم الشاشات الكبيرة مثل التابلت

      child: MaterialApp(
        // Locale('ar', 'SA')
        locale: const Locale('ar', 'SA'),
        supportedLocales: const [
          Locale('en'), // English locale
          Locale('ar', 'SA'), // Arabic locale
        ],
        // تفعيل الترجمة الافتراضية من Flutter للعربية
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        debugShowCheckedModeBanner: false,
        // initialBinding: Binding(),
        theme:
            // AppTheme.darkThemeMode
            ThemeData(
          scaffoldBackgroundColor: AppColor.backgroundColor,
          fontFamily: arFont, // "Roboto"
          primarySwatch: Colors.blue,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        onGenerateRoute: Routes.generateRoute,
        initialRoute:
            //   RoutesName.page3d
            isSkipedOnBoarding ? RoutesName.splash : RoutesName.onBoarding,
      ),
    );
  }
}
