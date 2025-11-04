import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:risha/core/utility/converter.dart';
import 'package:risha/core/widgets/loader.dart';
import 'package:risha/model/order/order_model.dart';
import 'package:risha/view/widgets/appbar/my_main_appbar.dart';

class MyMap extends StatefulWidget {
  final OrderModel order;
  const MyMap({super.key, required this.order});

  @override
  State<MyMap> createState() => _MyMapState();
}

class _MyMapState extends State<MyMap> {
  @override
  void initState() {
    initalMap();
    super.initState();
  }

  @override
  void dispose() {
    if (myMapController != null) {
      myMapController!.dispose();
    }
    super.dispose();
  }

  GoogleMapController? myMapController;
  final Set<Marker> markers = {};
  initalMap() {
    initCamera = CameraPosition(
        target: LatLng(widget.order.latLocation, widget.order.longLocation),
        zoom: 19.151926040649414,
        tilt: 59.440717697143555,
        bearing: 192.8334901395799);
    markers.add(Marker(
      markerId: const MarkerId("source"),
      infoWindow: InfoWindow(
          title: widget.order.customerName,
          snippet: convertPrice(widget.order.finalPrice)),
      position: LatLng(widget.order.latLocation, widget.order.longLocation),
      // icon: current_markerbitmap!
    ));
    setState(() {});
  }

  // LatLng? myLocation;
  CameraPosition? initCamera;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: myAppBar(title: "موقع الطلب"),
        body: SizedBox(
          height: MediaQuery.sizeOf(context).height,
          width: MediaQuery.sizeOf(context).width,
          child: initCamera != null
              ? GoogleMap(
                  mapType: MapType.normal,
                  markers: markers,
                  rotateGesturesEnabled: true,
                  initialCameraPosition: initCamera!,
                  onCameraMove: (position) {},
                  onMapCreated: (GoogleMapController c) {
                    myMapController = c;
                  },
                )
              : loader(),
        ));
  }
}
