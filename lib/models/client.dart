class Client {
  final String? id;
  final String? firstName;
  final String? lastName;
  final String? fullName;
  final String? email;
  final String? phone;

  const Client({
    this.id,
    this.firstName,
    this.lastName,
    this.fullName,
    this.email,
    this.phone,
  });

  static const empty = Client();

  factory Client.fromJson(Map<String, dynamic> json) {
    final firstName = json['firstName'] as String?;
    final lastName = json['lastName'] as String?;
    final fullName = json['fullName'] as String?;
    return Client(
      id: json['id']?.toString(),
      firstName: firstName,
      lastName: lastName,
      fullName: fullName,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'fullName': fullName,
      'email': email,
      'phone': phone,
    };
  }

  String get displayName {
    if (fullName != null && fullName!.trim().isNotEmpty) {
      return fullName!.trim();
    }
    final combined = '${firstName ?? ''} ${lastName ?? ''}'.trim();
    return combined.isNotEmpty ? combined : 'Unknown';
  }

  bool get isEmpty {
    return id == null &&
        (firstName == null || firstName!.isEmpty) &&
        (lastName == null || lastName!.isEmpty) &&
        (fullName == null || fullName!.isEmpty) &&
        (email == null || email!.isEmpty) &&
        (phone == null || phone!.isEmpty);
  }
}
