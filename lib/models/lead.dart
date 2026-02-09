class Lead {
  final String? id;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? phone;
  final String? campaignName;
  final String? referralSource;
  final String? createdAt;

  const Lead({
    this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.phone,
    this.campaignName,
    this.referralSource,
    this.createdAt,
  });

  static const empty = Lead();

  factory Lead.fromJson(Map<String, dynamic> json) {
    return Lead(
      id: json['id']?.toString(),
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      campaignName: json['campaignName'] as String?,
      referralSource: json['referralSource'] as String?,
      createdAt: json['createdAt'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'phone': phone,
      'campaignName': campaignName,
      'referralSource': referralSource,
      'createdAt': createdAt,
    };
  }

  String get displayName {
    final combined = '${firstName ?? ''} ${lastName ?? ''}'.trim();
    return combined.isNotEmpty ? combined : 'Unknown';
  }

  bool get isEmpty {
    return id == null &&
        (firstName == null || firstName!.isEmpty) &&
        (lastName == null || lastName!.isEmpty) &&
        (email == null || email!.isEmpty) &&
        (phone == null || phone!.isEmpty) &&
        (campaignName == null || campaignName!.isEmpty) &&
        (referralSource == null || referralSource!.isEmpty) &&
        (createdAt == null || createdAt!.isEmpty);
  }
}
