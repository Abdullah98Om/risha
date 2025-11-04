import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/controller/index/index_cubit.dart';
import 'package:risha/core/di/dependancy_injection.dart';
import 'package:risha/core/utility/constant.dart';
import '../widgets/appbar/my_main_appbar.dart';
import '../widgets/buttom_navbar/my_buttom_navbar.dart';
import '../widgets/drawer/my_drawer_body.dart';

class IndexPage extends StatefulWidget {
  const IndexPage({super.key});

  @override
  State<IndexPage> createState() => _IndexPageState();
}

class _IndexPageState extends State<IndexPage> {
  final advancedDrawerController = AdvancedDrawerController();
  late final IndexCubit indexCubit;

  @override
  void initState() {
    super.initState();
    indexCubit = getIt<IndexCubit>();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: indexCubit,
      child: AdvancedDrawer(
          backdrop: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(gradient: linearGradient1),
          ),
          controller: advancedDrawerController,
          animationCurve: Curves.easeInOut,
          animationDuration: const Duration(milliseconds: 350),
          animateChildDecoration: true,
          rtlOpening: true, // true with arabic language
          openScale: 0.85, // حجم الشاشة بعد عرض ال drawer
          disabledGestures: false,
          childDecoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(20.r)),
          ),
          drawer: const MyDrawerBody(),
          child: BlocBuilder<IndexCubit, IndexState>(
            builder: (context, state) {
              final cubit = context.read<IndexCubit>();
              if (state is IndexChangePageState) {
                return Scaffold(
                  appBar: myMainAppBar(advancedDrawerController,
                      title: state.selectedTitle),
                  body: Stack(
                    children: [
                      // حتى ما يعيد بناء الواجهات
                      IndexedStack(
                        index: state.selectedPage,
                        children: cubit.listWidgets,
                      ),
                      // buttom nav bar
                      MyButtomNavBar(selectedPage: state.selectedPage)
                    ],
                  ),
                );
              } else {
                return const Scaffold();
              }
            },
          )),
    );
  }
}
