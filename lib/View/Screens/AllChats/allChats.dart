import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:nextshop/Models/chatMessageEntity.dart';
import 'package:nextshop/Models/user_model.dart';
import 'package:nextshop/View/Screens/ChatRoom/chatRoom.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timeago/timeago.dart' as timeago;

import '../../../Constants/colors.dart';
import '../../../Repositories/chatRepository.dart';
import '../../../Utils/utils.dart';


class AllChats extends StatefulWidget {
  final bool? backIcon;

  const AllChats({super.key, this.backIcon});

  @override
  State<AllChats> createState() => _AllChatsState();
}

class _AllChatsState extends State<AllChats> {
  final ChatRepository chatRepository = ChatRepository();

  bool isLoading = true;
  List<Map<String, dynamic>> chats = [];

  List<Map<String, dynamic>> userList = [];
  // [
  //   {
  //     "name": "Julie",
  //     "image": "assets/images/Group 950.png",
  //     "status": "online",
  //   },
  //   {
  //     "name": "Jacob",
  //     "image": "assets/images/Ellipse 258.png",
  //     "status": "online",
  //   },
  //   {
  //     "name": "Nathan",
  //     "image": "assets/images/Group 951.png",
  //     "status": "recentOnline",
  //   },
  //   {
  //     "name": "Jane",
  //     "image": "assets/images/Group 952.png",
  //     "status": "offline",
  //   },
  //   {
  //     "name": "Nathan",
  //     "image": "assets/images/Group 950.png",
  //     "status": "offline",
  //   },
  // ];

  @override
  void initState() {
    super.initState();
    _fetchAllChats();
  }

  Future<void> _fetchAllChats() async {
    setState(() {
      isLoading = true;
    });

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? authId = prefs.getString('authId');

    try {
      List<ChatMessageEntity> fetchedChats = await chatRepository.getChatMessagesList();

      List<User> onlineUsers = await chatRepository.getOnlineUsers();

     // print(fetchedChats);
      //print(onlineUsers);


      final List<Map<String, dynamic>> formattedChats = fetchedChats.map((e) {
        final isSender = authId == e.sender.id;
        final DateTime createdAt = DateTime.parse(e.createdAt); // ensure createdAt is in ISO format
        final String timeAgo = timeago.format(createdAt);

        return {
          "sender":e.sender,
          "recepient":e.recepient,
          "recepientUser": isSender ? e.recepient : e.sender,
          "name": isSender ? e.sender.firstName : e.recepient.firstName,
          "image": isSender ? Util.userAvatar(e.sender) : Util.userAvatar(e.recepient),
          "text": e.text,
          "time": timeAgo,
          "acknowledgement": e.isSeen == 1 ? "success" : "notSuccess",
          "unRead": e.isRead == 1 ? 2 : 1,
        };
      }).toList();

      final List<Map<String, dynamic>> formattedOnlineUsers = onlineUsers.map((e) {

        return {
          "name": e.firstName,
          "image": Util.userAvatar(e),
          "status": "online",
        };
      }).toList();

      setState(() {
        chats = formattedChats;
        userList = formattedOnlineUsers;
        isLoading = false;
      });
    } catch (e) {
      print("Error fetching chat messages: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final chatList = chats;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 24),
            _buildTopBar(context),
            const SizedBox(height: 24),
            _buildUserList(),
            const SizedBox(height: 8),
            Divider(
              height: 2,
              thickness: 2,
              color: lightGrey.value,
            ),
            const SizedBox(height: 10),
            isLoading
                ? Center(child: CircularProgressIndicator())
                : _buildChatList(chatList),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            onTap: () => Navigator.pop(context),
            child: Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                  color: lightGrey.value, shape: BoxShape.circle),
              child: Icon(Icons.arrow_back, color: grey3.value),
            ),
          ),
          Text(
            "Chats",
            style: TextStyle(
              fontSize: 20,
              fontFamily: "Nunito Sans",
              fontWeight: FontWeight.w600,
              color: darkGrey.value,
            ),
          ),
          InkWell(
            onTap: () {},
            child: Container(
              height: 40,
              width: 40,
              padding: EdgeInsets.all(12),
              decoration:
              BoxDecoration(color: lightGrey.value, shape: BoxShape.circle),
              child: Image.asset("assets/images/Combined-Shape1.png"),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserList() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0, bottom: 15),
            child: Column(
              children: [
                Container(
                  height: 56,
                  width: 56,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: lightGrey.value,
                  ),
                  child: Center(
                    child: SvgPicture.asset("assets/images/search.svg",
                        height: 12.44, width: 12.44),
                  ),
                ),
                const SizedBox(height: 10),
                Text("Search",
                    style: TextStyle(
                      fontSize: 14,
                      fontFamily: "Nunito Sans",
                      fontWeight: FontWeight.w400,
                      color: darkGrey.value,
                    )),
              ],
            ),
          ),
          Expanded(
            child: SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: userList.length,
                itemBuilder: (context, index) {
                  final user = userList[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            CircleAvatar(
                              radius: 28,
                              backgroundImage: NetworkImage(user["image"]),
                            ),
                            Positioned(
                              bottom: 2,
                              right: 2,
                              child: Container(
                                height: 14,
                                width: 14,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                      width: 2, color: background.value),
                                  color: user["status"] == "online"
                                      ? Color(0xff27C19F)
                                      : user["status"] == "recentOnline"
                                      ? Color(0xffFFE2A1)
                                      : grey2.value,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            )
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(user["name"],
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                fontSize: 14,
                                fontFamily: "Nunito Sans",
                                fontWeight: FontWeight.w400,
                                color: darkGrey.value)),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChatList(List<Map<String, dynamic>> chatList) {
    return Expanded(
      child: ListView.builder(
        itemCount: chatList.length,
        itemBuilder: (context, index) {
          final chat = chatList[index];
          return InkWell(
            onTap: () {
              Get.to(() => ChatRoom(lastChatMessage: chatList[index]), transition: Transition.rightToLeftWithFade);
            },
            child: Padding(
              padding:
              const EdgeInsets.symmetric(vertical: 12.0, horizontal: 18),
              child: Container(
                height: 72,
                decoration: BoxDecoration(
                  color: chat['unRead'] <= 0
                      ? background.value
                      : lightGrey.value,
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.all(8),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundImage: NetworkImage(chat['image']),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  chat['name'],
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontFamily: "Nunito Sans",
                                    fontWeight: FontWeight.w600,
                                    color: darkGrey.value,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                chat['time'].toString(),
                                style: TextStyle(
                                  fontSize: 12,
                                  color: grey3.value,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width:
                                MediaQuery.of(context).size.width * 0.5,
                                child: Text(
                                  chat['text'],
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                      fontSize: 14, color: grey3.value),
                                ),
                              ),
                              Image.asset(
                                chat['acknowledgement'] == "success"
                                    ? "assets/images/sendsuccess.png"
                                    : "assets/images/nosuccess.png",
                                height: 12.2,
                                width: 21.2,
                              )
                            ],
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // final List<Map<String, dynamic>> fallbackChats = [
  //   {
  //     "name": "Alan Carrington",
  //     "image": "assets/images/chat1.png",
  //     "text": "when will it be ready?",
  //     "time": "30 mins ago",
  //     "acknowledgement": "success",
  //     "unRead": 2
  //   },
  //   {
  //     "name": "Arlene McCoy",
  //     "image": "assets/images/chat2.png",
  //     "text": "Great service.",
  //     "time": "30 mins ago",
  //     "acknowledgement": "success",
  //     "unRead": 0
  //   },
  //   // ... Add more fallback chats if needed
  // ];
}
