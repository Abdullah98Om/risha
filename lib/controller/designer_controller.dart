// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:gallery_saver_plus/gallery_saver.dart';
// import 'package:get/get.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:lindi_sticker_widget/lindi_controller.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:risha/controller/product_detailes_controller.dart';
// import 'package:screenshot/screenshot.dart';

// import '../model/product_image_model.dart';
// import '../model/product_logo_option_model.dart';
// import '../utility/constant.dart';
// import '../utility/enums.dart';
// import '../utility/my_button.dart';
// import '../view/widgets/my_divider.dart';
// import '../view/widgets/my_snack_bar.dart';

// class DesignerController extends GetxController {
//   final ProductDetailesController _productDetailesController =
//       Get.find<ProductDetailesController>();

//   // String? mainImage;
//   File? logoImage;
//   Offset logoPosition = const Offset(100, 100);
//   double logoScale = 1.0;

//   ScreenshotController screenshotController = ScreenshotController();
//   LindiController controller =
//       LindiController(icons: [], borderColor: Colors.transparent);

//   List<ProductImage> images = [];
//   ProductImage? mainImage;
//   @override
//   void onInit() {
//     // TODO: implement onInit
//     images = _productDetailesController.product!.images;
//     if (images.isNotEmpty) {
//       mainImage = images.first;
//     }
//     super.onInit();
//   }

//   selectedMainImage(int index) {
//     mainImage = images[index];
//     update();
//   }

//   List<File> logos = [];
//   int? chooselogo;
//   Future<File?> pickImage({bool camera = false}) async {
//     final picker = ImagePicker();
//     final picked = await picker.pickImage(
//         source: camera ? ImageSource.camera : ImageSource.gallery);
//     if (picked != null) {
//       return File(picked.path);
//     } else {
//       return null;
//     }
//   }

//   createLogo(context) async {
//     final picked = await pickImage();
//     if (picked != null) {
//       logoImage = File(picked.path);
//       chooselogo = logos.length;

//       // chooseLogo(context, index: logos.length - 1);
//       // chooselogo = logoImage;
//       saveLogo(create: true);
//       showMyButtomSheet(context);

//       update();
//     }
//   }

//   bool saveLoader = false;
//   Future<void> saveImage() async {
//     saveLoader = true;
//     update();
//     // final status = await Permission.storage.request();
//     // if (status.isGranted) {
//     final image = await screenshotController.capture();
//     if (image != null) {
//       final directory = await getTemporaryDirectory(); // save in Cache
//       // final directory = await getExternalStorageDirectory(); // sava in android/data/com.risha/
//       final path =
//           '${directory.path}/edited_image_${DateTime.now().millisecondsSinceEpoch}.png';
//       final file = File(path);
//       await file.writeAsBytes(image);
//       GallerySaver.saveImage(file.path, albumName: "Risha").then((bool? done) {
//         mySnackBar(
//             title: "حفظ التصميم",
//             body: "تم حفظ تصميمك في المعرض بنجاح.",
//             colorText: Colors.white,
//             icon: Icons.save);
//       });
//       // ScaffoldMessenger.of(context)
//       //     .showSnackBar(SnackBar(content: Text("تم حفظ الصورة في: $path")));
//       // }
//     }
//     saveLoader = false;
//     update();
//   }

//   showMyButtomSheet(BuildContext context) {
//     Get.bottomSheet(
//         Container(
//           padding: EdgeInsets.all(16.w),
//           height: MediaQuery.sizeOf(context).height * 0.8,
//           width: MediaQuery.sizeOf(context).width,
//           decoration: BoxDecoration(
//               color: backgroundColor,
//               borderRadius: BorderRadius.only(
//                   topLeft: Radius.circular(30.r),
//                   topRight: Radius.circular(30.r))),
//           child: ListView(children: [
//             Center(
//                 child: Text(
//               "الملصق",
//               maxLines: 1,
//               softWrap: true,
//               overflow: TextOverflow.ellipsis,
//               style: TextStyle(
//                   color: primaryColor,
//                   fontSize: 22.sp,
//                   fontWeight: FontWeight.bold),
//             )),
//             SizedBox(height: 8.h),
//             const MyDivider(),
//             SizedBox(height: 8.h),
//             // logo choosed
//             SizedBox(
//               height: MediaQuery.of(context).size.width * 0.4,
//               width: MediaQuery.of(context).size.width,
//               child: Center(
//                   child: chooselogo != null
//                       ? Image.file(logos[chooselogo!], fit: BoxFit.contain)
//                       : const SizedBox.shrink()),
//             ),
//             SizedBox(height: 16.h),
//             // options Logo
//             GetBuilder<ProductDetailesController>(builder: (cont) {
//               return Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     //   SIZE logo Options (A4 , A3 , A5 )
//                     _productDetailesController.sizeLogoOptions.isNotEmpty
//                         ? Container(
//                             margin: EdgeInsets.symmetric(horizontal: 4.w),
//                             padding: EdgeInsets.symmetric(horizontal: 16.w),
//                             height: 40.h,
//                             decoration: BoxDecoration(
//                                 // color: Colors.amber,
//                                 border:
//                                     Border.all(color: primaryColor, width: 2),
//                                 borderRadius: BorderRadius.circular(15.r)),
//                             child: Center(
//                               child: DropdownButton(
//                                 // isExpanded: true,
//                                 underline: const SizedBox.shrink(),
//                                 icon: const Icon(Icons.arrow_drop_down,
//                                     color: primaryColor),
//                                 dropdownColor: primaryOpasityColor,
//                                 iconEnabledColor: primaryColorShade,
//                                 borderRadius: BorderRadius.circular(20.r),
//                                 elevation: 0,
//                                 value: _productDetailesController
//                                     .selectedLogosFinally[chooselogo!][0],
//                                 items: [
//                                   for (ProductLogoOptionModel s
//                                       in _productDetailesController
//                                           .sizeLogoOptions)
//                                     DropdownMenuItem(
//                                       value: s,
//                                       child: Center(
//                                         child: SizedBox(
//                                           width: MediaQuery.of(context)
//                                                   .size
//                                                   .width *
//                                               0.2,
//                                           child: Text(
//                                             s.name,
//                                             textAlign: TextAlign.center,
//                                             maxLines: 1,
//                                             overflow: TextOverflow.ellipsis,
//                                             softWrap: true,
//                                             style: const TextStyle(
//                                                 color: primaryColor,
//                                                 fontWeight: FontWeight.w400),
//                                           ),
//                                         ),
//                                       ),
//                                     )
//                                 ],
//                                 onChanged: (value) {
//                                   if (value != null) {
//                                     _productDetailesController
//                                         .changeSelectedLogoOption(
//                                             value, ProductLogoOptions.size);
//                                   }
//                                   // selectedColor = value!;
//                                 },
//                               ),
//                             ),
//                           )
//                         : const SizedBox.shrink(),

