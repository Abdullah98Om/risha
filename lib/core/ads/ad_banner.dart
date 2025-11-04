import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'ad_manager.dart';

class AdBanner1 extends StatefulWidget {
  const AdBanner1({super.key});

  @override
  State<AdBanner1> createState() => _AdBanner1State();
}

class _AdBanner1State extends State<AdBanner1> {
  @override
  void initState() {
    super.initState();
    _loadAd();
  }

  BannerAd? bannerAd;
  void _loadAd() async {
    // Get an AnchoredAdaptiveBannerAdSize before loading the ad.
    // final size = await AdSize.getCurrentOrientationAnchoredAdaptiveBannerAdSize(
    //   MediaQuery.sizeOf(context).width.truncate(),
    // );

    // if (size == null) {
    //   // Unable to get width of anchored banner.
    //   return;
    // }

    BannerAd(
      adUnitId: AdManager.banner1,
      request: const AdRequest(),
      size: AdSize.banner,
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          // Called when an ad is successfully received.
          debugPrint("Ad was loaded.");
          setState(() {
            bannerAd = ad as BannerAd;
          });
        },
        onAdFailedToLoad: (ad, err) {
          // Called when an ad request failed.
          debugPrint("Ad failed to load with error: $err");
          ad.dispose();
        },
        onAdOpened: (Ad ad) {
          // Called when an ad opens an overlay that covers the screen.
          debugPrint("Ad was opened.");
        },
        onAdClosed: (Ad ad) {
          // Called when an ad removes an overlay that covers the screen.
          debugPrint("Ad was closed.");
        },
        onAdImpression: (Ad ad) {
          // Called when an impression occurs on the ad.
          debugPrint("Ad recorded an impression.");
        },
        onAdClicked: (Ad ad) {
          // Called when an a click event occurs on the ad.
          debugPrint("Ad was clicked.");
        },
        onAdWillDismissScreen: (Ad ad) {
          // iOS only. Called before dismissing a full screen view.
          debugPrint("Ad will be dismissed.");
        },
      ),
    ).load();
  }

  @override
  Widget build(BuildContext context) {
    return bannerAd != null
        ? Container(
            margin: EdgeInsets.only(top: 4.h, bottom: 24.h),
            padding: EdgeInsets.symmetric(vertical: 4.h),
            width: MediaQuery.sizeOf(context)
                .width, //bannerAd!.size.width.toDouble(),
            height: bannerAd!.size.height.toDouble() + 16.h,
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(10.r)),
            child: AdWidget(ad: bannerAd!),
          )
        : const SizedBox.shrink();
  }
}
