class Campaign {
  final String? id;
  final String name;
  final int? stageId;
  final String? dmsName;
  final String? platform;
  final double? budget;
  final String? adType;
  final String? startDate;
  final String? endDate;
  final String? city;
  final String? state;
  final String? zip;

  const Campaign({
    this.id,
    required this.name,
    this.stageId,
    this.dmsName,
    this.platform,
    this.budget,
    this.adType,
    this.startDate,
    this.endDate,
    this.city,
    this.state,
    this.zip,
  });

  static const empty = Campaign(name: '');

  factory Campaign.fromJson(Map<String, dynamic> json) {
    return Campaign(
      id: json['id']?.toString(),
      name: json['name'] as String? ?? '',
      stageId: json['stageId'] as int?,
      dmsName: json['dmsName'] as String?,
      platform: json['platform'] as String?,
      budget: (json['budget'] is num)
          ? (json['budget'] as num).toDouble()
          : null,
      adType: json['adType'] as String?,
      startDate: json['startDate'] as String?,
      endDate: json['endDate'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      zip: json['zip']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'stageId': stageId,
      'dmsName': dmsName,
      'platform': platform,
      'budget': budget,
      'adType': adType,
      'startDate': startDate,
      'endDate': endDate,
      'city': city,
      'state': state,
      'zip': zip,
    };
  }

  bool get isEmpty {
    return id == null &&
        name.isEmpty &&
        stageId == null &&
        (dmsName == null || dmsName!.isEmpty) &&
        (platform == null || platform!.isEmpty) &&
        budget == null &&
        (adType == null || adType!.isEmpty) &&
        (startDate == null || startDate!.isEmpty) &&
        (endDate == null || endDate!.isEmpty) &&
        (city == null || city!.isEmpty) &&
        (state == null || state!.isEmpty) &&
        (zip == null || zip!.isEmpty);
  }
}
