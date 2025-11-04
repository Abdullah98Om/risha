import 'dart:ui';

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/controller/section/cubit/section_cubit.dart';
import 'package:risha/core/routers/routers_name.dart';
import 'package:risha/core/utility/media_query.dart';

import '../../../../core/utility/clipper/curve_clipper.dart';
import '../../../../core/utility/clipper/paint_curve_line.dart';
import '../../../../core/theme/app_color.dart';
import '../../../../core/widgets/my_network_image.dart';

// class SectionPart extends StatefulWidget {
//   const SectionPart({super.key});

//   @override
//   State<SectionPart> createState() => _SectionPartState();
// }

// class _SectionPartState extends State<SectionPart> {
//   @override
//   void didChangeDependencies() {
//     paintSections(context);
//     super.didChangeDependencies();
//   }

//   Widget? line;
//   List<Offset> points = [];
//   Size? sizePaint;
//   paintSections(context) {
//     // تأجيل حساب النقاط بعد بناء واجهة المستخدم
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       sizePaint = Size(MediaQuery.sizeOf(context).width, 160);
//       line = CustomPaint(
//         size: sizePaint!,
//         painter: PaintCurvePainter(),
//       );
//       final painter = PaintCurvePainter();

//       final canvas = Canvas(
//           PictureRecorder(),
//           Rect.fromPoints(
//               const Offset(0, 0), sizePaint!.bottomRight(Offset.zero)));

//       painter.paint(canvas, sizePaint!); // رسم المنحنى باستخدام الحجم الصحيح

//       points = painter.points; // تحديث النقاط بعد الحساب
//       if (points.length > 2) {
//         points.removeAt(0);
//         points.removeLast();
//       }

//       setState(() {
//         widthPage = MediaQuery.sizeOf(context).width;
//         print(points);
//       });
//     });
//   }

//   PageController pageController = PageController();
//   double widthPage = 0;

//   @override
//   Widget build(BuildContext context) {
//     print("builllllllld section Part");
//     return BlocBuilder<SectionCubit, SectionState>(
//       builder: (context, state) {
//         if (state is SectionLoadedState) {
//           return Column(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               Stack(
//                 children: [
//                   ClipPath(
//                     clipper: MyCurveClipper(),
//                     child: Container(
//                       height: 120.h,
//                       color: AppColor.primaryColor,
//                     ),
//                   ),
//                   if (line != null) line!,
//                   if (points.isNotEmpty)
//                     if (state.sections.isNotEmpty)
//                       for (int i = 0;
//                           i < state.sections[state.currentPage].length;
//                           i++)
//                         Positioned(
//                           left: points[i].dx - 30.w, // لتوسيط الأيقونة
//                           top: points[i].dy - 30.h, // لتوسيط الأيقونة
//                           child: InkWell(
//                             onTap: () {
//                               print("object2222222222");
//                               print("object");
//                               SectionCubit sectionCubit =
//                                   context.read<SectionCubit>();
//                               final currentSection =
//                                   state.sections[state.currentPage][i];
//                               sectionCubit.selectSection(
//                                   context, currentSection);

//                               Navigator.pushNamed(
//                                   context, RoutesName.productsOfSection);
//                             },
//                             child: Container(
//                               color: Colors.transparent,
//                               child: FadeInRight(
//                                 duration: const Duration(milliseconds: 800),
//                                 from: (50 * i.toDouble()) + 50,
//                                 child: SlideInRight(
//                                   curve: Curves.easeInOut,
//                                   from: 100 * i.toDouble(),
//                                   // duration: Duration(seconds: 800),
//                                   child: Column(
//                                     mainAxisAlignment: MainAxisAlignment.start,
//                                     children: [
//                                       ClipOval(
//                                         child: Container(
//                                             height: 50.h,
//                                             width: 50.w,
//                                             padding: EdgeInsets.all(10.w),
//                                             decoration: const BoxDecoration(
//                                               color: AppColor.secondryColor,
//                                             ),
//                                             child: Center(
//                                               child: MyNetworkImage(
//                                                   fit: BoxFit.contain,
//                                                   url: state
//                                                       .sections[
//                                                           state.currentPage][i]
//                                                       .image),
//                                             )),
//                                       ),
//                                       SizedBox(height: 10.h),
//                                       SizedBox(
//                                         width: 60.w,
//                                         child: Text(
//                                             state.sections[state.currentPage][i]
//                                                 .name,
//                                             maxLines: 1,
//                                             softWrap: true,
//                                             overflow: TextOverflow.ellipsis,
//                                             textAlign: TextAlign.center,
//                                             style: TextStyle(
//                                                 color: AppColor.primaryColor,
//                                                 fontSize: 14.sp,
//                                                 fontWeight: FontWeight.bold)),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                   Container(
//                     height: 120.h,
//                     width: MediaQuery.sizeOf(context).width,
//                     color: Colors.transparent,
//                     child: PageView.builder(
//                       scrollDirection: Axis.horizontal,
//                       itemCount: state.sections.length,
//                       controller: pageController,
//                       onPageChanged: (int value) {
//                         print("object111111");
//                         context.read<SectionCubit>().chanePage(value);
//                       },
//                       itemBuilder: (context, index) {
//                         return SizedBox(
//                           width: MediaQuery.sizeOf(context).width * 0.3,
//                         );
//                       },
//                     ),
//                   )
//                 ],
//               ),

