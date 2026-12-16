class BookingModel {
  final String id;
  final String userId;
  final String userName;
  final String userEmail;
  final String tourId;
  final String tourName;
  final String tourImage;
  final int price;
  final int numPersons;
  final int totalPrice;
  final DateTime travelDate;
  final String contactPhone;
  // pending, confirmed, cancelled ili completed
  String status;
  bool rated;
  final DateTime createdAt;

  BookingModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userEmail,
    required this.tourId,
    required this.tourName,
    required this.tourImage,
    required this.price,
    required this.numPersons,
    required this.totalPrice,
    required this.travelDate,
    required this.contactPhone,
    this.status = "pending",
    this.rated = false,
    required this.createdAt,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    final Map<String, dynamic> user = json["user"];
    return BookingModel(
      id: json["_id"].toString(),
      userId: user["_id"].toString(),
      userName: user["name"] ?? "",
      userEmail: user["email"] ?? "",
      tourId: json["tour"].toString(),
      tourName: json["tourName"],
      tourImage: json["tourImage"],
      price: (json["price"] as num).toInt(),
      numPersons: (json["numPersons"] as num).toInt(),
      totalPrice: (json["totalPrice"] as num).toInt(),
      travelDate: DateTime.parse(json["travelDate"]),
      contactPhone: json["contactPhone"],
      status: json["status"] ?? "pending",
      rated: json["rated"] ?? false,
      createdAt: DateTime.parse(json["createdAt"]),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "tourId": tourId,
      "numPersons": numPersons,
      "travelDate": travelDate.toIso8601String(),
      "contactPhone": contactPhone,
    };
  }

  // Tekuće = na čekanju ili potvrđene, Istorija = otkazane ili završene
  bool get isCurrent => status == "pending" || status == "confirmed";
}