//                     // TYPE logo Options (DTF )
//                     _productDetailesController.typeLogoOptions.isNotEmpty
//                         ? Container(
//                             margin: EdgeInsets.symmetric(horizontal: 4.w),
//                             padding: EdgeInsets.symmetric(horizontal: 16.w),
//                             height: 40.h,
//                             decoration: BoxDecoration(
//                                 // color: Colors.amber,
//                                 border:
//                                     Border.all(color: primaryColor, width: 2),
//                                 borderRadius: BorderRadius.circular(15.r)),
//                             child: Center(
//                               child: DropdownButton(
//                                 // isExpanded: true,
//                                 underline: const SizedBox.shrink(),
//                                 icon: const Icon(Icons.arrow_drop_down,
//                                     color: primaryColor),
//                                 dropdownColor: primaryOpasityColor,
//                                 iconEnabledColor: primaryColorShade,
//                                 borderRadius: BorderRadius.circular(20.r),
//                                 elevation: 0,
//                                 value: _productDetailesController
//                                     .selectedLogosFinally[chooselogo!][1],
//                                 items: [
//                                   for (ProductLogoOptionModel s
//                                       in _productDetailesController
//                                           .typeLogoOptions)
//                                     DropdownMenuItem(
//                                       value: s,
//                                       child: Center(
//                                         child: SizedBox(
//                                           width: MediaQuery.of(context)
//                                                   .size
//                                                   .width *
//                                               0.2,
//                                           child: Text(
//                                             s.name,
//                                             textAlign: TextAlign.center,
//                                             maxLines: 1,
//                                             overflow: TextOverflow.ellipsis,
//                                             softWrap: true,
//                                             style: const TextStyle(
//                                                 color: primaryColor,
//                                                 fontWeight: FontWeight.w400),
//                                           ),
//                                         ),
//                                       ),
//                                     )
//                                 ],
//                                 onChanged: (value) {
//                                   if (value != null) {
//                                     _productDetailesController
//                                         .changeSelectedLogoOption(
//                                             value, ProductLogoOptions.type);
//                                   }
//                                   // selectedColor = value!;
//                                 },
//                               ),
//                             ),
//                           )
//                         : const SizedBox.shrink(),
//                   ]);
//             }),
//             SizedBox(height: 24.h),
//             Center(
//               child: SizedBox(
//                 width: MediaQuery.sizeOf(context).width,
//                 child: MyButton(
//                     title: "حفظ",
//                     color: color2,
//                     textColor: Colors.white,
//                     onTap: () {
//                       saveLogo(create: false);
//                     }),
//               ),
//             )
//           ]),
//         ),
//         backgroundColor: backgroundColor);
//   }

//   chooseLogo(context, {required int index}) {
//     chooselogo = index;
//     showMyButtomSheet(context);
//   }

//   deleteLogo(int index) {
//     if (controller.widgets.isNotEmpty) {
//       logos.removeAt(index);
//       controller.widgets[index].delete();
//       _productDetailesController.selectedLogosFinally.removeAt(index);
//       update();
//     }
//   }

//   saveLogo({required bool create}) {
//     if (_productDetailesController.selectedLogoSize != null &&
//         _productDetailesController.selectedLogoType != null) {
//       if (create) {
//         logos.add(logoImage!);

//         controller.add(Image.file(
//           logoImage!,
//           width: 100,
//           height: 100,
//         ));
//         _productDetailesController.selectedLogosFinally.add([
//           _productDetailesController.selectedLogoSize!,
//           _productDetailesController.selectedLogoType!
//         ]);
//       } else {
//         _productDetailesController.selectedLogosFinally[chooselogo!][0] =
//             _productDetailesController.selectedLogoSize!;
//         _productDetailesController.selectedLogosFinally[chooselogo!][1] =
//             _productDetailesController.selectedLogoType!;
//         Get.back();
//       }
//       _productDetailesController.update();

//       // Get.back();
//     }
//   }
// }
