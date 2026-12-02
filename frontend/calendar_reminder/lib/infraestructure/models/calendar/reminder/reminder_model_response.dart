import 'package:calendar_reminder/infraestructure/models/models.dart';

class ReminderModelResponse {
  final String id;
  final String user;
  final String reminder;
  final String? description;
  final DateTime dateInit;
  final DateTime dateEnd;
  final bool isNotified;
  final bool daily;
  final List<TagsReminderModelResponse>? tags;

  ReminderModelResponse({
    required this.user,
    required this.reminder,
    required this.description,
    required this.dateInit,
    required this.dateEnd,
    required this.tags,
    required this.id,
    required this.isNotified,
    required this.daily,
  });

  factory ReminderModelResponse.fromJson(Map<String, dynamic> json) =>
      ReminderModelResponse(
        id: json['_id'] ?? '',
        user: json["user"] ?? '',
        reminder: json["reminder"] ?? 'not reminder',
        description: json["description"] ?? 'not description',
        dateInit: json["dateHourInit"] != null
            ? DateTime.parse(json["dateHourInit"])
            : DateTime.now(),
        dateEnd: json["dateHourEnd"] != null
            ? DateTime.parse(json["dateHourEnd"])
            : DateTime.now(),
        tags: json['tags'] != null
            ? List<TagsReminderModelResponse>.from(
                json["tags"].map(
                  (tag) => tag is Map<String, dynamic>
                      ? TagsReminderModelResponse.fromJson(tag)
                      : TagsReminderModelResponse(
                          id: tag.toString(),
                          name: '',
                          description: '',
                          ilustration: '',
                          color: '',
                        ),
                ),
              )
            : [],
        isNotified: json["isNotified"] ?? false,
        daily: json["daily"] ?? false,
      );

  Map<String, dynamic> toJson() => {
    "user": user,
    "reminder": reminder,
    "description": description,
    "dateInit": dateInit,
    "dateEnd": dateEnd,
    "tags": List<dynamic>.from(tags!.map((x) => x.toJson())),
  };
}
