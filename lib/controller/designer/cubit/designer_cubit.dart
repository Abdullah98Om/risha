import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gallery_saver_plus/gallery_saver.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lindi_sticker_widget/lindi_controller.dart';
import 'package:path_provider/path_provider.dart';
import 'package:risha/core/routers/routers_name.dart';
import 'package:risha/core/utility/picked_image.dart';
import 'package:risha/model/product/product_logo_option_model.dart';
import 'package:risha/model/product/product_model.dart';
import 'package:risha/core/utility/enums.dart';
import 'package:screenshot/screenshot.dart';

import '../../../model/logo_design/logo_item.dart';
import '../../../model/product/product_image_model.dart';
import '../../../view/widgets/my_snack_bar.dart';
import 'designer_state.dart';

class DesignerCubit extends Cubit<DesignerState> {
  DesignerCubit() : super(const DesignerState());

  void initOptions(ProductModel product) {
    List<ProductLogoOptionModel> logoSizes = [];
    List<ProductLogoOptionModel> logoTypes = [];

    for (var op in product.logoOptions) {
      if (op.type == ProductLogoOptions.size.name) {
        logoSizes.add(op);
      } else if (op.type == ProductLogoOptions.type.name) {
        logoTypes.add(op);
      }
    }

    emit(state.copyWith(
      sizeLogoOptions: logoSizes,
      typeLogoOptions: logoTypes,
      selectedLogoSize: logoSizes.isNotEmpty ? logoSizes.first : null,
      selectedLogoType: logoTypes.isNotEmpty ? logoTypes.first : null,
      mainImage: product.images.isNotEmpty ? product.images.first : null,
      productSelected: product,
    ));
  }

  void changeSelectedLogoOption(
      int index, ProductLogoOptionModel option, ProductLogoOptions op) {
    final updatedLogos = List<LogoItemModel>.from(state.logos);
    final oldLogo = updatedLogos[index];
    switch (op) {
      case ProductLogoOptions.size:
        updatedLogos[index] = oldLogo.copyWith(size: option);
        // emit(state.copyWith(selectedLogoSize: option));
        break;
      case ProductLogoOptions.type:
        updatedLogos[index] = oldLogo.copyWith(type: option);
        // emit(state.copyWith(selectedLogoType: option));
        break;
    }

    emit(state.copyWith(logos: updatedLogos));
  }

  selectedMainImage(ProductImage img) {
    emit(state.copyWith(mainImage: img));
  }

  ScreenshotController screenshotController = ScreenshotController();
  Future<void> saveImage(context) async {
    emit(state.copyWith(saveLoader: true));
    final image = await screenshotController.capture();
    if (image != null) {
      final directory = await getTemporaryDirectory(); // save in Cache
      // final directory = await getExternalStorageDirectory(); // sava in android/data/com.risha/
      final path =
          '${directory.path}/edited_image_${DateTime.now().millisecondsSinceEpoch}.png';
      final file = File(path);
      await file.writeAsBytes(image);
      GallerySaver.saveImage(file.path, albumName: "Risha").then((bool? done) {
        emit(state.copyWith(saveLoader: false));
        mySnackBar(
            title: "حفظ التصميم",
            body: "تم حفظ تصميمك في المعرض بنجاح.",
            // colorText: Colors.white,
            icon: Icons.save,
            context: context);
      });
      // ScaffoldMessenger.of(context)
      //     .showSnackBar(SnackBar(content: Text("تم حفظ الصورة في: $path")));
      // }
    }
  }

  bool created = true;
  chooseLogo(BuildContext context, {required int index, bool create = false}) {
    // if (!create) {
    emit(state.copyWith(chooselogo: index));
    created = create;
    if (!created) {
      Navigator.pushNamed(context, RoutesName.chooseLogoPage,
          arguments: context.read<DesignerCubit>());
    } else {
      saveLogo(context, create: created);
    }

    // }
  }

  createLogo(context) async {
    final picked = await pickImage();
    if (picked != null) {
      final myPath = await AppPickedImage.saveImageToFile(XFile(picked.path));
      emit(state.copyWith(logoImage: File(myPath)));
      if (kDebugMode) {
        print("object");
      }
      chooseLogo(context, index: state.logos.length, create: true);
    }
  }

  createDesign(context) async {
    final picked = await pickImage();
    if (picked != null) {
      final myPath = await AppPickedImage.saveImageToFile(XFile(picked.path));
      emit(state.copyWith(designes: [...state.designes, File(myPath)]));
    }
  }

  LindiController lindiController =
      LindiController(icons: [], borderColor: Colors.transparent);
  saveLogo(context, {required bool create}) {
    if (state.selectedLogoSize != null && state.selectedLogoType != null) {
      if (create) {
        final newWidget = Image.file(
          state.logoImage!,
          width: 100,
          height: 100,
        );
        // Navigator.pop(context);
        try {
          lindiController.add(newWidget);
        } catch (_) {}

        emit(state.copyWith(logos: [
          ...state.logos,
          LogoItemModel(
            file: state.logoImage!,
            size: state.selectedLogoSize,
            type: state.selectedLogoType,
            widget: newWidget, // أضف هذا لو أردت تتبع العنصر UI
          ),
        ]));
      } else {}
    }
  }

  Future<File?> pickImage({bool camera = false}) async {
    return AppPickedImage.pickImage(camera: camera);
  }

  void rebuildLogos() {
    lindiController.clearAllBorders(); // تأكد أن هذه متاحة
    for (final logo in state.logos) {
      lindiController.add(
        Image.file(
          logo.file,
          width: 100,
          height: 100,
        ),
      );
    }
    emit(state);
  }

  deleteLogo(int index) {
    final updated = List<LogoItemModel>.from(state.logos)..removeAt(index);
    emit(state.copyWith(logos: updated));
    rebuildLogos(); // يعيد تحميل العناصر داخل LindiSticker
  }

  deleteDesign(int index) {
    final updated = List<File>.from(state.designes)..removeAt(index);
    emit(state.copyWith(designes: updated));
    // rebuildLogos(); // يعيد تحميل العناصر داخل LindiSticker
  }
}
