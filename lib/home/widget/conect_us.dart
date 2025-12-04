import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../controller/menu_controller.dart';
import '../../utils/constant.dart';
import 'contact_item.dart';

String emailAccount = "rosalena.uae@gmail.com";

class ConnectUs extends StatelessWidget {
  ConnectUs({super.key});

  final menuControllerX = Get.find<MenuControllerX>();

  @override
  Widget build(BuildContext context) {
    return Container(
      //color: HexColor("#CF6359"),
      color: Colors.deepPurple,
      width: MediaQuery.of(context).size.width,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 15),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                menuControllerX.companyModel.mobileNumber == null
                    ? const SizedBox()
                    : Expanded(
                        child: InkWell(
                            onTap: telephone,
                            child: ContactItem(
                              icon: FontAwesomeIcons.phone,
                              text: menuControllerX.companyModel.mobileNumber!,
                            )),
                      ),
                menuControllerX.companyModel.mobileNumber == null
                    ? const SizedBox()
                    : Expanded(
                        child: InkWell(
                          onTap: whatsCall,
                          child: ContactItem(
                              icon: FontAwesomeIcons.whatsapp,
                              text: menuControllerX.companyModel.mobileNumber!),
                        ),
                      ),
                (menuControllerX.companyModel.address == null)
                    ? const SizedBox()
                    : Expanded(
                        child: InkWell(
                          onTap: location,
                          child: ContactItem(
                              icon: FontAwesomeIcons.locationDot,
                              text: menuControllerX.companyModel.address ?? ""),
                        ),
                      ),
                // InkWell(
                //     onTap: email,
                //     child:
                //     contactItem(icon: Icons.email, text: emailAccount)),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(
                  width: 1,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    (menuControllerX.companyModel.webSite == null ||
                            menuControllerX.companyModel.webSite == "")
                        ? const SizedBox()
                        : iconSocialMedia(
                            icon: FontAwesomeIcons.chrome,
                            path: menuControllerX.companyModel.webSite!,
                            context: context),
                    (menuControllerX.companyModel.facebook == null ||
                            menuControllerX.companyModel.facebook == "")
                        ? const SizedBox()
                        : iconSocialMedia(
                            icon: FontAwesomeIcons.facebook,
                            path: menuControllerX.companyModel.facebook!,
                            context: context),
                    (menuControllerX.companyModel.instagram == null ||
                            menuControllerX.companyModel.instagram == "")
                        ? const SizedBox()
                        : iconSocialMedia(
                            icon: FontAwesomeIcons.instagram,
                            path: menuControllerX.companyModel.instagram!,
                            context: context),
                    (menuControllerX.companyModel.twitter == null ||
                            menuControllerX.companyModel.twitter == "")
                        ? const SizedBox()
                        : iconSocialMedia(
                            icon: FontAwesomeIcons.twitter,
                            path: menuControllerX.companyModel.twitter!,
                            context: context),
                    (menuControllerX.companyModel.tiktok == null ||
                            menuControllerX.companyModel.tiktok == "")
                        ? const SizedBox()
                        : iconSocialMedia(
                            icon: FontAwesomeIcons.tiktok,
                            path: menuControllerX.companyModel.tiktok!,
                            context: context),
                    (menuControllerX.companyModel.snapShat == null ||
                            menuControllerX.companyModel.snapShat == "")
                        ? const SizedBox()
                        : iconSocialMedia(
                            icon: FontAwesomeIcons.snapchat,
                            path: menuControllerX.companyModel.snapShat!,
                            context: context),
                  ],
                ),
                const SizedBox(
                  width: 1,
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}

void whatsCall() {
  if (Get.find<MenuControllerX>().companyModel.mobileNumber != null &&
      Get.find<MenuControllerX>().companyModel.mobileNumber != "") {
    launchUrl(
        Uri.parse(
            'https://wa.me/${00971}${Get.find<MenuControllerX>().companyModel.mobileNumber}?text=Hi'),
        mode: LaunchMode.externalApplication);
  }
}

void location() async {
  if (Get.find<MenuControllerX>().companyModel.location != null &&
      Get.find<MenuControllerX>().companyModel.location != "") {
    await launch(
      Get.find<MenuControllerX>().companyModel.location!,
    );
  }

  // await MapLauncher.showMarker(
  //   mapType: MapType.google,
  //   coords: Coords(24.466667, 54.36666),
  //   title: "Abo Dubai",
  //   description: "Location Abo Dubai",
  // );
}

void email() {
  if (Get.find<MenuControllerX>().companyModel.mobileNumber != null &&
      Get.find<MenuControllerX>().companyModel.mobileNumber != "") {
    launch("mailto:${Get.find<MenuControllerX>().companyModel.email}?subject");
  }
}

void telephone() async {
  if (Get.find<MenuControllerX>().companyModel.mobileNumber != null &&
      Get.find<MenuControllerX>().companyModel.mobileNumber != "") {
    await launch(
        "tel://${Get.find<MenuControllerX>().companyModel.mobileNumber}");
  }
}

Widget iconSocialMedia(
    {required IconData icon,
    required String path,
    required BuildContext context}) {
  return IconButton(
      onPressed: () async {
        await launch(
          path,
        );
      },
      icon: Icon(
        icon,
        size: (ConstantApp.isWebMobile || ConstantApp.getWidth(context) < 800)
            ? 25
            : 30,
        color: Colors.white,
      ));
}
