part of 'shaipping_cubit.dart';

class ShaippingState extends Equatable {
  final bool finalOrder;
  final List<CartItemModel> items;
  final int price;
  final double? latLocation, longLocation;
  final String name, phone, note;
  final CountryModel? country;

  final bool createLoader;

  final List<CountryModel> countries;

  const ShaippingState(
      {required this.finalOrder,
      required this.items,
      this.latLocation,
      this.longLocation,
      required this.countries,
      required this.price,
      this.name = "",
      this.note = "",
      this.phone = "",
      this.country,
      this.createLoader = false});

  @override
  List<Object?> get props => [
        finalOrder,
        items,
        countries,
        latLocation,
        longLocation,
        price,
        name,
        note,
        phone,
        country,
        createLoader
      ];

  ShaippingState copyWith(
      {bool? finalOrder,
      List<CartItemModel>? items,
      double? latLocation,
      double? longLocation,
      int? price,
      String? name,
      String? note,
      String? phone,
      CountryModel? country,
      bool? createLoader,
      List<CountryModel>? countries}) {
    return ShaippingState(
      countries: countries ?? this.countries,
      latLocation: latLocation ?? this.latLocation,
      longLocation: longLocation ?? this.longLocation,
      finalOrder: finalOrder ?? this.finalOrder,
      items: items ?? this.items,
      price: price ?? this.price,
      name: name ?? this.name,
      country: country ?? this.country,
      note: note ?? this.note,
      phone: phone ?? this.phone,
      createLoader: createLoader ?? this.createLoader,
    );
  }
}
