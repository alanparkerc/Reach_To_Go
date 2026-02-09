class Note {
  final String? id;
  final String updatedOn;
  final String? assignedUserName;
  final String? title;
  final String? description;

  const Note({
    this.id,
    required this.updatedOn,
    this.assignedUserName,
    this.title,
    this.description,
  });

  factory Note.fromJson(Map<String, dynamic> json) {
    return Note(
      id: json['id']?.toString(),
      updatedOn: json['updatedOn'] as String? ?? '',
      assignedUserName: json['assignedUserName'] as String?,
      title: json['title'] as String?,
      description: json['description'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'updatedOn': updatedOn,
      'assignedUserName': assignedUserName,
      'title': title,
      'description': description,
    };
  }
}
