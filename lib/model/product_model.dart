
class ProductModel{

  int id;
  String code;
  int idSub;
  String name;
  String arabicName;
  String description;
  double price;
  String image;
  String type;
  bool enable;

  ProductModel(
  {
    required this.id,
    required this.code,
    required this.idSub,
    required this.name,
    required this.arabicName,
    required this.description,
    required this.price,
    required this.image,
    required this.type,
    required this.enable,
}
      );

  // Factory constructor to create a ProductModel object from JSON
  factory ProductModel.fromJson(Map<String, dynamic> json) {

    return ProductModel(
      id: json['id'],
      code: json['code']??0,
      idSub: json['idSub']??0,
      name: json['name']??"",
      arabicName: json['arabicName'] ?? "",
      description: json['description']??"",
      price: json['price'] == ""?0.0:double.parse(json['price']??"0.0"), // Ensuring price is a double
      image: json['image'],
      type: json['type'],
      enable: json['enable'] == 1 ?true:false,
    );

  }

  // Method to convert ProductModel object to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'code': code,
      'idSub': idSub,
      'name': name,
      'arabicName': arabicName,
      'description': description,
      'price': price,
      'image': image,
      'type': type,
      'enable': enable,
    };
  }

}