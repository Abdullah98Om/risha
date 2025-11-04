// ignore_for_file: avoid_print

import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

class AppPickedImage {
  static String myFileName = "Alresha";
  static Future<File?> pickImage({bool camera = false}) async {
    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(
          source: camera ? ImageSource.camera : ImageSource.gallery);
      if (picked != null) {
        return File(picked.path);
      } else {
        return null;
      }
    } catch (ex) {
      return null;
    }
  }

  // static Future<String> getImgFromGallery() async {
  //   String path = "";

  //   try {
  //     XFile? pickedFile = await ImagePicker().pickImage(
  //       source: ImageSource.gallery,
  //       maxWidth: 1800,
  //       maxHeight: 1800,
  //     );
  //     path = pickedFile!.path;
  //     return path;
  //   } catch (ex) {
  //     return path;
  //   }
  // }

  // static Future<String> getImgFromCamera() async {
  //   String path = "";
  //   // var status = await Permission.storage.status;

  //   // if (!status.isGranted) {
  //   //   PermissionStatus rp = await Permission.storage.request();
  //   //   if (rp.isGranted) {
  //   XFile? pickedFile = await ImagePicker().pickImage(
  //     source: ImageSource.camera,
  //     maxWidth: 1800,
  //     maxHeight: 1800,
  //   );
  //   path = pickedFile!.path;
  //   return path;
  //   //   } else {
  //   //     mySnackBar(
  //   //         title: "الصلاحيات",
  //   //         message: "انتقل الى اعدادات التطبيق لاعطاء الصلاحيات");
  //   //     return path;
  //   //   }
  //   // } else {
  //   //   XFile? pickedFile = await ImagePicker().pickImage(
  //   //     source: ImageSource.camera,
  //   //     maxWidth: 1800,
  //   //     maxHeight: 1800,
  //   //   );
  //   //   path = pickedFile!.path;

  //   // return pickedFile;
  //   // return path;
  //   // }
  // }

  static Future<String> saveImageToFile(XFile image) async {
    // الحصول على المسار الذي يتم فيه تخزين الصور
    final directory = await getApplicationDocumentsDirectory();
    // إنشاء المسار للمجلد المخصص
    String customFolderPath = '${directory.path}/$myFileName';

    // التحقق إذا كان المجلد موجودًا، وإن لم يكن، فقم بإنشائه
    final customFolder = Directory(customFolderPath);
    if (!await customFolder.exists()) {
      await customFolder.create(recursive: true);
    }
    // إنشاء اسم فريد للصورة باستخدام الطابع الزمني
    String timestamp = DateTime.now().millisecondsSinceEpoch.toString();

    // إنشاء المسار الكامل للصورة داخل المجلد
    String imagePath = '$customFolderPath/$timestamp${image.name}';

    // حفظ الصورة على المسار المحدد
    File imageFile = File(imagePath);

    await imageFile.writeAsBytes(await image.readAsBytes());

    return imagePath; // إرجاع مسار الصورة
  }

// قراءة الملف
  static File? readImageFromFile(String imagePath) {
    File? file = File(imagePath);
    return file;
  }

  static void deleteImageFromApp(String filePath) {
    final file = File(filePath);

    // التحقق من وجود الملف قبل الحذف
    if (file.existsSync()) {
      try {
        file.deleteSync();
        print('تم حذف الصورة بنجاح.');
      } catch (e) {
        print('حدث خطأ أثناء حذف الصورة: $e');
      }
    } else {
      print('الصورة غير موجودة في المسار المحدد.');
    }
  }

  static void deleteDirectory() async {
    final directory1 = await getApplicationDocumentsDirectory();
    // إنشاء المسار للمجلد المخصص
    String customFolderPath = '${directory1.path}/$myFileName';
    final directory = Directory(customFolderPath);

    // التحقق من وجود المجلد قبل الحذف
    if (directory.existsSync()) {
      try {
        // حذف المجلد وكل محتوياته
        directory.deleteSync(recursive: true);
        print('تم حذف المجلد بنجاح.');
      } catch (e) {
        print('حدث خطأ أثناء حذف المجلد: $e');
      }
    } else {
      print('المجلد غير موجود في المسار المحدد.');
    }
  }
}