//               //
//               SizedBox(
//                 height: 10.h,
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     for (int i = 0; i < state.sections.length; i++)
//                       i == state.currentPage
//                           ? AnimatedContainer(
//                               duration: const Duration(milliseconds: 400),
//                               height: 4,
//                               margin: const EdgeInsets.symmetric(horizontal: 2),
//                               width: 0 == 0 ? 35 : 10,
//                               decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(5),
//                                   color: 0 == 0
//                                       ? AppColor.secondryColor
//                                       : AppColor.secondryColor),
//                             )
//                           : AnimatedContainer(
//                               duration: const Duration(milliseconds: 400),
//                               height: 4,
//                               margin: const EdgeInsets.symmetric(horizontal: 2),
//                               width: 1 == 0 ? 35 : 10,
//                               decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(5),
//                                   color: 1 == 0
//                                       ? AppColor.secondryColor
//                                       : AppColor.secondryColor),
//                             ),
//                   ],
//                 ),
//               ),
//             ],
//           );
//         } else {
//           return const SizedBox.shrink();
//         }
//       },
//     );
//   }
// }

class SectionPart extends StatefulWidget {
  const SectionPart({super.key});

  @override
  State<SectionPart> createState() => _SectionPartState();
}

class _SectionPartState extends State<SectionPart> {
  @override
  void didChangeDependencies() {
    paintSections(context);
    super.didChangeDependencies();
  }

  Widget? line;
  List<Offset> points = [];
  Size? sizePaint;
  paintSections(context) {
    // تأجيل حساب النقاط بعد بناء واجهة المستخدم
    WidgetsBinding.instance.addPostFrameCallback((_) {
      sizePaint = Size(MediaQuery.sizeOf(context).width, 160);
      line = CustomPaint(
        size: sizePaint!,
        painter: PaintCurvePainter(),
      );
      final painter = PaintCurvePainter();

      final canvas = Canvas(
          PictureRecorder(),
          Rect.fromPoints(
              const Offset(0, 0), sizePaint!.bottomRight(Offset.zero)));

      painter.paint(canvas, sizePaint!); // رسم المنحنى باستخدام الحجم الصحيح

      points = painter.points; // تحديث النقاط بعد الحساب
      if (points.length > 2) {
        points.removeAt(0);
        points.removeLast();
      }

      setState(() {
        widthPage = MediaQuery.sizeOf(context).width;
        print(points);
      });
    });
  }

  PageController pageController = PageController();
  double widthPage = 0;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SectionCubit, SectionState>(
      builder: (context, state) {
        if (state is SectionLoadedState) {
          return Column(
            children: [
              SizedBox(
                height: 160.h,
                width: MediaQuery.sizeOf(context).width,
                child: Stack(
                  children: [
                    // الخلفية المنحنية
                    ClipPath(
                      clipper: MyCurveClipper(),
                      child: Container(
                        height: 120.h,
                        color: AppColor.primaryColor,
                      ),
                    ),

                    // المنحنى المرسوم
                    if (line != null) line!,

                    // PageView القابل للسحب
                    PageView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: state.sections.length,
                      controller: pageController,
                      onPageChanged: (int value) {
                        context.read<SectionCubit>().chanePage(value);
                      },
                      itemBuilder: (context, index) {
                        return const SizedBox(); // لا نحتاج شيء هنا
                      },
                    ),

                    // الأزرار الدائرية فوق المنحنى
                    if (points.isNotEmpty && state.sections.isNotEmpty)
                      ...List.generate(
                        state.sections[state.currentPage].length,
                        (i) {
                          final section = state.sections[state.currentPage][i];
                          return Positioned(
                            left: (appWidth(context) - points[i].dx) - 30.w,
                            top: points[i].dy - 30.h,
                            child: GestureDetector(
                              onTap: () {
                                context
                                    .read<SectionCubit>()
                                    .selectSection(context, section);

                                Navigator.pushNamed(
                                    context, RoutesName.productsOfSection);
                              },
                              child: FadeInLeft(
                                key: ValueKey(
                                    "${state.currentPage}_$i"), // 🔑 يجبر التحريك
                                duration: const Duration(milliseconds: 800),
                                from: (75 * i.toDouble()) + 50,
                                child: SlideInLeft(
                                  curve: Curves.easeInOut,
                                  from: (75 * i.toDouble()) + 50,
                                  child: Column(
                                    children: [
                                      ClipOval(
                                        child: Container(
                                          height: 50.h,
                                          width: 50.w,
                                          padding: EdgeInsets.all(10.w),
                                          decoration: const BoxDecoration(
                                            color: AppColor.color1,
                                          ),
                                          child: MyNetworkImage(
                                            fit: BoxFit.contain,
                                            url: section.image,
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: 10.h),
                                      SizedBox(
                                        width: 60.w,
                                        child: Text(
                                          section.name,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: AppColor.primaryColor,
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                  ],
                ),
              ),

              // مؤشر الصفحات
              SizedBox(
                height: 10.h,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    state.sections.length,
                    (i) => AnimatedContainer(
                      duration: const Duration(milliseconds: 400),
                      height: 4,
                      margin: const EdgeInsets.symmetric(horizontal: 2),
                      width: i == state.currentPage ? 35 : 10,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        color: i == state.currentPage
                            ? AppColor.color1
                            : AppColor.color1.withOpacity(0.3),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}
