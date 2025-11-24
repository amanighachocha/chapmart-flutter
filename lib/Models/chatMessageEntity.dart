import '../Models/user_model.dart';

class ChatMessageEntity {
  final int id;
  String text;
  String? imageUrl;
  String isRead;
  String isSeen;
  String createdAt;
  String updatedAt;
  User sender;
  User recepient;

  ChatMessageEntity({
        required this.id,
        required this.text,
        this.imageUrl,
        required this.sender,
        required this.recepient,
        required this.isRead,
        required this.isSeen,
        required this.createdAt,
        required this.updatedAt});

  factory ChatMessageEntity.fromJson(Map<String, dynamic> json) {
    return ChatMessageEntity(
        imageUrl: json['image'],
        text: json['message'],
        id: json['id'],
        isRead: json['is_read'],
        isSeen: json['is_seen'],
        createdAt: json['created_at'],
        updatedAt: json['updated_at'],
        sender: User.fromJson(json['sender']),
        recepient: User.fromJson(json['recepient'])
    );
  }
}

class Sender {
  int id;
  String? firstName;
  String? lastName;
  String? username;
  String? email;
  String? image;

  Sender({required this.id, this.firstName, this.lastName, this.username, this.email, this.image});

  factory Sender.fromJson(Map<String, dynamic> json) {
    return Sender(
      id: json['id'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      username: json['username'],
      email: json['email'],
      image: json['image'] ?? json['provider_image'],
    );
  }
}

class Recepient {
  int id;
  String? firstName;
  String? lastName;
  String? username;
  String? email;
  String? image;

  Recepient({required this.id, this.firstName, this.lastName, this.username, this.email, this.image});

  factory Recepient.fromJson(Map<String, dynamic> json) {
    return Recepient(
        id: json['id'],
        firstName: json['first_name'],
        lastName: json['last_name'],
        username: json['username'],
        email: json['email'],
        image: json['image'] ?? json['provider_image'],
    );
  }
}