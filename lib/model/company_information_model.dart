class CompanyInformationModel {
  String? companyName;
  String? name;
  String? email;
  String? address;
  String? anotherAddress;
  String? mobileNumber;
  String? anotherMobileNumber;
  String? location;
  String? webSite;
  String? facebook;
  String? instagram;
  String? twitter;
  String? snapShat;
  String? tiktok;
  String? image;

  CompanyInformationModel({
    required this.companyName,
    required this.name,
    required this.email,
    required this.address,
    required this.anotherAddress,
    required this.mobileNumber,
    required this.anotherMobileNumber,
    required this.location,
    required this.webSite,
    required this.facebook,
    required this.instagram,
    required this.twitter,
    required this.snapShat,
    required this.tiktok,
    required this.image,
  });

  // factory ProductModel.fromJson(Map<String, dynamic> json) {

  factory CompanyInformationModel.fromJson(Map<String, dynamic> json) {
    return CompanyInformationModel(
      companyName: json['companyName'],
      name: json['name'],
      email: json['email'],
      address: json['address'],
      anotherAddress: json['anotherAddress'],
      mobileNumber: json['mobileNumber'],
      anotherMobileNumber: json['anotherMobileNumber'],
      location: json['location'],
      webSite: json['webSite'],
      facebook: json['facebook'],
      instagram: json['instagram'],
      twitter: json['twitter'],
      snapShat: json['snapShat'],
      tiktok: json['tiktok'],
      image: json['image'],
    );
  }

  // Method to convert ProductModel object to JSON
  Map<String, dynamic> toJson() {
    return {
      'companyName': companyName,
      'name': name,
      'email': email,
      'address': address,
      'anotherAddress': anotherAddress,
      'mobileNumber': mobileNumber,
      'anotherMobileNumber': anotherMobileNumber,
      'location': location,
      'webSite': webSite,
      'facebook': facebook,
      'instagram': instagram,
      'twitter': twitter,
      'snapShat': snapShat,
      'tiktok': tiktok,
      'image': image,
    };
  }

}
