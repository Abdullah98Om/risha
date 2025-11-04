import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/core/di/dependancy_injection.dart';
import 'package:risha/core/widgets/loader.dart';
import 'package:risha/view/widgets/empty_text_widget.dart';
import '../../../controller/community/cubit/community_cubit.dart';
import '../../../core/theme/app_color.dart';
import '../../widgets/appbar/my_main_appbar.dart';
import 'widgets/community_cart.dart';

class MyCommunity extends StatelessWidget {
  const MyCommunity({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<CommunityCubit>(),
      child: Builder(builder: (context) {
        return Scaffold(
          backgroundColor: AppColor.backgroundColor,
          appBar: myAppBar(title: "مجتمعنا"),
          body: Padding(
            padding: EdgeInsets.all(16.w),
            child: BlocBuilder<CommunityCubit, CommunityState>(
              builder: (context, state) {
                if (state is CommunityInitialState) {
                  return loader();
                } else if (state is CommunityLoadedState) {
                  return ListView.builder(
                    itemCount: state.communties.length,
                    itemBuilder: (context, index) {
                      return FadeInRight(
                          duration: const Duration(milliseconds: 700),
                          from: (50 * index.toDouble()) + 50,
                          child: CommunityCard(
                              community: state.communties[index]));
                    },
                  );
                } else if (state is CommunityEmptyState) {
                  return const EmptyText(txt: "لا توجد بيانات");
                } else {
                  return const EmptyText(txt: "حدث خطأ ..");
                }
              },
            ),
          ),
        );
      }),
    );
  }
}
