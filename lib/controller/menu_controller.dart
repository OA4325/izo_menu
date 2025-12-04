import 'dart:io';

import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../model/company_information_model.dart';
import '../model/product_model.dart';
import '../model/sub_model.dart';
import '../model/variable_product_model.dart';
import '../utils/constant.dart';
import '../utils/dio_server.dart';
import 'package:dio/dio.dart' as d;

class MenuControllerX extends GetxController {

  final DioClient _dio = DioClient();

  // List<SubModel> subList = [
  //   SubModel(1, "All", "الكل", "assets/images/sub/All.jpg", true),
  //   SubModel(2, "Burgers", "برغر", "assets/images/sub/Burgers.jpg", true),
  //   SubModel(3, "Pizza", "بيتزا", "assets/images/sub/Pizza.jpg", true),
  //   SubModel(4, "Drinks", "مشروبات", "assets/images/sub/Drinks.jpg", true),
  //   SubModel(5, "Arabic Food", "طعام عربي", "assets/images/sub/Arabic Food.jpg",
  //       true),
  //   SubModel(
  //       6, "Appetizers", "المقبلات", "assets/images/sub/Appetizers.jpg", true),
  //   SubModel(7, "Salads", "سلطة", "assets/images/sub/Salads.jpg", true),
  //   SubModel(8, "Desserts", "حلويات", "assets/images/sub/Desserts.jpg", true),
  // ];

