import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller/menu_controller.dart';
import 'home/home_page.dart';
import 'dart:html' as html;

void main() {
  Get.put(MenuControllerX());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'IZO Menu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
          fontFamily: 'Roboto'),
      home: Builder(builder: (context) {
        final uri = Uri.parse(html.window.location.href);
         String? deviceId ;
         String? companyName ;

        //deviceId = "{8F8A7F38-CBBE-4E2A-ACF5-1FA9F511AEE9}00331-10000-00001-AA912";
        //companyName = "ARD AL JUBAIL BAKERY LLC";

        if (deviceId != null && companyName != null) {

          Get.find<MenuControllerX>()
              .fetchAllData(deviceID: deviceId, companyName: companyName);
          Get.find<MenuControllerX>()
              .fetchCompanyInformation(deviceID: deviceId, companyName: companyName);
        } else {
         // _showError(context);
          Get.find<MenuControllerX>().defaultMenu();
        }
        return const HomePage();
      }),
    );
  }

  // Function to show dialog with device ID and company name
  void _showInfoDialog(
      BuildContext context, String deviceId, String companyName) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('QR Code Info'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Device ID: $deviceId'),
              const SizedBox(height: 10),
              Text('Company Name: $companyName'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  void _showError(
      BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('QR Code Info'),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Error get device ID and Company Name'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

}
