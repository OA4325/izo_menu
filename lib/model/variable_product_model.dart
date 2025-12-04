
class VariableProductModel{

  int id;
  int idProduct;
  String name;
  String color;
  String size;
  String code;
  double price;
  String image;
  String barcode;
  bool enable;

  VariableProductModel(
      this.id,
      this.idProduct,
      this.name,
      this.color,
      this.size,
      this.code,
      this.price,
      this.image,
      this.barcode,
      this.enable,
      );

  // Factory constructor to create a ProductModel object from JSON
  factory VariableProductModel.fromJson(Map<String, dynamic> json) {
    return VariableProductModel(
      int.parse(json['id']),
      int.parse( json['idProduct']??"0"),
      json['name']??'',
      json['color']??"",
      json['size']??"", // Ensuring price is a double
      json['code']??"",
      double.parse(json['price']),
      json['image']??"",
      json['barcode']??"",
      json['enable'] == 1 ?true:false,

    );
  }

  // Method to convert ProductModel object to JSON
  Future<Map<String, dynamic>> toJson() async {
    return {
      'id': id,
      'idProduct': idProduct,
      'name': name,
      'color': color,
      'size': size,
      'code': code,
      'price': price,
      'image': image,
      'barcode': barcode,
      'enable': enable,
    };
  }

}