  // List<ProductModel> productList = [
  //   ProductModel(
  //       id: 1,
  //       code: "1",
  //       idSub: 2,
  //       name: "Cheese Burger",
  //       arabicName: "برجر بالجبنه",
  //       description:
  //           "A simple cheeseburger consists of a juicy beef patty, seasoned and grilled to perfection, topped with a slice of melted cheese. It's layered inside a soft, toasted bun with fresh lettuce, ripe tomato slices, and crunchy pickles. Condiments like ketchup, mustard, and mayonnaise are added for extra flavor.",
  //       price: 15,
  //       image: "assets/images/product/Cheeseburger.jpg",
  //       type: "Single",
  //       enable: true),
  //   ProductModel(
  //       id: 2,
  //       code: "2",
  //       idSub: 2,
  //       name: "Chicken Burger",
  //       arabicName: "برجر دجاج",
  //       description:
  //           "A simple cheeseburger consists of a juicy beef patty, seasoned and grilled to perfection, topped with a slice of melted cheese. It's layered inside a soft, toasted bun with fresh lettuce, ripe tomato slices, and crunchy pickles. Condiments like ketchup, mustard, and mayonnaise are added for extra flavor.",
  //       price: 18,
  //       image: "assets/images/product/Chicken Burger.jpg",
  //       type: "Single",
  //       enable: true),
  //   ProductModel(
  //       id: 3,
  //       code: "3",
  //       idSub: 3,
  //       name: "Veggie Pizza",
  //       arabicName: "بيتزا خضار",
  //       description:
  //           "A veggie pizza is loaded with a colorful assortment of fresh vegetables like bell peppers, mushrooms, onions, tomatoes, and black olives, all spread over a crispy, golden crust. It's topped with a tangy tomato sauce and melted mozzarella cheese, bringing together the vibrant flavors of each vegetable for a light, satisfying slice. Optional herbs and spices add an extra layer of aroma and taste.",
  //       price: 25,
  //       image: "assets/images/product/Veggie Pizza.jpg",
  //       type: "Single",
  //       enable: true),
  //   ProductModel(
  //       id: 4,
  //       code: "4",
  //       idSub: 3,
  //       name: "Meat pizza",
  //       arabicName: "بيتزا لحم",
  //       description:
  //           "A meat pizza is topped with a variety of savory meats like pepperoni, sausage, ham, and bacon on a crispy, golden crust. It's layered with tangy tomato sauce and a generous amount of melted mozzarella cheese. The meats add a smoky, hearty flavor, while the cheese and herbs complete each delicious slice.",
  //       price: 30,
  //       image: "assets/images/product/Meat pizza.jpg",
  //       type: "Single",
  //       enable: true),
  //   ProductModel(
  //       id: 5,
  //       code: "5",
  //       idSub: 4,
  //       name: "pepsi",
  //       arabicName: "ببسي",
  //       description: "Cold pepsi 150g",
  //       price: 6,
  //       image: "assets/images/product/pepsi.jpg",
  //       type: "Single",
  //       enable: true),
  //   ProductModel(
  //       id: 6,
  //       code: "6",
  //       idSub: 4,
  //       name: "7up",
  //       arabicName: "سفن اب",
  //       description: "Cold 7up 150g",
  //       price: 6,
  //       image: "assets/images/product/7up.jpg",
  //       type: "Single",
  //       enable: true),
  //   ProductModel(
  //       id: 7,
  //       code: "7",
  //       idSub: 5,
  //       name: "Shawarma",
  //       arabicName: "شاورما",
  //       description:
  //           "Shawarma is a Middle Eastern wrap filled with tender, marinated slices of meat—typically chicken, beef, or lamb—slow-cooked on a vertical rotisserie. The meat is shaved off and wrapped in warm pita or flatbread, often accompanied by fresh vegetables like tomatoes, cucumbers, and onions. It's usually garnished with garlic sauce, tahini, or yogurt sauce for a burst of creamy flavor in each bite. Spices like cumin, paprika, and turmeric add a rich, smoky taste that makes shawarma incredibly flavorful.",
  //       price: 6,
  //       image: "assets/images/product/Shawarma.jpg",
  //       type: "Single",
  //       enable: true),
  //   ProductModel(
  //       id: 8,
  //       code: "8",
  //       idSub: 5,
  //       name: "Mansaf",
  //       arabicName: "منسف",
  //       description:
  //           "Mansaf is a traditional Jordanian dish made with tender lamb cooked in a rich, creamy sauce of fermented dried yogurt called *jameed*. The lamb is served over a bed of fragrant rice, and the dish is typically garnished with toasted almonds and pine nuts for a bit of crunch. It's often accompanied by warm, thin flatbread to soak up the savory sauce. Mansaf is known for its unique flavor and is a popular choice for special occasions and gatherings, symbolizing hospitality and community.",
  //       price: 40,
  //       image: "assets/images/product/Mansaf.jpg",
  //       type: "Single",
  //       enable: true),
  //   ProductModel(
  //       id: 9,
  //       code: "9",
  //       idSub: 6,
  //       name: "Mozzarella Sticks",
  //       arabicName: "أصابع الموزاريلا",
  //       description:
  //           "Mozzarella sticks are crispy, golden-fried snacks made from gooey mozzarella cheese encased in a crunchy breadcrumb coating. They're usually served hot, with the cheese stretching with each bite, creating a satisfying, melted texture. Commonly accompanied by marinara sauce for dipping, mozzarella sticks are a favorite appetizer or snack, offering a delicious contrast of creamy cheese and a crisp, savory crust.",
  //       price: 18,
  //       image: "assets/images/product/Mozzarella Sticks.jpg",
  //       type: "Single",
  //       enable: true),
  //   ProductModel(
  //       id: 10,
  //       code: "10",
  //       idSub: 6,
  //       name: "Chicken Wings",
  //       arabicName: "جوانح الدجاج",
  //       description:
  //           "Chicken wings are a popular snack or appetizer, consisting of juicy, tender chicken wing sections that are typically deep-fried or baked until crispy. They’re often coated in a tangy, spicy buffalo sauce, though flavors range widely from sweet BBQ to garlic parmesan. Served with sides of ranch or blue cheese dressing for dipping, along with celery and carrot sticks, chicken wings are a delicious and versatile treat loved for their flavorful, finger-licking goodness.",
  //       price: 22,
  //       image: "assets/images/product/Chicken Wings.jpg",
  //       type: "Single",
  //       enable: true),
  //   ProductModel(
  //       id: 11,
  //       code: "11",
  //       idSub: 7,
  //       name: "Fattoush",
  //       arabicName: "فتوش",
  //       description:
  //           "Fattoush is a vibrant Middle Eastern salad made with a mix of fresh, crunchy vegetables like lettuce, cucumbers, tomatoes, radishes, and green onions. It's topped with pieces of toasted or fried pita bread for extra crunch. The salad is dressed with a tangy mix of olive oil, lemon juice, and sumac—a spice that adds a slightly sour, citrusy flavor. Fresh herbs like mint and parsley add aroma and color, making fattoush a refreshing and zesty dish, perfect as a side or light meal.",
  //       price: 15,
  //       image: "assets/images/product/Fattoush.jpg",
  //       type: "Single",
  //       enable: true),
  //   ProductModel(
  //       id: 12,
  //       code: "12",
  //       idSub: 7,
  //       name: "Greek Salad",
  //       arabicName: "سلطه خضراء",
  //       description:
  //           "Greek salad is a fresh and flavorful Mediterranean dish made with juicy tomatoes, crisp cucumbers, green bell peppers, red onions, and kalamata olives. It’s topped with chunks of creamy feta cheese and often garnished with a sprinkle of oregano. The salad is dressed simply with extra-virgin olive oil and sometimes a splash of red wine vinegar, highlighting the natural flavors of the ingredients. Greek salad is refreshing, colorful, and perfect as a side or light, healthy meal.",
  //       price: 15,
  //       image: "assets/images/product/Greek Salad.jpg",
  //       type: "Single",
  //       enable: true),
  //   ProductModel(
  //       id: 13,
  //       code: "13",
  //       idSub: 8,
  //       name: "Cheese Cake",
  //       arabicName: "كعكة الجبنه",
  //       description:
  //           "Cheesecake is a rich and creamy dessert made from a blend of cream cheese, sugar, and eggs, typically set on a buttery graham cracker crust. The filling is smooth and can be flavored with vanilla, lemon, or chocolate, among other options. It’s often baked, though no-bake versions are also popular. Cheesecake can be topped with fruit, chocolate sauce, or caramel, adding sweetness and visual appeal. This indulgent treat is known for its luscious texture and delightful balance of flavors, making it a favorite among dessert lovers.",
  //       price: 17,
  //       image: "assets/images/product/Cheese Cake.jpg",
  //       type: "Single",
  //       enable: true),
  //   ProductModel(
  //       id: 14,
  //       code: "14",
  //       idSub: 8,
  //       name: "Brownies",
  //       arabicName: "براونيز",
  //       description:
  //           "Brownies are rich, chocolatey baked treats that are dense and fudgy, often cut into squares or rectangles. Made with ingredients like butter, sugar, eggs, flour, and cocoa powder, they can have a chewy or cakey texture depending on the recipe. Brownies can be enhanced with nuts, chocolate chips, or swirls of caramel for added flavor and texture. Served warm or at room temperature, brownies are a popular dessert choice, enjoyed for their indulgent taste and satisfying chocolate richness.",
  //       price: 20,
  //       image: "assets/images/product/Brownies.jpg",
  //       type: "Single",
  //       enable: true),
  // ];

