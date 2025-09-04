class Address {
  final String id;
  final String title; // Örn: "Ev", "İş"
  final String name; // Adres sahibi
  final String phone;
  final String welayat;
  final String city;
  final String street;
  final String postalCode;

  Address({
    required this.id,
    required this.title,
    required this.name,
    required this.phone,
    required this.welayat,
    required this.city,
    required this.street,
    required this.postalCode,
  });
}
