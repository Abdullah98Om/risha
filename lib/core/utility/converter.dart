// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:intl/intl.dart';

// import 'resturantAppInfo.dart';
import 'package:intl/intl.dart';

import 'app_info.dart';

// String _two(int n) => n.toString().padLeft(2, '0');

String convertDate({required String date, bool longTime = false}) {
  final dateTime = DateTime.parse(date).toLocal(); // تحويل للتوقيت المحلي
  if (longTime) {
    String date =
        "${dateTime.year}-${dateTime.month}-${dateTime.day} , ${dateTime.hour % 12}:${dateTime.minute} ${dateTime.hour > 12 ? 'pm' : 'am'}";
    return date;
  } else {
    String date = "${dateTime.year}-${dateTime.month}-${dateTime.day}";
    return date;
  }
}

String convertPrice(int price) {
  switch (price) {
    case < 1000:
      return "$price $currency";

    default:
      String formattedNumber = NumberFormat('#,###').format(price);

      return "$formattedNumber $currency";
  }
}
