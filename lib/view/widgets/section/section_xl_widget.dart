import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/controller/section/cubit/section_cubit.dart';
import 'package:risha/core/routers/routers_name.dart';
import 'package:risha/core/widgets/my_network_image.dart';
import 'package:risha/model/section_model.dart';

import '../../../core/theme/app_color.dart';

class SectionXlWidget extends StatelessWidget {
  final SectionModel sectionModel;
  const SectionXlWidget({super.key, required this.sectionModel});

  @override
  Widget build(BuildContext context) {
    // SectionController controller = Get.find<SectionController>();
    return InkWell(
      onTap: () {
        final SectionCubit sectionCubit = context.read<SectionCubit>();

        sectionCubit.selectSection(context, sectionModel);
        Navigator.pushNamed(context, RoutesName.productsOfSection);
        // Get.toNamed("/${MyPages.productsOfSection}");
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8.w),
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(15.r)),
        child: Center(
            child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                sectionModel.name,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                softWrap: true,
                style: TextStyle(
                    fontSize: 18.sp,
                    color: AppColor.primaryColor,
                    fontWeight: FontWeight.w600),
              ),
            ),
            Container(
                padding: EdgeInsets.all(10.w),
                width: MediaQuery.of(context).size.width * 0.15,
                child: Center(child: MyNetworkImage(url: sectionModel.image)))
          ],
        )),
      ),
    );
  }
}
