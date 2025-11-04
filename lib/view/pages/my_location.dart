import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:risha/core/widgets/loader.dart';
import 'package:risha/view/widgets/appbar/my_main_appbar.dart';
import '../../core/theme/app_color.dart';
import '../../core/widgets/my_button.dart';

class MyLocation extends StatefulWidget {
  const MyLocation({super.key});

  @override
  State<MyLocation> createState() => _MyLocationState();
}

class _MyLocationState extends State<MyLocation> {
  @override
  void initState() {
    getCurrentLocation();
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
    markers.add(const Marker(
      markerId: MarkerId("source"),
      infoWindow: InfoWindow(title: "اسم الزبون", snippet: "سعر الطلب"),
      position: LatLng(33.31601325843755, 44.35112871783889),
      // icon: current_markerbitmap!
    ));
    setState(() {});
  }

  // LatLng? myLocation;
  CameraPosition initCamera = const CameraPosition(
      target: LatLng(33.31601325843755, 44.35112871783889),
      zoom: 19.151926040649414,
      tilt: 59.440717697143555,
      bearing: 192.8334901395799);

  LatLng? myCurrentLocation;

  // get my location
  getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception(
        'Location permissions are permanently denied, we cannot request permissions.',
      );
    }

    if (permission == LocationPermission.whileInUse ||
        permission == LocationPermission.always) {
      final p = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      myCurrentLocation = LatLng(p.latitude, p.longitude);

      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: myAppBar(title: "موقعي"),
        body: myCurrentLocation != null
            ? Stack(
                children: [
                  GoogleMap(
                    myLocationEnabled: true,
                    myLocationButtonEnabled: true,
                    mapType: MapType.normal,
                    markers: {},
                    initialCameraPosition: initCamera,
                    onCameraMove: (position) {
                      myCurrentLocation = LatLng(
                          position.target.latitude, position.target.longitude);

                      // controller.update();
                    },
                    onMapCreated: (GoogleMapController c) {
                      myMapController = c;

                      if (myCurrentLocation != null) {
                        c.animateCamera(
                          CameraUpdate.newCameraPosition(
                            CameraPosition(
                                target: myCurrentLocation!,
                                zoom: 19.151926040649414,
                                tilt: 59.440717697143555,
                                bearing: 192.8334901395799),
                          ),
                        );
                      }
                    },
                  ),
                  const Center(
                    child: Icon(
                      Icons.person_pin_circle_outlined,
                      size: 50,
                      color: AppColor.primaryColor,
                    ),
                  ),
                  Positioned(
                      bottom: MediaQuery.sizeOf(context).height * 0.05,
                      width: MediaQuery.sizeOf(context).width,
                      child: Center(
                          child: SizedBox(
                        width: MediaQuery.sizeOf(context).width * 0.7,
                        child: MyButton(
                            title: "تأكيد الموقع",
                            onTap: () {
                              Navigator.pop(context, myCurrentLocation);
                            }),
                      )))
                ],
              )
            : Center(
                child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "جاري تحميل موقعك ..",
                    style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColor.color2,
                    ),
                  ),
                  SizedBox(height: 24.h),
                  loader(color: AppColor.color2)
                ],
              )));
  }
}
