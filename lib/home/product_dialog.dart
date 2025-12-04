// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:izo_menu/model/product_model.dart';
import '../../../../utils/constant.dart';
import '../controller/menu_controller.dart';

class ProductDialog extends StatelessWidget {
  ProductModel? productModel;

  ProductDialog({
    super.key,
    required this.productModel,
  });

  var menuControllerX = Get.find<MenuControllerX>();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      elevation: 0.0,
      backgroundColor: Colors.transparent,
      child: dialogContent(context),
    );
  }

  dialogContent(BuildContext context) {
    return Container(
      height: ConstantApp.getWidth(context) < 600
          ? ConstantApp.getHeight(context) < 800
              ? ConstantApp.getHeight(context) * 0.8
              : ConstantApp.getHeight(context) * 0.65
          : ConstantApp.getHeight(context) * 0.8,
      width: ConstantApp.getWidth(context) < 800
          ? ConstantApp.getWidth(context) * 0.8
          : ConstantApp.getWidth(context) * 0.4,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10.0,
            offset: Offset(0.0, 10.0),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 3,
            child: productModel!.image.isNotEmpty
                ? FadeInImage(
                    fit: BoxFit.cover,
                    // width: ConstantApp.getWidth(context) < 600
                    //     ? ConstantApp.getWidth(context) * 0.5
                    //     : ConstantApp.getWidth(context) * 0.4,
                    width: double.infinity,
                    image: NetworkImage(productModel!.image),
                    placeholder: const AssetImage(
                      'assets/images/noImage8.png',
                    ),
                  )
                : Image.asset(
                    "assets/images/noImage8.png",
                    fit: BoxFit.cover,
                  ),
          ),
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    productModel!.name,
                    style: ConstantApp.getTextStyle(
                      context: context,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange,
                      size: ConstantApp.getWidth(context) < 800 ? 30 : 12,
                    ),
                  ),
                  productModel?.type == "variable"
                      ? const SizedBox()
                      : Text(
                          "${productModel!.price} AED",
                          style: ConstantApp.getTextStyle(
                            context: context,
                            fontWeight: FontWeight.bold,
                            color: Colors.blueAccent,
                            size: ConstantApp.getWidth(context) < 800 ? 30 : 12,
                          ),
                        ),
                  productModel!.description.isNotEmpty?
                  Expanded(
                    child: SingleChildScrollView(
                      child: Text(
                        productModel!.description,
                        maxLines: 5,
                        style: ConstantApp.getTextStyle(
                          context: context,
                          color: Colors.black87,
                          size: ConstantApp.getWidth(context) < 800 ? 30 : 12,
                        ),
                      ),
                    ),
                  ):const SizedBox(),
                ],
              ),
            ),
          ),
          productModel?.type == "variable"
              ? Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: SizedBox(
                    height: ConstantApp.getWidth(context) < 800 ? 100 : 150,
                    child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: menuControllerX.variableItem.length,
                        itemBuilder: (context, index) => variableItem(
                              name: menuControllerX.variableItem[index].name,
                              image: menuControllerX.variableItem[index].image,
                              price: menuControllerX.variableItem[index].price
                                  .toString(),
                              context: context,
                            )),
                  ),
                )
              : const SizedBox(),
        ],
      ),
    );
  }

  Widget variableItem(
      {required String name,
      required String image,
      required String price,
      required BuildContext context}) {
    return AspectRatio(
      aspectRatio:  6 / 3,
      child: Container(
        margin: const EdgeInsets.only(right: 15.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image: image == ""
              ? const DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage("assets/images/sub/All.jpg")
          )
              : ConstantApp.isDefaultMenu
                  ? DecorationImage(fit: BoxFit.cover, image: AssetImage(image))
                  : DecorationImage(
                      fit: BoxFit.cover, image: NetworkImage(image)),
        ),
        child: Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                  begin: Alignment.bottomRight,
                  stops: const [
                    0.1,
                    0.9
                  ],
                  colors: [
                    Colors.black.withOpacity(.8),
                    Colors.black.withOpacity(.1)
                  ])),
          child: Align(
            alignment: Alignment.bottomLeft,
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: ConstantApp.getTextStyle(
                        context: context,
                        color: Colors.white,
                        size: ConstantApp.getWidth(context) < 800 ? 22 : 10,
                        fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "$price AED",
                    style: ConstantApp.getTextStyle(
                        context: context,
                        color: Colors.white,
                        size: ConstantApp.getWidth(context) < 800 ? 25 : 11,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

}
