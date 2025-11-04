import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:risha/controller/orders/my_orders/orders_cubit.dart';
import 'package:risha/core/theme/app_color.dart';
import 'package:risha/model/order/order_model.dart';
import 'package:risha/servicies/auth_services.dart';
import 'package:risha/view/pages/about.dart';
import 'package:risha/view/pages/cart/cart.dart';
import 'package:risha/view/pages/cart/cart_item_page.dart';
import 'package:risha/view/pages/map.dart';
import 'package:risha/view/pages/community/my_community.dart';
import 'package:risha/view/pages/my_location.dart';
import 'package:risha/view/pages/on_boarding/on_boarding_page.dart';
import 'package:risha/view/pages/order/final_order.dart';
import 'package:risha/view/pages/order/my_orders.dart';
import 'package:risha/view/pages/order/order_info_form.dart';
import 'package:risha/view/pages/order/show_order.dart';
import 'package:risha/view/pages/product/choose_logo.dart';
import 'package:risha/view/pages/product/products_of_section.dart';
import 'package:risha/view/pages/product/products_page.dart';
import 'package:risha/view/pages/splash.dart';
import 'package:risha/view/pages/user/forgot_password.dart';
import 'package:risha/view/pages/user/login.dart';
import 'package:risha/view/pages/user/my_profile.dart';
import 'package:risha/view/pages/user/signup.dart';
import 'package:risha/view/widgets/appbar/my_main_appbar.dart';

import '../../controller/designer/cubit/designer_cubit.dart';
import '../../controller/product/product/product_cubit.dart';
import '../../view/pages/cart/create_item_for_cart.dart';
import '../../view/pages/product/create_design_for_order.dart';
import '../../view/pages/index.dart';
import '../di/dependancy_injection.dart';
import '../../view/pages/product/product_detaile.dart';
import 'routers_name.dart';

class Routes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    AuthService authService = getIt<AuthService>();
    final isLoggedIn = authService.isLoggedIn;
    // الصفحات التي تتطلب تسجيل دخول
    const protectedRoutes = [
      RoutesName.cart,
      RoutesName.cartItem,
      RoutesName.createDesignForOrder,
      RoutesName.finalOrder,
      RoutesName.myMap,
      RoutesName.myCommunity,
      RoutesName.myLocation,
      RoutesName.myOrders,
      RoutesName.myProfile,
      RoutesName.orderInfoForm,
      RoutesName.showOrder,
      RoutesName.chooseLogoPage,
      RoutesName.createItemForCart,
    ];

    // إذا المستخدم ليس مسجل دخول ويحاول الدخول لصفحة محمية، نحوله لصفحة تسجيل الدخول
    if (!isLoggedIn && protectedRoutes.contains(settings.name)) {
      return MaterialPageRoute(
        builder: (BuildContext context) => const Login(),
      );
    }
    switch (settings.name) {
      case RoutesName.onBoarding:
        return MaterialPageRoute(
            builder: (BuildContext context) => const OnBoardingPage());
      case RoutesName.splash:
        return MaterialPageRoute(
            builder: (BuildContext context) => const Splash());

      case RoutesName.indexPage:
        return MaterialPageRoute(
            builder: (BuildContext context) => const IndexPage());

      case RoutesName.about:
        return MaterialPageRoute(
            builder: (BuildContext context) => const About());

      case RoutesName.cart:
        return MaterialPageRoute(
            builder: (BuildContext context) => const Cart());

      case RoutesName.createItemForCart:
        final designerCubit = settings.arguments as DesignerCubit;
        return MaterialPageRoute(
            builder: (BuildContext context) => BlocProvider.value(
                  value: designerCubit,
                  child: const CreateItemForCart(),
                ));

      case RoutesName.cartItem:
        // final arg = settings.arguments as CartItemModel;
        return MaterialPageRoute(
            builder: (BuildContext context) => const CartItemPage(
                // cartItemModel: arg
                ));

      case RoutesName.createDesignForOrder:
        final designerCubit = settings.arguments as DesignerCubit;
        return MaterialPageRoute(
            builder: (BuildContext context) => BlocProvider.value(
                  value: designerCubit,
                  child: const CreateDesignForOrder(),
                ));
      case RoutesName.chooseLogoPage:
        final designerCubit = settings.arguments as DesignerCubit;
        return MaterialPageRoute(
            builder: (BuildContext context) => BlocProvider.value(
                  value: designerCubit,
                  child: const ChooseLogo(),
                ));

      case RoutesName.finalOrder:
        return MaterialPageRoute(
            builder: (BuildContext context) => const FinalOrder());

      case RoutesName.forgotPasswordPage:
        return MaterialPageRoute(
            builder: (BuildContext context) => const ForgotPasswordPage());

      case RoutesName.login:
        return MaterialPageRoute(
            builder: (BuildContext context) => const Login());

      case RoutesName.myMap:
        final order = settings.arguments as OrderModel;
        return MaterialPageRoute(
            builder: (BuildContext context) => MyMap(order: order));

      case RoutesName.myCommunity:
        return MaterialPageRoute(
            builder: (BuildContext context) => const MyCommunity());

      case RoutesName.myLocation:
        return MaterialPageRoute(
            builder: (BuildContext context) => const MyLocation());

      case RoutesName.myOrders:
        return MaterialPageRoute(
            builder: (BuildContext context) => const MyOrders());

      case RoutesName.myProfile:
        return MaterialPageRoute(
            builder: (BuildContext context) => const MyProfile());

      case RoutesName.orderInfoForm:
        return MaterialPageRoute(
            builder: (BuildContext context) => const OrderInfoForm());

      case RoutesName.productsPage:
        return MaterialPageRoute(
          builder: (context) => BlocProvider<ProductCubit>(
            create: (_) => getIt<ProductCubit>(),
            child: const ProductsPage(),
          ),
        );

      case RoutesName.productDetaile:
        return MaterialPageRoute(
          builder: (context) => const ProductDetaile(),
        );

      case RoutesName.productsOfSection:
        return MaterialPageRoute(
            builder: (BuildContext context) => const ProductsOfSection());

      case RoutesName.showOrder:
        final ordersCubit = settings.arguments as OrdersCubit;
        return MaterialPageRoute(
            builder: (BuildContext context) => BlocProvider.value(
                  value: ordersCubit,
                  child: const ShowOrder(),
                ));

      case RoutesName.signUp:
        return MaterialPageRoute(
            builder: (BuildContext context) => const SignupPage());

      default:
        return MaterialPageRoute(builder: (_) {
          return Scaffold(
            appBar: myAppBar(title: "خطأ في الأنتقال"),
            backgroundColor: AppColor.backgroundColor,
            body: const Center(
              child: Text(
                'لا توجد صفحة ..',
                style: TextStyle(color: AppColor.secondryColor),
              ),
            ),
          );
        });
    }
  }
}
