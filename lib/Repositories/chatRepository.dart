import 'dart:convert';
import 'package:nextshop/utils/utils.dart';
import 'package:nextshop/Models/chatMessageEntity.dart';
import 'package:nextshop/utils/constants.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../Models/user_model.dart';

class ChatRepository {

  Future<List<ChatMessageEntity>> getChatMessagesList() async {
    var endpointUrl = Uri.parse('${Constants.primaryHostUrl}/chats/fetch-list');

    SharedPreferences prefs = await SharedPreferences.getInstance();

    final token = await Util.getBearerToken();

    final response = await http.post(
      endpointUrl,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        'auth_id': prefs.getString('authId'),
      }),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> decodedResponse = jsonDecode(response.body);

      final List<dynamic> decodedList = decodedResponse['data']['chats'];

      final List<ChatMessageEntity> _messageList = decodedList.map((listItem) {
        return ChatMessageEntity.fromJson(listItem);
      }).toList();

      print(_messageList[0].text);
      return _messageList;
    } else {
      throw Exception('API not successful!');
    }
  }

  Future<List<User>> getOnlineUsers() async {
    var endpointUrl = Uri.parse('${Constants.primaryHostUrl}/users/fetch-online');

    SharedPreferences prefs = await SharedPreferences.getInstance();

    final token = await Util.getBearerToken();

    final response = await http.post(
      endpointUrl,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        'auth_id': prefs.getString('authId'),
      }),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> decodedResponse = jsonDecode(response.body);

      final List<dynamic> decodedList = decodedResponse['data']['online_users'];

      final List<User> _usersList = decodedList.map((listItem) {
        return User.fromJson(listItem);
      }).toList();

      print(_usersList);

      return _usersList;
    } else {
      throw Exception('API not successful!');
    }
  }

  Future<List<ChatMessageEntity>> getChatMessages(senderId, recepientId) async {
    var endpointUrl = Uri.parse('${Constants.primaryHostUrl}/chats/fetch');

    final token = await Util.getBearerToken();

    final response = await http.post(
      endpointUrl,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        'sender_id': senderId,
        'recepient_id': recepientId,
      }),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> decodedResponse = jsonDecode(response.body);

      final List<dynamic> decodedList = decodedResponse['data']['chats'];

      final List<ChatMessageEntity> _messageList = decodedList.map((listItem) {
        return ChatMessageEntity.fromJson(listItem);
      }).toList();

      print(_messageList[0].text);
      return _messageList;
    } else {
      throw Exception('API not successful!');
    }
  }

  Future<ChatMessageEntity> storeChatMessage(int senderId, int recepientId, String message) async {
    var endpointUrl = Uri.parse('${Constants.primaryHostUrl}/chats/store');

    final token = await Util.getBearerToken();

    final response = await http.post(
      endpointUrl,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        'sender_id': senderId,
        'recepient_id': recepientId,
        'recepient_type':'user',
        'message': message,
      }),
    );

    if (response.statusCode == 200) {
      final dynamic decodedMessage = jsonDecode(response.body);

      final ChatMessageEntity _message = ChatMessageEntity.fromJson(decodedMessage);


      return _message;
    } else {
      throw Exception('API not successful!');
    }
  }
}