  RxList<SubModel> subList = RxList([]);

  RxList<ProductModel> productList = RxList([]);

  RxList<ProductModel> productListFilter = RxList([]);

  RxList<VariableProductModel> variableProductListFilter = RxList([]);

  RxList<VariableProductModel> variableItem = RxList([]);

  CompanyInformationModel companyModel  = CompanyInformationModel(
      companyName: "IZO FUTURE VISION TR LLC",
      name: "IZO",
      email: "info@izo.ae",
      address: " United Arab Emirates,Sharjah,Industrial 4 ,IZO Future Vision Computers Company",
      anotherAddress: null,
      mobileNumber: "0501770199",
      anotherMobileNumber: null,
      location: 'https://www.google.com/maps/place/IZO+-+FUTURE+VISION+TR+LLC+-+%D8%B1%D8%A4%D9%8A%D8%A9+%D8%A7%D9%84%D9%85%D8%B3%D8%AA%D9%82%D8%A8%D9%84+%D8%B0+%D9%85+%D9%85%E2%80%AD/@25.3383279,55.4062044,19z/data=!3m1!4b1!4m6!3m5!1s0x3e5f590341cf20c7:0x17605e395f34a663!8m2!3d25.3383267!4d55.4055607!16s%2Fg%2F11y2p8wfd0?entry=ttu&g_ep=EgoyMDI0MTIwOC4wIKXMDSoASAFQAw%3D%3D',
     // location: 'https://maps.app.goo.gl/MxBoMLtjybTq4LkL9',
      webSite: "https://izo.ae",
      facebook: "https://www.facebook.com/izo.mena?mibextid=LQQJ4d",
      instagram: "https://www.instagram.com/izo.mena?igsh=NHNrd2VxN3c4ZWRz",
      twitter: null,
      snapShat: null,
      tiktok: "https://www.tiktok.com/@izo.mena?_t=8s6NN574QuW&_r=1",
      image: null);

