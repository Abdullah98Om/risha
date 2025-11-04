import 'package:get_it/get_it.dart';
import 'package:risha/api/dio_client.dart';
import 'package:risha/controller/auth/cubit/login_cubit.dart';
import 'package:risha/controller/auth/cubit/register_cubit.dart';
import 'package:risha/controller/auth/profile/profile_cubit.dart';
import 'package:risha/controller/product/cubit/products_star/products_star_cubit.dart';
import 'package:risha/controller/product/product/product_cubit.dart';
import 'package:risha/servicies/order_services.dart';
import 'package:risha/servicies/product_services.dart';
import 'package:risha/servicies/auth_services.dart';
import 'package:risha/core/utility/sqldb.dart';

import '../../controller/cart/cubit/cart_cubit.dart';
import '../../controller/community/cubit/community_cubit.dart';
import '../../controller/designer/cubit/designer_cubit.dart';
import '../../controller/index/index_cubit.dart';
import '../../controller/orders/my_orders/orders_cubit.dart';
import '../../controller/product/product/product_search/product_search_cubit.dart';
import '../../controller/product/product_detaile/product_detailes_cubit.dart';
import '../../controller/product/cubit/products_section_cubit.dart';
import '../../controller/section/cubit/section_cubit.dart';
import '../../controller/shaipping/shaipping_cubit.dart';
import '../../servicies/cart_services.dart';
import '../../servicies/community_services.dart';
import '../utility/storage/storage_services.dart';

GetIt getIt = GetIt.instance;

class DependancyInjection {
  static Future<void> init() async {
    //////////////////////////////////////////////////////////////////////////////////////////////////////////
    /////////////////////////////////// Servies /////////////////////////////////////////////////////////////////////////////////////////////////////////////

    // DioClient
    getIt.registerLazySingleton<DioClient>(() => DioClient());

    // SqlDb
    getIt.registerLazySingleton<SqlDb>(() => SqlDb());

    // Storage Services
    getIt.registerLazySingleton<StorageServices>(() => StorageServices()); //
    ////////////////////////////////////////////////////////////////////////////////////////////////

    // AuthService
    getIt.registerLazySingleton<AuthService>(
        () => AuthService(getIt<DioClient>(), getIt<StorageServices>()));

    // Product Service
    getIt.registerLazySingleton<ProductService>(
        () => ProductService(getIt<DioClient>()));

    // Community Service
    getIt.registerLazySingleton<CommunityServices>(
        () => CommunityServices(getIt<DioClient>()));

    // cart Service
    getIt.registerLazySingleton<CartServices>(
        () => CartServices(getIt<SqlDb>()));

    // Order Service
    getIt.registerLazySingleton<OrderServices>(
        () => OrderServices(getIt<DioClient>()));

    /////////////////////////////////////////////////////////////////////////////////////////////////////
    //////////////////////////////////// Bloc && Cubit ///////////////////////////////////////////////////////////////////////////////////

    // Login Cubit
    getIt.registerFactory<LoginCubit>(() => LoginCubit(getIt<AuthService>()));

    // Index Cubit
    getIt.registerFactory<IndexCubit>(() => IndexCubit());

    // Register Cubit
    getIt.registerFactory<RegisterCubit>(
        () => RegisterCubit(getIt<AuthService>()));

    // Profile Cubit
    getIt.registerFactory<ProfileCubit>(
        () => ProfileCubit(getIt<AuthService>()));

    // Products Star Cubit
    getIt.registerFactory<ProductsStarCubit>(
        () => ProductsStarCubit(getIt<ProductService>()));

    // Product Cubit
    getIt.registerFactory<ProductCubit>(
        () => ProductCubit(getIt<ProductService>()));

    // Product Detailes Cubit
    getIt.registerFactory<ProductDetailesCubit>(() => ProductDetailesCubit(
        // getIt<ProductCubit>()
        ));

    // Products Section Cubit
    getIt.registerFactory<ProductsSectionCubit>(
        () => ProductsSectionCubit(getIt<ProductService>()));

    // Products Search Cubit
    getIt.registerFactory<ProductSearchCubit>(
        () => ProductSearchCubit(getIt<ProductService>()));

    // Section Cubit
    getIt.registerFactory<SectionCubit>(
        () => SectionCubit(getIt<ProductService>()));

    // Order Cubit
    getIt.registerFactory<OrdersCubit>(
        () => OrdersCubit(getIt<OrderServices>()));

    // Designer Cubit
    getIt.registerFactory<DesignerCubit>(() => DesignerCubit());

    // Shaipping Cubit
    getIt.registerFactory<ShaippingCubit>(
        () => ShaippingCubit(getIt<OrderServices>()));

    // Cart Cubit
    getIt.registerFactory<CartCubit>(
        () => CartCubit(getIt<CartServices>(), getIt<ProductService>()));

    // Community Cubit
    getIt.registerFactory<CommunityCubit>(
        () => CommunityCubit(getIt<CommunityServices>()));
  }
}
