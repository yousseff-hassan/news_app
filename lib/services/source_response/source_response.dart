import 'dart:convert';
import 'source.dart'; // الكلاس اللي فيه تعريف الـ Source

class SourceResponse {
  String? status;
  String? message;
  List<Source>? sources;

  SourceResponse({
    this.status,
    this.message,
    this.sources,
  });

  factory SourceResponse.fromMap(Map<String, dynamic> data) {
    return SourceResponse(
      status: data['status'],
      message: data['message'],
      sources: data['sources'] != null
          ? List<Source>.from(
              data['sources'].map((x) => Source.fromMap(x)),
            )
          : [],
    );
  }

  factory SourceResponse.fromJson(String str) =>
      SourceResponse.fromMap(json.decode(str));

  Map<String, dynamic> toMap() => {
        'status': status,
        'message': message,
        'sources': sources?.map((x) => x.toMap()).toList(),
      };

  @override
  String toString() =>
      'SourceResponse(status: $status, message: $message, sources: $sources)';
}
