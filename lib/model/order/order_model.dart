import 'package:risha/model/order/country_model.dart';
import 'package:risha/model/order/item_order_model.dart';

class OrderModel {
  final int id;
  final CountryModel country;

  final List<ItemOrderModel> orderItems;

  int user;
  double latLocation;
  double longLocation;
  String phone;
  int price;
  int finalPrice;
  String paymentStatus;
  String paymentMode;
  String status;
  String customerName;
  String createAt;
  String updatedAt;
  String note;

  OrderModel(
      {required this.id,
      required this.country,
      required this.orderItems,
      required this.user,
      required this.latLocation,
      required this.longLocation,
      required this.phone,
      required this.price,
      required this.finalPrice,
      required this.paymentStatus,
      required this.paymentMode,
      required this.status,
      required this.customerName,
      required this.createAt,
      required this.updatedAt,
      required this.note});

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
        id: json['id'],
        orderItems: (json['orderItems'] as List)
            .map((e) => ItemOrderModel.fromJson(e))
            .toList(),
        country: CountryModel.fromJson(json['country']),
        user: json['user'],
        latLocation: json['latLocation'] != null
            ? double.parse(json['latLocation'])
            : 0.0,
        longLocation: json['longLocation'] != null
            ? double.parse(json['longLocation'])
            : 0.0,
        phone: json['phone'],
        price: int.tryParse(json['price']) ?? 0,
        finalPrice: int.tryParse(json['finalPrice']) ?? 0,
        paymentStatus: json['payment_status'].toString().toLowerCase(),
        paymentMode: json['payment_mode'].toString().toLowerCase(),
        status: json['status'].toString().toLowerCase(),
        customerName: json['customerName'],
        createAt: json['createAt'],
        updatedAt: json['updatedAt'],
        note: json['note']);
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'orderItems': orderItems.map((e) => e.toJson()).toList(),
        'country': country.toJson(),
        'user': user,
        'latLocation': latLocation,
        'longLocation': longLocation,
        'phone': phone,
        'price': price,
        'finalPrice': finalPrice,
        'payment_status': paymentStatus,
        'payment_mode': paymentMode,
        'status': status,
        'customerName': customerName,
        'createAt': createAt,
        'updatedAt': updatedAt,
        'note': note
      };

  // int getPrice() {
  //   if (discount > 0) {
  //     return (price - discount);
  //   } else {
  //     return price;
  //   }
  // }
}
