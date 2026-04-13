import 'package:chatapp/constants.dart';

class Messages {
  final String message;
  final String id;
  Messages(this.message, this.id);

  factory Messages.fromJson(json) {
    return Messages(json[kMessage], json ['id']);
  }
}
