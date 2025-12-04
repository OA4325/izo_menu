
class SubModel {
  int id;
  String name;
  String arabicName;
  String image;
  bool enable;


  SubModel(
      this.id,
      this.name,
      this.arabicName,
      this.image,
      this.enable,
      );

  // Factory constructor to create a ProductModel object from JSON
  factory SubModel.fromJson(Map<String, dynamic> json) {
    return SubModel(
      json['id'],
      json['name'] ?? '', // Ensuring price is a double
      json['arabicName'] ?? '', // Ensuring price is a double
      json['image']??"",
      json['enable'] == 1 ?true:false,
    );
  }

  // Method to convert ProductModel object to JSON
  Future<Map<String, dynamic>> toJson() async {

    return {
      'id': id,
      'name': name,
      'arabicName': arabicName,
      'image': image,
      'enable': enable,
    };
  }
}
