class Employee {
  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String username;
  final String? image; // avatar
  final CompanySummary? company;
  final Address? address;

  String get fullName => '$firstName $lastName';

  Employee({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.username,
    this.image,
    this.company,
    this.address,
  });

  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      id: json['id'],
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      username: json['username'] ?? '',
      image: json['image'],
      company: json['company'] != null ? CompanySummary.fromJson(json['company']) : null,
      address: json['address'] != null ? Address.fromJson(json['address']) : null,
    );
  }
}

class CompanySummary {
  final String name;
  final String department;
  final String title;

  CompanySummary({
    required this.name,
    required this.department,
    required this.title,
  });

  factory CompanySummary.fromJson(Map<String, dynamic> json) {
    return CompanySummary(
      name: json['name'] ?? '',
      department: json['department'] ?? '',
      title: json['title'] ?? '',
    );
  }
}

class Address {
  final String address; // calle
  final String city;
  final String state;
  final String country;
  final String postalCode;
  final Coordinates? coordinates;

  Address({
    required this.address,
    required this.city,
    required this.state,
    required this.country,
    required this.postalCode,
    this.coordinates,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      address: json['address'] ?? '',
      city: json['city'] ?? '',
      state: json['state'] ?? '',
      country: json['country'] ?? '',
      postalCode: json['postalCode'] ?? '',
      coordinates: json['coordinates'] != null
          ? Coordinates.fromJson(json['coordinates'])
          : null,
    );
  }
}

class Coordinates {
  final double lat;
  final double lng;
  Coordinates({required this.lat, required this.lng});

  factory Coordinates.fromJson(Map<String, dynamic> json) {
    final lat = (json['lat'] as num).toDouble();
    final lng = (json['lng'] as num).toDouble();
    return Coordinates(lat: lat, lng: lng);
  }
}
