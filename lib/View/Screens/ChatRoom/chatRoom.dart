import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nextshop/Models/chatMessageEntity.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timeago/timeago.dart' as timeago;

import '../../../Constants/colors.dart';
import '../../../Models/user_model.dart';
import '../../../Repositories/chatRepository.dart';
import '../../../Utils/utils.dart';
import '../../Widgets/voiceMessage/src/voice_message.dart';

class ChatRoom extends StatefulWidget {
  final lastChatMessage;
  ChatRoom({super.key, this.lastChatMessage});

  @override
  State<ChatRoom> createState() => _ChatRoomState();
}

class _ChatRoomState extends State<ChatRoom> {
  final ChatRepository chatRepository = ChatRepository();
  bool isLoading = true;
  List messagesList = [];

  @override
  void initState() {
    super.initState();
    _fetchChatMessages();
  }

  Future<void> _fetchChatMessages() async {
    setState(() {
      isLoading = true;
    });

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final int? authId = prefs.getInt('authId');

    try {
      List<ChatMessageEntity> fetchedChats = await chatRepository.getChatMessages(widget.lastChatMessage['sender'].id, widget.lastChatMessage['recepient'].id);
      
      final List<Map<String, dynamic>> formattedChats = fetchedChats.map((e) {
        bool isSender = authId == e.sender.id;
        final DateTime createdAt = DateTime.parse(e.createdAt); // ensure createdAt is in ISO format
        final String timeAgo = timeago.format(createdAt);

        return {
          // "senderId":e.sender.id,
          // "recepientId":e.recepient.id,
          // "name": isSender ? e.sender.firstName : e.recepient.firstName,
          // "image": isSender ? Util.userAvatar(e.sender) : Util.userAvatar(e.recepient),
          // "text": e.text,
          // "time": timeAgo,
          // "acknowledgement": e.isSeen == 1 ? "success" : "notSuccess",
          // "unRead": e.isRead == 1 ? 2 : 1,

          "isSelf": isSender ? true : false,
          "senderId": e.sender.id,
          "myId": authId,
          "rId": e.recepient.id,
          "msgType": "text",
          "image": "",
          "text": e.text,
          "time": timeAgo,
          "voice": "",
          "rImage": isSender ? Util.userAvatar(e.sender) : Util.userAvatar(e.recepient),
          "deliver": e.isSeen == 1 ? "deliver" : "deliverAndRead",
        };
      }).toList();

      print(formattedChats);

      setState(() {
        messagesList = formattedChats;
        isLoading = false;
      });
    } catch (e) {
      print("Error fetching chat messages: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  /*[
    // {
    //   "isSelf": true,
    //   "senderId": "123456",
    //   "myId": "123456",
    //   "rId": "1234567",
    //   "msgType": "text",
    //   "image": "",
    //   "text": "Yes waiting for requirements",
    //   "time": "Just Now",
    //   "voice": "",
    //   "rImage": "assets/images/chat1.png"
    // },
    //
    // {
    //   "isSelf": false,
    //   "senderId": "1234567",
    //   "myId": "123456",
    //   "rId": "1234567",
    //   "msgType": "text",
    //   "image": "",
    //   "text": "Message content goes here",
    //   "time": "Yesterday",
    //   "voice": "",
    //   "rImage": "assets/images/chat1.png"
    // },
    {
      "isSelf": true,
      "senderId": "123456",
      "myId": "123456",
      "rId": "1234567",
      "msgType": "text",
      "image": "",
      "text": "Yes waiting for requirements",
      "time": "Just Now",
      "voice": "",
      "rImage": "assets/images/chat1.png",
      "deliver": "deliverAndRead",

    },
    {
      "isSelf": false,
      "senderId": "1234567",
      "myId": "123456",
      "rId": "1234567",
      "msgType": "voice",
      "image": "",
      "voice": "voice",
      "text": "",
      "time": "Yesterday",
      "rImage": "assets/images/chat1.png",
      "deliver": "deliver",
    },
    {
      "isSelf": true,
      "senderId": "123456",
      "myId": "123456",
      "rId": "1234567",
      "msgType": "voice",
      "image": "",
      "voice": "voice",
      "text": "",
      "time": "16 Aug, 2023, 09:32 PM",
      "rImage": "assets/images/chat1.png",
      "deliver": "deliver",
    },
    {
      "isSelf": true,
      "senderId": "123456",
      "myId": "123456",
      "rId": "1234567",
      "msgType": "text",
      "image": "",
      "text":
      "How are you? svh hdh havbhjb vhbjhb rhhj hdfavbjh dhfvbvjh skj jdv",
      "time": "15 Aug, 2023, 09:32 PM",
      "voice": "",
      "rImage": "assets/images/chat1.png",
      "deliver": "deliver",
    },
    {
      "isSelf": false,
      "senderId": "1234567",
      "myId": "123456",
      "rId": "1234567",
      "msgType": "image",
      "image": "assets/images/msgimage.png",
      "text": "",
      "voice": "",
      "time": "12 Aug, 2023, 09:32 PM",
      "rImage": "assets/images/chat1.png",
      "deliver": "deliver",
    },
    {
      "isSelf": false,
      "senderId": "1234567",
      "myId": "123456",
      "rId": "1234567",
      "msgType": "text",
      "image": "",
      "text": "Message content goes here",
      "time": "11 Aug, 2023, 09:32 PM",
      "voice": "",
      "rImage": "assets/images/chat1.png",
      "deliver": "deliver",
    },
  ];*/
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background.value,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              height: 24,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Container(
                          height: 40,
                          width: 40,
                          decoration: BoxDecoration(
                              color: lightGrey.value, shape: BoxShape.circle),
                          child: Icon(
                            Icons.arrow_back,
                            color: grey3.value,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 16,
                      ),
                      Container(
                        height: 56,
                        width: 56,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                        ),
                        child: ClipOval(
                          child: Image.network(
                            widget.lastChatMessage['image'],
                            fit: BoxFit.fill,
                            width: 56,
                            height: 56,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "${widget.lastChatMessage['name']}",
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 20,
                              fontFamily: "Nunito Sans",
                              fontWeight: FontWeight.w600,
                              color: darkGrey.value,
                            ),
                          ),
                          Text(
                            "Online",
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 14,
                              fontFamily: "Nunito Sans",
                              fontWeight: FontWeight.w400,
                              color: Color(0xff21BB4C),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                  InkWell(
                      onTap: () {},
                      child: Container(
                          height: 40,
                          width: 40,
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                              color: lightGrey.value, shape: BoxShape.circle),
                          child: Image.asset("assets/images/Calling.png"))),
                ],
              ),
            ),
            SizedBox(
              height: 8,
            ),
            Expanded(
              child: Stack(
                children: [
                  Container(
                    height: MediaQuery.of(context).size.height,
                    width: MediaQuery.of(context).size.width,
                    color: lightGrey.value,
                    child: ListView.builder(
                      padding: EdgeInsets.only(bottom: 80, right: 10, left: 10),
                      reverse: false,
                      itemCount: messagesList.length,
                      itemBuilder: (BuildContext context, int index) {

                        return messageContainer(
                          time: "${messagesList[index]["time"]}",
                          deliver: "${messagesList[index]["deliver"]}",


                          myId: "${messagesList[index]["myId"]}",
                          image: "${messagesList[index]["image"]}",
                          rId: "${messagesList[index]["rId"]}",
                          senderId: "${messagesList[index]["senderId"]}",
                          text: "${messagesList[index]["text"]}",
                          voice: "${messagesList[index]["voice"]}",
                          rImage: "${messagesList[index]["rImage"]}",
                          isSelf: messagesList[index]["isSelf"],
                          msgType: "${messagesList[index]["msgType"]}",
                        );
                      },
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    child: Container(
                      height: MediaQuery.of(context).size.height,
                      width: MediaQuery.of(context).size.width,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                              height: 70.93,
                              width: MediaQuery.of(context).size.width,
                              decoration: BoxDecoration(
                                color: lightGrey.value,
                              ),
                              child: Center(
                                child: sendMessageField(
                                    hintText: 'Type message',
                                    prefix: Padding(
                                      padding:
                                      const EdgeInsets.only(left: 18.0),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment:
                                        MainAxisAlignment.center,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.center,
                                            crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Container(
                                                  height: 22,
                                                  width: 14.67,
                                                  child: Image.asset(
                                                      "assets/images/sendS.png")),
                                              SizedBox(
                                                width: 12,
                                              ),
                                              Container(
                                                height: 22,
                                                width: 2,
                                                color: lightGrey.value,
                                              ),
                                              SizedBox(
                                                width: 12,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    sufix: Padding(
                                      padding:
                                      const EdgeInsets.only(right: 18.0),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment:
                                        MainAxisAlignment.center,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.center,
                                            crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Container(
                                                  height: 22,
                                                  width: 14.67,
                                                  child: Image.asset(
                                                      "assets/images/mice.png")),
                                              SizedBox(
                                                width: 12,
                                              ),
                                              Container(
                                                height: 22,
                                                width: 2,
                                                color: lightGrey.value,
                                              ),
                                              SizedBox(
                                                width: 12,
                                              ),
                                              Container(
                                                  height: 22,
                                                  width: 14.67,
                                                  child: Image.asset(
                                                      "assets/images/send.png")),
                                            ],
                                          ),
                                        ],
                                      ),
                                    )),
                              )),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  messageContainer({
    String? myId,
    String? rId,
    String? rImage,
    String? senderId,
    String? text,
    String? voice,
    String? image,
    bool? isSelf,
    String? msgType,
    String? time,
    String? deliver,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: isSelf == true ? MainAxisAlignment.end : MainAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
Expanded(child:
        Stack(
          clipBehavior: Clip.none,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 38.0, bottom: 20,top: 10),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                    maxWidth: Get.width * 0.75, minWidth: Get.width * 0.1),
                child: DecoratedBox(
                  decoration: myId != senderId
                      ? BoxDecoration(
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(15),
                          bottomLeft: Radius.circular(0),
                          bottomRight: Radius.circular(15),
                          topRight: Radius.circular(15)),
                      color: background.value)
                      : BoxDecoration(
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(15),
                          bottomLeft: Radius.circular(15),
                          bottomRight: Radius.circular(0),
                          topRight: Radius.circular(15)),
                      color: msgType == "voice"
                          ? background.value
                          : primaryColor.value),
                  child: Column(
                    children: [
                      msgType == "text"
                          ? Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text("${text}",
                              style: TextStyle(
                                fontSize: 14,
                                fontFamily: "Nunito Sans",
                                fontWeight: FontWeight.w400,
                                color: isSelf == true
                                    ? background.value
                                    : grey3.value,
                              )))
                          : msgType == "image"
                          ? Container(
                        height: 200,
                        width: 200,
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(12),
                          image: DecorationImage(
                            fit: BoxFit.cover, // use BoxFit.cover for better image cropping
                            image: NetworkImage(image!),
                          ),
                        ),
                      )
                          : isSelf != true
                          ? Container(
                        child: VoiceMessage(
                          contactPlayIconColor: darkGrey.value,

                          meFgColor: primaryColor.value,
                          radius: 20.0,
                          meBgColor: background.value,
                          noiseCount: 5,
                          mePlayIconColor: darkGrey.value,
                          contactBgColor: background.value,
                          contactPlayIconBgColor: Colors.white,
                          contactFgColor: background.value,
                          formatDuration: (v) {
                            print('-----> duration $v');
                            return '';
                          },
                          showDuration: false,
                          // duration: Duration(seconds: 2),

                          duration: Duration(
                            seconds: 5,
                          ),

                          played: true,
                          // To show played badge or not.
                          me: false,
                          // Set message side.
                          onPlay:
                              () {}, // Do something when voice played.
                        ),
                      )
                          : VoiceMessage(

                        meBgColor: primaryColor.value,
                        noiseCount: 5,
                        meFgColor: primaryColor.value,
                        waveForm: [10],
                        mePlayIconColor: darkGrey.value,
                        contactBgColor: background.value,
                        contactPlayIconBgColor: background.value,
                        contactFgColor: background.value,


                        showDuration: true,
                        // duration: Duration(seconds: 2),
                        duration: Duration(seconds: 16),
                        formatDuration: (v) {
                          print('-----> duration2 $v');
                          return '';
                        },

                        // mePlayIconColor: primaryColor.value,

                        // contactBgColor: primaryColor.value,
                        // contactPlayIconColor:Colors.red,
                        audioSrc: 'https://www.learningcontainer.com/wp-content/uploads/2020/02/Kalimba.mp3',
                        played: true,
                        // To show played badge or not.
                        me: true,
                        // Set message side.
                        onPlay:
                            () {}, // Do something when voice played.
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Positioned.fill(
                bottom: 0,

                child: Row(


                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment:isSelf==true? MainAxisAlignment.end:MainAxisAlignment.start,
                  children: [
                    isSelf==true?SizedBox(height: 0,width: 0,): Container(
                      height: 32,
                      width: 32,
                      decoration:
                      BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          image: DecorationImage(
                              fit: BoxFit.cover, // use BoxFit.cover for better image cropping
                              image: NetworkImage(image!),
                          ),
                      )

                    ),
                    SizedBox(width: 10,),


                    Padding(
                      padding: const EdgeInsets.only(right: 0),
                      child: Row(
                        children: [
                          Text(
                              "$time",
                              textAlign : TextAlign.center,
                              style :TextStyle(
                                fontSize : 12,
                                fontFamily: "Nunito Sans",
                                fontWeight  :FontWeight.w400,
                                color :grey2.value,

                              )),
                          SizedBox(width: 3,),

                          if(isSelf==true)
                            deliver=="deliver"?
                            Container(
                                height: 8,
                                width: 14.5,
                                child: Image.asset("assets/images/111.png")):
                            Container(
                                height: 8,
                                width: 14.5,
                                child: Image.asset("assets/images/112.png"))

                        ],
                      ),
                    ),],
                ))
          ],
        ),
),
      ],
    );
  }

  sendMessageField({
    Widget? prefix,
    Widget? sufix,
    String? hintText,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18.0),
      child: TextFormField(
        cursorColor: darkGrey.value,
        decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(horizontal: 0, vertical: 15),
            hintStyle: TextStyle(
              fontSize: 16,
              fontFamily: "Nunito Sans",
              fontWeight: FontWeight.w400,
              color: grey2.value,
            ),
            hintText: hintText,
            prefixIcon: prefix,
            suffixIcon: sufix,
            filled: true,
            fillColor: background.value,
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(32),
                borderSide: BorderSide.none),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(32),
                borderSide: BorderSide.none),
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(32),
                borderSide: BorderSide.none)),
      ),
    );
  }
}