  // Method to fetch data and parse it into lists of models
  void fetchAllData({required String deviceID , required String companyName}) async {
    try {
      ConstantApp.isDefaultMenu = false;
      d.Response response = await _dio.getDio(
        path: "/izo-pos-menu/product/list?deviceId=$deviceID&companyName=$companyName",
        // deviceID: '{8C62F918-C0EA-4898-892A-CF5E604F20FF}',
        // companyName: 'asad',
        deviceID: deviceID,
        companyName: companyName,
      ); // Replace with your actual endpoint

      if (response.statusCode == 200) {
        Map<String, dynamic> data = response.data["info"];
        // Parse products
        List<ProductModel> products = (data['products'] as List)
            .map((json) => ProductModel.fromJson(json))
            .toList();

        // for (var element in products) {
        //   //  print("id is : ${element.id} ,name is : ${element.name} , price : ${element.price}, idProduct : ${element.idProduct}");
        //   print("id is : ${element.id} ,name is : ${element.name} , image : ${element.image}, ");
        // }

        // Parse subModels
        List<SubModel> subModels = (data['subModels'] as List)
            .map((json) => SubModel.fromJson(json)).where((element) => element.enable)
            .toList();


        // Parse variableProducts
        List<VariableProductModel> variableProducts =
            (data['variableProducts'] as List)
                .map((json) => VariableProductModel.fromJson(json))
                .toList();

        for (var element in variableProducts) {
          print("id is : ${element.id} ,name is : ${element.name} , price : ${element.price}, idProduct : ${element.idProduct}");
          print("id is : ${element.id} ,name is : ${element.name} , image : ${element.image}, ");
        }


        productList.value = products.toList();
        productListFilter.value = products.toList();
        subList.add(SubModel(
              0,
              "All",
              "الكل",
              "",
              true),);
        variableProductListFilter.value = variableProducts.toList();
      }
      else {
        print("Status code ${response.statusCode}");
      }

      // for (var element in productList) {
      //   print("productList ${element.image}");
      // }

      update();
      // Return all lists in a map
      // return {
      //   'products': products,
      //   'subModels': subModels,
      //   'variableProducts': variableProducts,
      // };
    } catch (e) {
      print("Error here");
      print("Error fetching data: $e");
      // return {
      //   'products': [],
      //   'subModels': [],
      //   'variableProducts': [],
      // };
    }
  }

  void fetchCompanyInformation({required String deviceID , required String companyName}) async{
    try {
      d.Response response = await _dio.getDio(
        path: "/izo-pos-menu/info/list?deviceId=$deviceID&companyName=$companyName",
         deviceID: deviceID,
         companyName: companyName,
      ); // Replace with your actual endpoint

    //  print("response $response");

      if (response.statusCode == 200) {
        Map<String, dynamic> data = response.data["info"];
         print("companyModel $companyModel");
      }
      else {
        print("Status code ${response.statusCode}");
      }

      update();
    } catch (e) {
      print("Error get companyModel");
      print("Error fetching data: $e");
    }
  }

