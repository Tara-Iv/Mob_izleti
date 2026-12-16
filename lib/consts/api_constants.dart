class ApiConstants {
  // 10.0.2.2 je "localhost" računara kada se aplikacija pokreće na Android emulatoru.
  // Za Chrome se koristi http://localhost:5000
  static const String baseUrl = "http://10.0.2.2:5000";

  static const String toursUrl = "$baseUrl/api/tours";
  static const String usersUrl = "$baseUrl/api/users";
  static const String bookingsUrl = "$baseUrl/api/bookings";
}