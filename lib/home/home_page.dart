import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:izo_menu/home/product_dialog.dart';
import 'package:izo_menu/home/widget/conect_us.dart';
import 'package:izo_menu/model/product_model.dart';
import 'package:izo_menu/utils/constant.dart';
import '../controller/menu_controller.dart';
import 'dart:io' show Platform;

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  var controller = Get.find<MenuControllerX>();

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: const Color.fromRGBO(244, 243, 243, 1),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: GetBuilder<MenuControllerX>(builder: (controller) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                          BorderRadius.vertical(bottom: Radius.circular(30))),
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Align(
                        alignment: Alignment.center,
                        child: (controller.companyModel.image != null &&
                                controller.companyModel.image != "")
                            ? CircleAvatar(
                                backgroundImage: NetworkImage(
                                    controller.companyModel.image!),
                                radius: height / 9,
                              )
                            : CircleAvatar(
                                backgroundImage: const AssetImage(
                                    'assets/images/IZOLogo.jpg'),
                                radius: height / 9,
                              ),
                      ),
                      Align(
                         alignment: Alignment.center,
                         child: Text(
                           controller.companyModel.companyName??"",
                          style: const TextStyle(
                              color: Colors.orange,
                              fontSize: 30,
                              fontWeight: FontWeight.bold),
                                               ),
                       ),
                      const SizedBox(height: 20,),
                      const Text(
                        'Enjoy the ',
                        style: TextStyle(color: Colors.black87, fontSize: 20),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      const Text(
                        'delicious taste',
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 35,
                            fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Container(
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                            color: const Color.fromRGBO(244, 243, 243, 1),
                            borderRadius: BorderRadius.circular(15)),
                        child: TextField(
                          decoration: const InputDecoration(
                              border: InputBorder.none,
                              prefixIcon: Icon(
                                Icons.search,
                                color: Colors.black87,
                              ),
                              hintText: "Search you're looking for",
                              hintStyle:
                                  TextStyle(color: Colors.grey, fontSize: 15)),
                          onChanged: (value) {
                            controller.productListFilter.clear();
                            if (value.isEmpty) {
                              controller.productListFilter.value =
                                  controller.productList.toList();
                              setState(() {});
                            } else {
                              controller.productListFilter.value = controller
                                  .productList
                                  .where((element) => element.name
                                      .toLowerCase()
                                      .contains(value.toLowerCase()))
                                  .toList();
                              setState(() {});
                            }
                          },
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const Text(
                        'Category',
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      // SizedBox(
                      //   height: ConstantApp.getWidth(context) < 800 ? 150 : 200,
                      //   child: ListView.builder(
                      //       scrollDirection: Axis.horizontal,
                      //       itemCount: controller.subList.length,
                      //       itemBuilder: (context, index) => GestureDetector(
                      //             onTap: () {
                      //               controller.productListFilter.clear();
                      //               if (controller.subList[index].id == 1) {
                      //                 setState(() {
                      //                   controller.productListFilter.value =
                      //                       controller.productList.toList();
                      //                 });
                      //               } else {
                      //                 controller.productListFilter.value =
                      //                     controller.productList
                      //                         .where((element) =>
                      //                             element.idSub ==
                      //                             controller.subList[index].id)
                      //                         .toList();
                      //                 setState(() {});
                      //               }
                      //             },
                      //             child: subCategory(
                      //                 name: controller.subList[index].name,
                      //                 image: controller.subList[index].image),
                      //           )),
                      // ),
                      SizedBox(
                       // height: ConstantApp.getWidth(context) < 800 ? 150 : 200,
                        child:  GridView.builder(
                          scrollDirection: Axis.vertical, // الاتجاه العامودي
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: ConstantApp.getWidth(context) < 600
                                ? 3
                                : 6, // عدد الأعمدة في الشبكة
                            crossAxisSpacing: 8.0, // المسافة الأفقية بين العناصر
                            mainAxisSpacing: 8.0, // المسافة العمودية بين العناصر
                            childAspectRatio:
                            1, // نسبة العرض إلى الارتفاع لكل عنصر
                          ),
                          itemCount: controller.subList.length,
                          itemBuilder: (context, index) {
                            return InkWell(
                              onTap: () {
                                controller.productListFilter.clear();
                                if (controller.subList[index].id == 0) {
                                  setState(() {
                                    controller.productListFilter.value =
                                        controller.productList.toList();
                                  });
                                } else {
                                  controller.productListFilter.value =
                                      controller.productList
                                          .where((element) =>
                                      element.idSub ==
                                          controller.subList[index].id)
                                          .toList();
                                  setState(() {});
                                }
                              },
                              child: subCategory(
                                  name: controller.subList[index].name,
                                  image: controller.subList[index].image),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const Text(
                        'Menu',
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      GridView.builder(
                        scrollDirection: Axis.vertical, // الاتجاه العامودي
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: ConstantApp.getWidth(context) < 600
                              ? 3
                              : 6, // عدد الأعمدة في الشبكة
                          crossAxisSpacing: 8.0, // المسافة الأفقية بين العناصر
                          mainAxisSpacing: 8.0, // المسافة العمودية بين العناصر
                          childAspectRatio:
                              1, // نسبة العرض إلى الارتفاع لكل عنصر
                        ),
                        itemCount: controller.productListFilter.length,
                        itemBuilder: (context, index) {
                          return productItem(
                            productModel: controller.productListFilter[index],
                          );
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                ConnectUs(),
                const SizedBox(
                  height: 20,
                ),
              ],
            );
          }),
        ),
      ),
    );
  }

  Widget subCategory({required String name, required String image}) {
    return AspectRatio(
      aspectRatio: 2.62 / 3,
      child: Container(
        margin: const EdgeInsets.only(right: 15.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image: image == ""
              ? const DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage("assets/images/sub/All.jpg"))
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
              child: Text(
                name,
                style: ConstantApp.getTextStyle(
                    context: context,
                    color: Colors.white,
                    size: ConstantApp.getWidth(context) < 800 ? 30 : 10,
                    fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget productItem({required ProductModel productModel}) {
    return InkWell(
      onTap: () {
        showDialog(
            context: context,
            builder: (BuildContext context) {
              Get.find<MenuControllerX>().getVariableItem(productModel.id);
              return ProductDialog(
                productModel: productModel,
              );
            });
      },
      child: AspectRatio(
        aspectRatio: 2.62 / 3,
        child: Container(
          margin: const EdgeInsets.only(right: 15.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            image: productModel.image == ""
                ? const DecorationImage(
                    fit: BoxFit.cover,
                    image: AssetImage("assets/images/noImage3.jpg"))
                : ConstantApp.isDefaultMenu
                    ? DecorationImage(
                        fit: BoxFit.cover,
                        image: AssetImage(productModel.image))
                    : DecorationImage(
                        fit: BoxFit.cover,
                        image: NetworkImage(productModel.image)),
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
                      Colors.black.withOpacity(.7),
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
                      productModel.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: ConstantApp.getTextStyle(
                          context: context,
                          color: Colors.white,
                          size: ConstantApp.getWidth(context) < 800 ? 25 : 10,
                          fontWeight: FontWeight.bold),
                    ),
                    productModel.type == "variable"
                        ? const SizedBox()
                        : Text(
                            "${productModel.price} AED",
                            style: ConstantApp.getTextStyle(
                              context: context,
                              color: Colors.white,
                              size:
                                  ConstantApp.getWidth(context) < 800 ? 27 : 12,
                            ),
                          ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}