  void fetchData() async {
    final dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 10), // Set connection timeout to 10 seconds
        receiveTimeout: const Duration(seconds: 15), // Set receive timeout to 15 seconds
      ),
    );
    try {
      final response = await dio.get(
          options: Options(headers: {
            HttpHeaders.contentTypeHeader: "application/json",
            'device_id': '{8C62F918-C0EA-4898-892A-CF5E604F20FF}',
            'company_name': 'asad',
          }),
          'https://admin.izocloud.com/api/izo-pos-menu/product/list');
      print("response $response");
    } catch (e) {
      print("error is $e");
    }
  }

  void defaultMenu() {
    ConstantApp.isDefaultMenu = true;
    productList.clear();
    productListFilter.clear();
    subList.clear();
    variableProductListFilter.clear();
    variableItem.clear();

    subList.value = [
      SubModel(1, "All", "الكل", "assets/images/sub/All.jpg", true),
      SubModel(2, "Burgers", "برغر", "assets/images/sub/Burgers.jpg", true),
      SubModel(3, "Pizza", "بيتزا", "assets/images/sub/Pizza.jpg", true),
      SubModel(4, "Drinks", "مشروبات", "assets/images/sub/Drinks.jpg", true),
      SubModel(5, "Arabic Food", "طعام عربي", "assets/images/sub/Arabic Food.jpg",
          true),
      SubModel(
          6, "Appetizers", "المقبلات", "assets/images/sub/Appetizers.jpg", true),
      SubModel(7, "Salads", "سلطة", "assets/images/sub/Salads.jpg", true),
      SubModel(8, "Desserts", "حلويات", "assets/images/sub/Desserts.jpg", true),
    ];

    productList.value = [
      ProductModel(
          id: 1,
          code: "1",
          idSub: 2,
          name: "Cheese Burger",
          arabicName: "برجر بالجبنه",
          description:
              "A simple cheeseburger consists of a juicy beef patty, seasoned and grilled to perfection, topped with a slice of melted cheese. It's layered inside a soft, toasted bun with fresh lettuce, ripe tomato slices, and crunchy pickles. Condiments like ketchup, mustard, and mayonnaise are added for extra flavor.",
          price: 15,
          image: "assets/images/product/Cheeseburger.jpg",
          type: "Single",
          enable: true),
      ProductModel(
          id: 2,
          code: "2",
          idSub: 2,
          name: "Chicken Burger",
          arabicName: "برجر دجاج",
          description:
              "A simple cheeseburger consists of a juicy beef patty, seasoned and grilled to perfection, topped with a slice of melted cheese. It's layered inside a soft, toasted bun with fresh lettuce, ripe tomato slices, and crunchy pickles. Condiments like ketchup, mustard, and mayonnaise are added for extra flavor.",
          price: 18,
          image: "assets/images/product/Chicken Burger.jpg",
          type: "Single",
          enable: true),
      ProductModel(
          id: 3,
          code: "3",
          idSub: 3,
          name: "Veggie Pizza",
          arabicName: "بيتزا خضار",
          description:
              "A veggie pizza is loaded with a colorful assortment of fresh vegetables like bell peppers, mushrooms, onions, tomatoes, and black olives, all spread over a crispy, golden crust. It's topped with a tangy tomato sauce and melted mozzarella cheese, bringing together the vibrant flavors of each vegetable for a light, satisfying slice. Optional herbs and spices add an extra layer of aroma and taste.",
          price: 25,
          image: "assets/images/product/Veggie Pizza.jpg",
          type: "Single",
          enable: true),
      ProductModel(
          id: 4,
          code: "4",
          idSub: 3,
          name: "Meat pizza",
          arabicName: "بيتزا لحم",
          description:
              "A meat pizza is topped with a variety of savory meats like pepperoni, sausage, ham, and bacon on a crispy, golden crust. It's layered with tangy tomato sauce and a generous amount of melted mozzarella cheese. The meats add a smoky, hearty flavor, while the cheese and herbs complete each delicious slice.",
          price: 30,
          image: "assets/images/product/Meat pizza.jpg",
          type: "variable",
          enable: true),
      ProductModel(
          id: 5,
          code: "5",
          idSub: 4,
          name: "pepsi",
          arabicName: "ببسي",
          description: "Pepsi is a carbonated soft drink with a cola flavor, manufactured by PepsiCo. As of 2023, Pepsi is the second most valuable soft drink brand worldwide behind Coca-Cola; the two share a long-standing rivalry in what has been called the cola wars , Pepsi is",
          price: 6,
          image: "assets/images/product/pepsi.jpg",
          type: "variable",
          enable: true),
      ProductModel(
          id: 6,
          code: "6",
          idSub: 4,
          name: "7up",
          arabicName: "سفن اب",
          description: "Cold 7up 150g",
          price: 6,
          image: "assets/images/product/7up.jpg",
          type: "Single",
          enable: true),
      ProductModel(
          id: 7,
          code: "7",
          idSub: 5,
          name: "Shawarma",
          arabicName: "شاورما",
          description:
              "Shawarma is a Middle Eastern wrap filled with tender, marinated slices of meat—typically chicken, beef, or lamb—slow-cooked on a vertical rotisserie. The meat is shaved off and wrapped in warm pita or flatbread, often accompanied by fresh vegetables like tomatoes, cucumbers, and onions. It's usually garnished with garlic sauce, tahini, or yogurt sauce for a burst of creamy flavor in each bite. Spices like cumin, paprika, and turmeric add a rich, smoky taste that makes shawarma incredibly flavorful.",
          price: 6,
          image: "assets/images/product/Shawarma.jpg",
          type: "Single",
          enable: true),
      ProductModel(
          id: 8,
          code: "8",
          idSub: 5,
          name: "Mansaf",
          arabicName: "منسف",
          description:
              "Mansaf is a traditional Jordanian dish made with tender lamb cooked in a rich, creamy sauce of fermented dried yogurt called *jameed*. The lamb is served over a bed of fragrant rice, and the dish is typically garnished with toasted almonds and pine nuts for a bit of crunch. It's often accompanied by warm, thin flatbread to soak up the savory sauce. Mansaf is known for its unique flavor and is a popular choice for special occasions and gatherings, symbolizing hospitality and community.",
          price: 40,
          image: "assets/images/product/Mansaf.jpg",
          type: "Single",
          enable: true),
      ProductModel(
          id: 9,
          code: "9",
          idSub: 6,
          name: "Mozzarella Sticks",
          arabicName: "أصابع الموزاريلا",
          description:
              "Mozzarella sticks are crispy, golden-fried snacks made from gooey mozzarella cheese encased in a crunchy breadcrumb coating. They're usually served hot, with the cheese stretching with each bite, creating a satisfying, melted texture. Commonly accompanied by marinara sauce for dipping, mozzarella sticks are a favorite appetizer or snack, offering a delicious contrast of creamy cheese and a crisp, savory crust.",
          price: 18,
          image: "assets/images/product/Mozzarella Sticks.jpg",
          type: "Single",
          enable: true),
      ProductModel(
          id: 10,
          code: "10",
          idSub: 6,
          name: "Chicken Wings",
          arabicName: "جوانح الدجاج",
          description:
              "Chicken wings are a popular snack or appetizer, consisting of juicy, tender chicken wing sections that are typically deep-fried or baked until crispy. They’re often coated in a tangy, spicy buffalo sauce, though flavors range widely from sweet BBQ to garlic parmesan. Served with sides of ranch or blue cheese dressing for dipping, along with celery and carrot sticks, chicken wings are a delicious and versatile treat loved for their flavorful, finger-licking goodness.",
          price: 22,
          image: "assets/images/product/Chicken Wings.jpg",
          type: "Single",
          enable: true),
      ProductModel(
          id: 11,
          code: "11",
          idSub: 7,
          name: "Fattoush",
          arabicName: "فتوش",
          description:
              "Fattoush is a vibrant Middle Eastern salad made with a mix of fresh, crunchy vegetables like lettuce, cucumbers, tomatoes, radishes, and green onions. It's topped with pieces of toasted or fried pita bread for extra crunch. The salad is dressed with a tangy mix of olive oil, lemon juice, and sumac—a spice that adds a slightly sour, citrusy flavor. Fresh herbs like mint and parsley add aroma and color, making fattoush a refreshing and zesty dish, perfect as a side or light meal.",
          price: 15,
          image: "assets/images/product/Fattoush.jpg",
          type: "Single",
          enable: true),
      ProductModel(
          id: 12,
          code: "12",
          idSub: 7,
          name: "Greek Salad",
          arabicName: "سلطه خضراء",
          description:
              "Greek salad is a fresh and flavorful Mediterranean dish made with juicy tomatoes, crisp cucumbers, green bell peppers, red onions, and kalamata olives. It’s topped with chunks of creamy feta cheese and often garnished with a sprinkle of oregano. The salad is dressed simply with extra-virgin olive oil and sometimes a splash of red wine vinegar, highlighting the natural flavors of the ingredients. Greek salad is refreshing, colorful, and perfect as a side or light, healthy meal.",
          price: 15,
          image: "assets/images/product/Greek Salad.jpg",
          type: "Single",
          enable: true),
      ProductModel(
          id: 13,
          code: "13",
          idSub: 8,
          name: "Cheese Cake",
          arabicName: "كعكة الجبنه",
          description:
              "Cheesecake is a rich and creamy dessert made from a blend of cream cheese, sugar, and eggs, typically set on a buttery graham cracker crust. The filling is smooth and can be flavored with vanilla, lemon, or chocolate, among other options. It’s often baked, though no-bake versions are also popular. Cheesecake can be topped with fruit, chocolate sauce, or caramel, adding sweetness and visual appeal. This indulgent treat is known for its luscious texture and delightful balance of flavors, making it a favorite among dessert lovers.",
          price: 17,
          image: "assets/images/product/Cheese Cake.jpg",
          type: "Single",
          enable: true),
      ProductModel(
          id: 14,
          code: "14",
          idSub: 8,
          name: "Brownies",
          arabicName: "براونيز",
          description:
              "Brownies are rich, chocolatey baked treats that are dense and fudgy, often cut into squares or rectangles. Made with ingredients like butter, sugar, eggs, flour, and cocoa powder, they can have a chewy or cakey texture depending on the recipe. Brownies can be enhanced with nuts, chocolate chips, or swirls of caramel for added flavor and texture. Served warm or at room temperature, brownies are a popular dessert choice, enjoyed for their indulgent taste and satisfying chocolate richness.",
          price: 20,
          image: "assets/images/product/Brownies.jpg",
          type: "Single",
          enable: true),
    ];

    productListFilter.value = [
      ProductModel(
          id: 1,
          code: "1",
          idSub: 2,
          name: "Cheese Burger",
          arabicName: "برجر بالجبنه",
          description:
              "A simple cheeseburger consists of a juicy beef patty, seasoned and grilled to perfection, topped with a slice of melted cheese. It's layered inside a soft, toasted bun with fresh lettuce, ripe tomato slices, and crunchy pickles. Condiments like ketchup, mustard, and mayonnaise are added for extra flavor.",
          price: 15,
          image: "assets/images/product/Cheeseburger.jpg",
          type: "Single",
          enable: true),
      ProductModel(
          id: 2,
          code: "2",
          idSub: 2,
          name: "Chicken Burger",
          arabicName: "برجر دجاج",
          description:
              "A simple cheeseburger consists of a juicy beef patty, seasoned and grilled to perfection, topped with a slice of melted cheese. It's layered inside a soft, toasted bun with fresh lettuce, ripe tomato slices, and crunchy pickles. Condiments like ketchup, mustard, and mayonnaise are added for extra flavor.",
          price: 18,
          image: "assets/images/product/Chicken Burger.jpg",
          type: "Single",
          enable: true),
      ProductModel(
          id: 3,
          code: "3",
          idSub: 3,
          name: "Veggie Pizza",
          arabicName: "بيتزا خضار",
          description:
              "A veggie pizza is loaded with a colorful assortment of fresh vegetables like bell peppers, mushrooms, onions, tomatoes, and black olives, all spread over a crispy, golden crust. It's topped with a tangy tomato sauce and melted mozzarella cheese, bringing together the vibrant flavors of each vegetable for a light, satisfying slice. Optional herbs and spices add an extra layer of aroma and taste.",
          price: 25,
          image: "assets/images/product/Veggie Pizza.jpg",
          type: "Single",
          enable: true),
      ProductModel(
          id: 4,
          code: "4",
          idSub: 3,
          name: "Meat pizza",
          arabicName: "بيتزا لحم",
          description:
              "A meat pizza is topped with a variety of savory meats like pepperoni, sausage, ham, and bacon on a crispy, golden crust. It's layered with tangy tomato sauce and a generous amount of melted mozzarella cheese. The meats add a smoky, hearty flavor, while the cheese and herbs complete each delicious slice.",
          price: 30,
          image: "assets/images/product/Meat pizza.jpg",
          type: "variable",
          enable: true),
      ProductModel(
          id: 5,
          code: "5",
          idSub: 4,
          name: "pepsi",
          arabicName: "ببسي",
          description: "Pepsi is a carbonated soft drink with a cola flavor, manufactured by PepsiCo. As of 2023, Pepsi is the second most valuable soft drink brand worldwide behind Coca-Cola; the two share a long-standing rivalry in what has been called the cola wars , Pepsi is",
          price: 6,
          image: "assets/images/product/pepsi.jpg",
          type: "variable",
          enable: true),
      ProductModel(
          id: 6,
          code: "6",
          idSub: 4,
          name: "7up",
          arabicName: "سفن اب",
          description: "Cold 7up 150g",
          price: 6,
          image: "assets/images/product/7up.jpg",
          type: "Single",
          enable: true),
      ProductModel(
          id: 7,
          code: "7",
          idSub: 5,
          name: "Shawarma",
          arabicName: "شاورما",
          description:
              "Shawarma is a Middle Eastern wrap filled with tender, marinated slices of meat—typically chicken, beef, or lamb—slow-cooked on a vertical rotisserie. The meat is shaved off and wrapped in warm pita or flatbread, often accompanied by fresh vegetables like tomatoes, cucumbers, and onions. It's usually garnished with garlic sauce, tahini, or yogurt sauce for a burst of creamy flavor in each bite. Spices like cumin, paprika, and turmeric add a rich, smoky taste that makes shawarma incredibly flavorful.",
          price: 6,
          image: "assets/images/product/Shawarma.jpg",
          type: "Single",
          enable: true),
      ProductModel(
          id: 8,
          code: "8",
          idSub: 5,
          name: "Mansaf",
          arabicName: "منسف",
          description:
              "Mansaf is a traditional Jordanian dish made with tender lamb cooked in a rich, creamy sauce of fermented dried yogurt called *jameed*. The lamb is served over a bed of fragrant rice, and the dish is typically garnished with toasted almonds and pine nuts for a bit of crunch. It's often accompanied by warm, thin flatbread to soak up the savory sauce. Mansaf is known for its unique flavor and is a popular choice for special occasions and gatherings, symbolizing hospitality and community.",
          price: 40,
          image: "assets/images/product/Mansaf.jpg",
          type: "Single",
          enable: true),
      ProductModel(
          id: 9,
          code: "9",
          idSub: 6,
          name: "Mozzarella Sticks",
          arabicName: "أصابع الموزاريلا",
          description:
              "Mozzarella sticks are crispy, golden-fried snacks made from gooey mozzarella cheese encased in a crunchy breadcrumb coating. They're usually served hot, with the cheese stretching with each bite, creating a satisfying, melted texture. Commonly accompanied by marinara sauce for dipping, mozzarella sticks are a favorite appetizer or snack, offering a delicious contrast of creamy cheese and a crisp, savory crust.",
          price: 18,
          image: "assets/images/product/Mozzarella Sticks.jpg",
          type: "Single",
          enable: true),
      ProductModel(
          id: 10,
          code: "10",
          idSub: 6,
          name: "Chicken Wings",
          arabicName: "جوانح الدجاج",
          description:
              "Chicken wings are a popular snack or appetizer, consisting of juicy, tender chicken wing sections that are typically deep-fried or baked until crispy. They’re often coated in a tangy, spicy buffalo sauce, though flavors range widely from sweet BBQ to garlic parmesan. Served with sides of ranch or blue cheese dressing for dipping, along with celery and carrot sticks, chicken wings are a delicious and versatile treat loved for their flavorful, finger-licking goodness.",
          price: 22,
          image: "assets/images/product/Chicken Wings.jpg",
          type: "Single",
          enable: true),
      ProductModel(
          id: 11,
          code: "11",
          idSub: 7,
          name: "Fattoush",
          arabicName: "فتوش",
          description:
              "Fattoush is a vibrant Middle Eastern salad made with a mix of fresh, crunchy vegetables like lettuce, cucumbers, tomatoes, radishes, and green onions. It's topped with pieces of toasted or fried pita bread for extra crunch. The salad is dressed with a tangy mix of olive oil, lemon juice, and sumac—a spice that adds a slightly sour, citrusy flavor. Fresh herbs like mint and parsley add aroma and color, making fattoush a refreshing and zesty dish, perfect as a side or light meal.",
          price: 15,
          image: "assets/images/product/Fattoush.jpg",
          type: "Single",
          enable: true),
      ProductModel(
          id: 12,
          code: "12",
          idSub: 7,
          name: "Greek Salad",
          arabicName: "سلطه خضراء",
          description:
              "Greek salad is a fresh and flavorful Mediterranean dish made with juicy tomatoes, crisp cucumbers, green bell peppers, red onions, and kalamata olives. It’s topped with chunks of creamy feta cheese and often garnished with a sprinkle of oregano. The salad is dressed simply with extra-virgin olive oil and sometimes a splash of red wine vinegar, highlighting the natural flavors of the ingredients. Greek salad is refreshing, colorful, and perfect as a side or light, healthy meal.",
          price: 15,
          image: "assets/images/product/Greek Salad.jpg",
          type: "Single",
          enable: true),
      ProductModel(
          id: 13,
          code: "13",
          idSub: 8,
          name: "Cheese Cake",
          arabicName: "كعكة الجبنه",
          description:
              "Cheesecake is a rich and creamy dessert made from a blend of cream cheese, sugar, and eggs, typically set on a buttery graham cracker crust. The filling is smooth and can be flavored with vanilla, lemon, or chocolate, among other options. It’s often baked, though no-bake versions are also popular. Cheesecake can be topped with fruit, chocolate sauce, or caramel, adding sweetness and visual appeal. This indulgent treat is known for its luscious texture and delightful balance of flavors, making it a favorite among dessert lovers.",
          price: 17,
          image: "assets/images/product/Cheese Cake.jpg",
          type: "Single",
          enable: true),
      ProductModel(
          id: 14,
          code: "14",
          idSub: 8,
          name: "Brownies",
          arabicName: "براونيز",
          description:
              "Brownies are rich, chocolatey baked treats that are dense and fudgy, often cut into squares or rectangles. Made with ingredients like butter, sugar, eggs, flour, and cocoa powder, they can have a chewy or cakey texture depending on the recipe. Brownies can be enhanced with nuts, chocolate chips, or swirls of caramel for added flavor and texture. Served warm or at room temperature, brownies are a popular dessert choice, enjoyed for their indulgent taste and satisfying chocolate richness.",
          price: 20,
          image: "assets/images/product/Brownies.jpg",
          type: "Single",
          enable: true),
    ];

    // variableItem.value = [
    //   VariableProductModel(
    //       1,
    //       5,
    //       "Pepsi 150",
    //       "",
    //       "",
    //       "001",
    //       4,
    //       "assets/images/product/pepsi.jpg",
    //       "001",
    //       true
    //   ),
    //   VariableProductModel(
    //       2,
    //       5,
    //       "Pepsi 500",
    //       "",
    //       "",
    //       "002",
    //       8,
    //       "assets/images/product/pepsi.jpg",
    //       "002",
    //       true
    //   ),
    // ];

    variableProductListFilter.value = [
      VariableProductModel(
          1,
          5,
          "Pepsi 150",
          "",
          "",
          "001",
          4,
          "assets/images/product/pepsi.jpg",
          "001",
          true
      ),
      VariableProductModel(
          2,
          5,
          "Pepsi 500",
          "",
          "",
          "002",
          8,
          "assets/images/product/pepsi.jpg",
          "002",
          true
      ),
      VariableProductModel(
          3,
          4,
          "Small",
          "",
          "",
          "003",
          25,
          "assets/images/product/Meat pizza.jpg",
          "004",
          true
      ),
      VariableProductModel(
          4,
          4,
          "Big",
          "",
          "",
          "004",
          35,
          "assets/images/product/Meat pizza.jpg",
          "004",
          true
      ),
    ];

    update();
  }

  void getVariableItem(int idProduct) async{
    variableItem.clear();
    variableItem.value =  variableProductListFilter.where((p0) => p0.idProduct == idProduct).toList();
    //variableItem.value =  variableProductListFilter.where((p0) => p0.idProduct == idProduct).toList();
  }
  
}



/// saddsja daj
