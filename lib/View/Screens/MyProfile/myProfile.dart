/*import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:nextshop/Controller/appControllers.dart';
import 'package:nextshop/View/Screens/AllChats/allChats.dart';
import 'package:nextshop/View/Screens/HelpCenter/helpCenter.dart';
import 'package:nextshop/View/Screens/MyOrders/myOrders.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:nextshop/Constants/colors.dart';
import '../../Widgets/customButton/custombutton.dart';
import '../../Widgets/inputFields.dart';
import '../Notification/notification.dart';

class MyProfile extends StatefulWidget {
  MyProfile({super.key});

  @override
  State<MyProfile> createState() => _MyProfileState();
}

class _MyProfileState extends State<MyProfile> {
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  // final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  FocusNode searchFocusNode = FocusNode();
  FocusNode textFieldFocusNode = FocusNode();
  // late MultiValueDropDownController _cntMulti;

  //shipping detais controllers
  TextEditingController streetAddressController = TextEditingController();
  TextEditingController townCityController = TextEditingController();
  TextEditingController PostCodeController = TextEditingController();
  TextEditingController stateController = TextEditingController();

  String? authAvatarUrl;
  String? authFirstName;
  String? authLastName;
  String? authFullName;
  String? authEmail;
  String? authPhone;

  Future<void> _getAuthDetails() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      authAvatarUrl = prefs.getString('authAvatarUrl');
      authFullName = "${prefs.getString('authFirstName')} ${prefs.getString('authLastName')}";
      authFirstName = prefs.getString('authFirstName');
      authLastName = prefs.getString('authLastName');
      authEmail = prefs.getString('authEmail');
      authPhone = prefs.getString('authPhone');
      // _getPhoneNumber(authPhone!);
    });
  }

  String initialCountry = 'TZ';
  PhoneNumber number = PhoneNumber(isoCode: 'TZ');

  void _getPhoneNumber(String phoneNumber) async {
    PhoneNumber number =
    await PhoneNumber.getRegionInfoFromPhoneNumber(phoneNumber, 'TZ');

    setState(() {
      this.number = number;
    });
  }

  AppController appController = AppController();
  final List<Item> items = [
    Item('Switzerland', 'assets/images/swtzerland.png'),
    Item('Dubai', 'assets/images/dubai.png'),
    Item('Pakistan', 'assets/images/pakistan.png'),
    Item('Turkey', 'assets/images/turkey.png'),


    Item('Australia', 'assets/images/australia.png'),

  ];

  List profileList = [
    {
      "image": "assets/images/s1.png",
      "title": "Messages",
      "screenRoute": "Messages"
    },
    {
      "image": "assets/images/s2.png",
      "title": "My Orders",
      "screenRoute": "My Orders"
    },
    // {
    //   "image": "assets/images/s3.png",
    //   "title": "Payments Options",
    //   "screenRoute": "paymentOptions"
    // },
    // {
    //   "image": "assets/images/s4.png",
    //   "title": "Notification Settings",
    //   "screenRoute": "notification"
    // },
    // {
    //   "image": "assets/images/s5.png",
    //   "title": "Shipping Details",
    //   "screenRoute": "shippingdetails"
    // },
    {
      "image": "assets/images/s6.png",
      "title": "Help Center",
      "screenRoute": "Help center"
    },
    {
      "image": "assets/images/s6.png",
      "title": "Logout",
      "screenRoute": "logout"
    },
  ];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _getAuthDetails();
    // _cnt.dispose();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryColor.value,
      body: SafeArea(
        child: ScrollConfiguration(
          behavior: ScrollBehavior(),
          child: Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            color: background.value,
            child: CustomScrollView(
              slivers: [
                SliverList(
                    delegate: SliverChildListDelegate([
                  Stack(
                    children: [
                      Container(
                        height: 430,
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                            color: darkGrey.value,
                            borderRadius: BorderRadius.only(
                                bottomRight: Radius.circular(40),
                                bottomLeft: Radius.circular(40))),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                  bottom: 8.0, right: 18, left: 18),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  Column(
                                    children: [
                                      Text("Orders",
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontFamily: "Nunito Sans",
                                            fontWeight: FontWeight.w600,
                                            color: grey2.value,
                                          )),
                                      SizedBox(
                                        height: 5,
                                      ),
                                      Text("160",
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontFamily: "Nunito Sans",
                                            fontWeight: FontWeight.w700,
                                            color: background.value,
                                          )),
                                    ],
                                  ),
                                  Column(
                                    children: [
                                      Text("Favourites",
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontFamily: "Nunito Sans",
                                            fontWeight: FontWeight.w600,
                                            color: grey2.value,
                                          )),
                                      SizedBox(
                                        height: 5,
                                      ),
                                      Text("20",
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontFamily: "Nunito Sans",
                                            fontWeight: FontWeight.w700,
                                            color: background.value,
                                          )),
                                    ],
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                      Positioned(
                        top: 0,
                        child: Stack(
                          children: [
                            Container(
                              height: 360,
                              width: MediaQuery.of(context).size.width,
                              decoration: BoxDecoration(
                                  color: primaryColor.value,
                                  borderRadius: BorderRadius.only(
                                      bottomRight: Radius.circular(40),
                                      bottomLeft: Radius.circular(40))),
                            ),
                            Positioned(
                                top: 0,
                                child: SafeArea(
                                  child: Container(
                                    height: 430,
                                    width: MediaQuery.of(context).size.width,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 18.0),
                                      child: Column(
                                        children: [
                                          SizedBox(
                                            height: 18,
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [

                                              Text("Profile",
                                                  textAlign: TextAlign.center,
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: TextStyle(
                                                    fontSize: 20,
                                                    fontFamily: "Nunito Sans",
                                                    fontWeight: FontWeight.w600,
                                                    color: background.value,
                                                  )),

                                            ],
                                          ),
                                          SizedBox(
                                            height: 18,
                                          ),
                                          Stack(
                                            clipBehavior: Clip.none,
                                            children: [
                                              Container(
                                                height: 136,
                                                width: 136,
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  image: DecorationImage(
                                                    fit: BoxFit.cover,
                                                    image: NetworkImage(authAvatarUrl!),
                                                  ),
                                                  color: grey2.value,
                                                ),
                                              ),
                                              Positioned.fill(
                                                  right: -14,
                                                  child: Align(
                                                    alignment:
                                                        Alignment.centerRight,
                                                    child: Container(
                                                      height: 38,
                                                      width: 28,
                                                      padding: EdgeInsets.all(3),
                                                      decoration: BoxDecoration(
                                                          border: Border.all(
                                                              width: 4,
                                                              color: primaryColor
                                                                  .value),
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                  16),
                                                          color: background.value),
                                                      child: Image.asset(
                                                        "assets/images/camera.png",
                                                        height: 12,
                                                        width: 12,
                                                      ),
                                                    ),
                                                  ))
                                            ],
                                          ),
                                          SizedBox(
                                            height: 18,
                                          ),
                                          Text(authFullName!,
                                              style: TextStyle(
                                                fontSize: 25,
                                                fontFamily: "Nunito Sans",
                                                fontWeight: FontWeight.w600,
                                                color: background.value,
                                              )),
                                          SizedBox(
                                            height: 15,
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Row(
                                                children: [
                                                  Image.asset(
                                                    "assets/images/chat.png",
                                                    height: 10,
                                                    width: 12.5,
                                                  ),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  Text(authEmail!,
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                        fontFamily: "Nunito Sans",
                                                        fontWeight: FontWeight.w400,
                                                        color: background.value,
                                                      )),
                                                ],
                                              ),
                                            ],
                                          ),
                                          SizedBox(
                                            height: 10,
                                          ),
                                          InkWell(
                                            onTap: () {
                                              editProfileBottomSheet(context);
                                            },
                                            child: Container(
                                              height: 28,
                                              width: 98,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(4),
                                                border: Border.all(
                                                    width: 1,
                                                    color: background.value),
                                              ),
                                              child: Center(
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Image.asset(
                                                      "assets/images/edit.png",
                                                      height: 9,
                                                      width: 8.56,
                                                    ),
                                                    SizedBox(
                                                      width: 8,
                                                    ),
                                                    Text("Edit Profile",
                                                        style: TextStyle(
                                                          fontSize: 12,
                                                          fontFamily: "Nunito Sans",
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          color: background.value,
                                                        )),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ))
                          ],
                        ),
                      )
                    ],
                  ),
                ])),
                SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: 18),

                  sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        childCount: profileList.length,
                            (BuildContext context, int index) {
                          return  InkWell(
                            onTap: () {
                              profileList[index]["screenRoute"] == "My Messages"
                                  ? Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => AllChats()))
                                  : profileList[index]["screenRoute"] == "My Orders"
                                  ? Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => MyOrders(
                                        backIcon: true,
                                      )))
                                  : profileList[index]["screenRoute"] ==
                                  "paymentOptions"
                                  ? paymentOptionBottomSheet(context)
                                  : profileList[index]["screenRoute"] ==
                                  "notification"
                                  ? Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          NotificationScreen()))
                                  : profileList[index]["screenRoute"] ==
                                  "shippingdetails"
                                  ? shippingDetailsBottomSheet(
                                  context)
                                  : profileList[index]
                              ["screenRoute"] ==
                                  "Help center"
                                  ? Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          HelpCenter()))
                                  : null;
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 12.0),
                              child: Container(
                                height: 56,
                                width: MediaQuery.of(context).size.width,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          height: 56,
                                          width: 56,
                                          padding: EdgeInsets.all(17),
                                          decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: lightGrey.value),
                                          child: Image.asset(
                                              "${profileList[index]["image"]}"),
                                        ),
                                        SizedBox(
                                          width: 16,
                                        ),
                                        Text("${profileList[index]["title"]}",
                                            style: TextStyle(
                                              fontSize: 19,
                                              fontFamily: "Nunito Sans",
                                              fontWeight: FontWeight.w600,
                                              color: grey3.value,
                                            )),
                                      ],
                                    ),
                                    Icon(
                                      Icons.arrow_forward_ios_sharp,
                                      size: 17,
                                      color: grey3.value,
                                    )
                                  ],
                                ),
                              ),
                            ),
                          );
                        },

                  )),
                ),
                SliverList(delegate: SliverChildListDelegate(
                  [
                    SizedBox(height: 20,),

                  ]
                ))
              ],
            ),
          ),
        ),
      ),
    );
  }

  editProfileBottomSheet(BuildContext context) {
    return showModalBottomSheet(
      backgroundColor: Colors.transparent,

      // clipBehavior: Clip.hardEdge,

      // shape: OutlineInputBorder(
      //
      //     // borderSide: BorderSide(color: background.value),
      //     borderRadius: BorderRadius.only(
      //         topRight: Radius.circular(23), topLeft: Radius.circular(23))),
      isDismissible: true,
      isScrollControlled: true,
      context: context,
      builder: (BuildContext context) {
        firstNameController.text = authFirstName!;
        lastNameController.text = authLastName!;
        emailController.text = authEmail!;
        return Container(
          padding: EdgeInsets.only(right: 16, left: 16, bottom: 18, top: 24),
          decoration: BoxDecoration(color: Colors.transparent),
          child: Container(
            height: 490,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 7,
                  width: 105,
                  decoration: BoxDecoration(
                      color: Color(0xffF1F1F1),
                      borderRadius: BorderRadius.circular(100)),
                ),
                Container(
                    height: 475,
                    decoration: BoxDecoration(
                        color: Color(0xffFFFFFF),
                        borderRadius: BorderRadius.circular(16)),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18.0,
                      ),
                      child: SingleChildScrollView(
                          child: Column(
                        children: [
                          SizedBox(
                            height: 20,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width: 30,
                              ),
                              Text("Edit Profile",
                                  textAlign: TextAlign.start,
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontFamily: "Nunito Sans",
                                    fontWeight: FontWeight.w600,
                                    color: darkGrey.value,
                                  )),
                              InkWell(
                                  onTap: () {
                                    Navigator.pop(context);
                                  },
                                  child: Icon(
                                    Icons.clear,
                                    color: darkGrey.value,
                                  ))
                            ],
                          ),
                          SizedBox(
                            height: 40,
                          ),
                          Row(
                            children: [
                              Container(
                                margin: const EdgeInsets.only(
                                  bottom: 10,
                                ),
                                child: Text(
                                  "First name",
                                  style: TextStyle(
                                    color: placeholderColor,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'sfpro',
                                  ),
                                ),
                              ),
                            ],
                          ),
                          InputFields(
                              textController: firstNameController,
                              headerText: "First name",
                              hintText: 'First name',

                              onChange: () {}),
                          SizedBox(
                            height: 16,
                          ),
                          Row(
                            children: [
                              Container(
                                margin: const EdgeInsets.only(
                                  bottom: 10,
                                ),
                                child: Text(
                                  "Last name",
                                  style: TextStyle(
                                    color: placeholderColor,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'sfpro',
                                  ),
                                ),
                              ),
                            ],
                          ),
                          InputFields(
                              textController: lastNameController,
                              headerText: "Last name",
                              hintText: 'Last name',

                              onChange: () {}),
                          SizedBox(
                            height: 16,
                          ),
                          Row(
                            children: [
                              Container(
                                margin: const EdgeInsets.only(
                                  bottom: 10,
                                ),
                                child: Text(
                                  "Email",
                                  style: TextStyle(
                                    color: placeholderColor,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'sfpro',
                                  ),
                                ),
                              ),
                            ],
                          ),
                          InputFields(
                              textController: emailController,
                              headerText: "Email",
                              hintText: 'Email',
                              onChange: () {}),
                          SizedBox(
                            height: 16,
                          ),
                          Row(
                            children: [
                              Container(
                                margin: const EdgeInsets.only(
                                  bottom: 10,
                                ),
                                child: Text(
                                  "Phone",
                                  style: TextStyle(
                                    color: placeholderColor,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'sfpro',
                                  ),
                                ),
                              ),
                            ],
                          ),
                          InternationalPhoneNumberInput(
                            onInputChanged: (PhoneNumber number) {
                              print(number.phoneNumber);
                            },
                            onInputValidated: (bool value) {
                              print(value);
                            },
                            selectorConfig: SelectorConfig(
                              selectorType: PhoneInputSelectorType.BOTTOM_SHEET,
                              useBottomSheetSafeArea: true,
                            ),
                            ignoreBlank: false,
                            autoValidateMode: AutovalidateMode.disabled,
                            selectorTextStyle: TextStyle(color: Colors.black),
                            inputDecoration: InputDecoration(
                              hintText: 'Phone number',
                              hintStyle: TextStyle(color: Colors.grey),
                              labelText: 'Phone',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12.0),
                                borderSide: BorderSide(color: Color(0xFFEDEDED)),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12.0),
                                borderSide: BorderSide(color: Colors.blue, width: 2),
                              ),
                              contentPadding: EdgeInsets.symmetric(vertical: 14, horizontal: 12),
                            ),
                            initialValue: number,
                            textFieldController: phoneController,
                            formatInput: true,
                            keyboardType:
                            TextInputType.numberWithOptions(signed: true, decimal: true),
                            inputBorder: OutlineInputBorder(),
                            onSaved: (PhoneNumber number) {
                              print('On Saved: $number');
                            },
                          ),
                          SizedBox(
                            height: 24,
                          ),
                          Divider(
                            height: 1,
                            thickness: 2,
                            color: lightGrey.value,
                          ),
                          SizedBox(
                            height: 24,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: InkWell(
                                  onTap: () {
                                    Navigator.pop(context);
                                  },
                                  child: Container(
                                    width: MediaQuery.of(context).size.width,
                                    height: 56,
                                    decoration: BoxDecoration(
                                        color: lightGrey.value,
                                        borderRadius:
                                            BorderRadius.circular(10)),
                                    child: Center(
                                      child: Text("Cancel",
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontFamily: "Nunito Sans",
                                            fontWeight: FontWeight.w600,
                                            color: darkGrey.value,
                                          )),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 16,
                              ),
                              Expanded(
                                child: CustomButton(
                                  onTap: () {
                                    Navigator.pop(context);
                                    // Get.offAll(BottomNavBar());
                                  },
                                  title: 'Save Changes',
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 24,
                          ),
                        ],
                      )),
                    )),
              ],
            ),
          ),
        );
      },
    );
  }

  shippingDetailsBottomSheet(BuildContext context) {
    return showModalBottomSheet(
      backgroundColor: Colors.transparent,


      isDismissible: true,
      isScrollControlled: true,
      context: context,
      builder: (BuildContext context) {
        streetAddressController.text = "98th Smith Street";
        townCityController.text = "Colingwood";
        PostCodeController.text = "45790";
        stateController.text = "VIC";

        return Obx(
          () => Container(
            padding: EdgeInsets.only(right: 16, left: 16, bottom: 18, top: 24),
            decoration: BoxDecoration(color: Colors.transparent),
            child: Container(
              height: 590,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 7,
                    width: 105,
                    decoration: BoxDecoration(
                        color: Color(0xffF1F1F1),
                        borderRadius: BorderRadius.circular(100)),
                  ),
                  Container(
                      height: 575,
                      decoration: BoxDecoration(
                          color: Color(0xffFFFFFF),
                          borderRadius: BorderRadius.circular(16)),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18.0,
                        ),
                        child: SingleChildScrollView(
                            child: Column(
                          children: [
                            SizedBox(
                              height: 20,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  width: 30,
                                ),
                                Text("Shipping Details",
                                    textAlign: TextAlign.start,
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontFamily: "Nunito Sans",
                                      fontWeight: FontWeight.w600,
                                      color: darkGrey.value,
                                    )),
                                InkWell(
                                    onTap: () {
                                      Navigator.pop(context);
                                    },
                                    child: Icon(
                                      Icons.clear,
                                      color: darkGrey.value,
                                    ))
                              ],
                            ),
                            SizedBox(
                              height: 40,
                            ),

                            Row(
                              children: [
                                Container(
                                  margin: const EdgeInsets.only(
                                    bottom: 10,
                                  ),
                                  child: Text(
                                    "Street Address",
                                    style: TextStyle(
                                      color: placeholderColor,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: 'sfpro',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            InputFields(
                                textController: streetAddressController,
                                headerText: "Street Address",
                                hintText: 'Street Address',
                                onChange: () {}),
                            SizedBox(
                              height: 16,
                            ),
                            Row(
                              children: [
                                Container(
                                  margin: const EdgeInsets.only(
                                    bottom: 10,
                                  ),
                                  child: Text(
                                    "Town / City",
                                    style: TextStyle(
                                      color: placeholderColor,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: 'sfpro',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            InputFields(
                                textController: townCityController,
                                headerText: "Town / City",
                                hintText: 'Town / City',
                                onChange: () {}),
                            SizedBox(
                              height: 16,
                            ),

                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            margin: const EdgeInsets.only(
                                              bottom: 10,
                                            ),
                                            child: Text(
                                              "Post Code",
                                              style: TextStyle(
                                                color: placeholderColor,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                                fontFamily: 'sfpro',
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      InputFields(
                                          textController: PostCodeController,
                                          headerText: "Post Code",
                                          hintText: 'Post Code',

                                          onChange: () {}),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  width: 16,
                                ),
                                Expanded(
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            margin: const EdgeInsets.only(
                                              bottom: 10,
                                            ),
                                            child: Text(
                                              "State",
                                              style: TextStyle(
                                                color: placeholderColor,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                                fontFamily: 'sfpro',
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      InputFields(
                                          textController: stateController,
                                          headerText: "state",
                                          hintText: 'state',
                                          onChange: () {}),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 24,
                            ),
                            Row(
                              children: [
                                Container(
                                  margin: const EdgeInsets.only(
                                    bottom: 10,
                                  ),
                                  child: Text(
                                    "Country",
                                    style: TextStyle(
                                      color: placeholderColor,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: 'sfpro',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            _MyDropdownField(
                              items: items,
                            ),
                            // DropDownTextField(
                            //
                            //
                            //
                            //
                            //   clearIconProperty: IconProperty(),
                            //
                            //   textStyle: TextStyle(
                            //       fontWeight: FontWeight.w600,
                            //       letterSpacing: 1,
                            //       fontSize: 16,
                            //       fontFamily: 'Nunito Sans',
                            //       color: Color(0xff2D2E4A)),
                            //
                            //   textFieldDecoration: InputDecoration(
                            //       contentPadding:
                            //           EdgeInsets.symmetric(horizontal: 20),
                            //       border: OutlineInputBorder(
                            //           borderRadius: BorderRadius.circular(16),
                            //           borderSide: BorderSide(
                            //               width: 1, color: grey2.value)),
                            //       focusedBorder: OutlineInputBorder(
                            //           borderRadius: BorderRadius.circular(16),
                            //           borderSide: BorderSide(
                            //               width: 1, color: grey2.value)),
                            //       enabledBorder: OutlineInputBorder(
                            //           borderRadius: BorderRadius.circular(16),
                            //           borderSide: BorderSide(
                            //               width: 1, color: grey2.value))),
                            //   // initialValue: "name4",
                            //   controller: _cnt,
                            //   clearOption: true,
                            //   // enableSearch: true,
                            //   // dropdownColor: Colors.green,
                            //   searchDecoration: const InputDecoration(
                            //       hintText: "enter your custom hint text here"),
                            //   validator: (value) {
                            //     if (value == null) {
                            //       return "Required field";
                            //     } else {
                            //       return null;
                            //     }
                            //   },
                            //   dropDownItemCount: 5,
                            //
                            //   dropDownList: [
                            //     DropDownValueModel(
                            //         image: "assets/images/swtzerland.png",
                            //         name: 'Switzerland',
                            //         value: "value1"),
                            //     DropDownValueModel(
                            //         image: "assets/images/dubai.png",
                            //         name: 'Dubai',
                            //         value: "value2",
                            //         toolTipMsg:
                            //             "DropDownButton is a widget that we can use to select one unique value from a set of values"),
                            //     DropDownValueModel(
                            //         image: "assets/images/pakistan.png",
                            //         name: 'Pakistan',
                            //         value: "value4",
                            //         toolTipMsg:
                            //             "DropDownButton is a widget that we can use to select one unique value from a set of values"),
                            //     DropDownValueModel(
                            //       name: 'Turkey',
                            //       value: "value5",
                            //       image: "assets/images/turkey.png",
                            //     ),
                            //     DropDownValueModel(
                            //       name: 'Australia',
                            //       value: "value6",
                            //       image: "assets/images/australia.png",
                            //     ),
                            //   ],
                            //   onChanged: (val) {},
                            // ),
                            // InkWell(
                            //   onTap: (){
                            //
                            //
                            //     showCountryPicker(
                            //
                            //       context: context,
                            //       //Optional.  Can be used to exclude(remove) one ore more country from the countries list (optional).
                            //       exclude: <String>['KN', 'MF'],
                            //       favorite: <String>['SE'],
                            //       //Optional. Shows phone code before the country name.
                            //       showPhoneCode: false,
                            //
                            //
                            //       onSelect: (Country country) {
                            //         appController.countryName.value=country.displayName;
                            //         appController.countryemojy.value=country.flagEmoji;
                            //         print('Select country: ${country.displayName}');
                            //         print('Select country: ${country.flagEmoji}');
                            //
                            //       },
                            //       // Optional. Sets the theme for the country list picker.
                            //       countryListTheme: CountryListThemeData(
                            //         backgroundColor: Colors.white,
                            //         bottomSheetHeight: MediaQuery.of(context).size.height*0.5,
                            //         // Optional. Sets the border radius for the bottomsheet.
                            //         borderRadius: BorderRadius.only(
                            //           topLeft: Radius.circular(20.0),
                            //           topRight: Radius.circular(20.0),
                            //         ),
                            //         // Optional. Styles the search field.
                            //         inputDecoration: InputDecoration(
                            //           contentPadding: EdgeInsets.symmetric(vertical: 0),
                            //           border: OutlineInputBorder(
                            //             borderRadius: BorderRadius.circular(16),
                            //             borderSide: BorderSide(color: hintColor.value, width: 1),
                            //           ),
                            //           disabledBorder: OutlineInputBorder(
                            //             borderRadius: BorderRadius.circular(16),
                            //             borderSide: BorderSide(color: hintColor.value, width: 1),
                            //           ),
                            //           enabledBorder: OutlineInputBorder(
                            //             borderRadius: BorderRadius.circular(16),
                            //             borderSide: BorderSide(color: hintColor.value, width: 1),
                            //           ),
                            //           focusedBorder: OutlineInputBorder(
                            //             borderSide: BorderSide(color: primaryColor.value, width: 1),
                            //             borderRadius: BorderRadius.circular(16),
                            //           ),
                            //           labelText: 'Search',
                            //           hintText: 'Start typing to search',
                            //           prefixIcon: const Icon(Icons.search),
                            //
                            //
                            //         ),
                            //         // Optional. Styles the text in the search field
                            //         searchTextStyle: TextStyle(
                            //           color: background.value,
                            //           fontSize: 18,
                            //         ),
                            //       ),
                            //     );
                            //
                            //   },
                            //   child: Container(
                            //     height: 50,
                            //     width: MediaQuery.of(context).size.width,
                            //     padding: EdgeInsets.symmetric(horizontal: 20),
                            //     decoration: BoxDecoration(
                            //         color: background.value,
                            //         borderRadius: BorderRadius.circular(16),
                            //         border: Border.all(width: 1,color: hintColor.value)
                            //     ),
                            //     child: Row(
                            //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            //       children: [
                            //         Row(
                            //           children: [
                            //             Text("${appController.countryemojy.value}"),
                            //             SizedBox(width: 10,),
                            //             Text("${appController.countryName.value}")
                            //           ],
                            //         ),
                            //         Icon(Icons.keyboard_arrow_down_rounded,color: darkGrey.value,)
                            //       ],
                            //     ),
                            //
                            //   ),
                            // ),
                            SizedBox(
                              height: 24,
                            ),
                            Divider(
                              height: 1,
                              thickness: 2,
                              color: lightGrey.value,
                            ),
                            SizedBox(
                              height: 24,
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: InkWell(
                                    onTap: () {
                                      Navigator.pop(context);
                                    },
                                    child: Container(
                                      width: MediaQuery.of(context).size.width,
                                      height: 56,
                                      decoration: BoxDecoration(
                                          color: lightGrey.value,
                                          borderRadius:
                                              BorderRadius.circular(10)),
                                      child: Center(
                                        child: Text("Cancel",
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontFamily: "Nunito Sans",
                                              fontWeight: FontWeight.w600,
                                              color: darkGrey.value,
                                            )),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 16,
                                ),
                                Expanded(
                                  child: CustomButton(
                                    onTap: () {
                                      Navigator.pop(context);
                                      // Get.offAll(BottomNavBar());
                                    },
                                    title: 'Save Changes',
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 24,
                            ),
                          ],
                        )),
                      )),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  paymentOptionBottomSheet(BuildContext context) {
    return showModalBottomSheet(
      backgroundColor: Colors.transparent,

      // clipBehavior: Clip.hardEdge,

      // shape: OutlineInputBorder(
      //
      //     // borderSide: BorderSide(color: background.value),
      //     borderRadius: BorderRadius.only(
      //         topRight: Radius.circular(23), topLeft: Radius.circular(23))),
      isDismissible: true,
      isScrollControlled: true,
      context: context,
      builder: (BuildContext context) {
        return Obx(
          () => Container(
            padding: EdgeInsets.only(right: 16, left: 16, bottom: 18, top: 24),
            decoration: BoxDecoration(color: Colors.transparent),
            child: Container(
              height: MediaQuery.of(context).size.height * 0.82,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 7,
                    width: 105,
                    decoration: BoxDecoration(
                        color: Color(0xffF1F1F1),
                        borderRadius: BorderRadius.circular(100)),
                  ),
                  Container(
                      height: MediaQuery.of(context).size.height * 0.8,
                      decoration: BoxDecoration(
                          color: Color(0xffFFFFFF),
                          borderRadius: BorderRadius.circular(16)),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 18.0, vertical: 18),
                        child: ScrollConfiguration(
                          behavior: ScrollBehavior(),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    width: 30,
                                  ),
                                  Text("Payment Method",
                                      textAlign: TextAlign.start,
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontFamily: "Nunito Sans",
                                        fontWeight: FontWeight.w600,
                                        color: darkGrey.value,
                                      )),
                                  InkWell(
                                      onTap: () {
                                        Navigator.pop(context);
                                      },
                                      child: Icon(
                                        Icons.clear,
                                        color: darkGrey.value,
                                      ))
                                ],
                              ),
                              SizedBox(
                                height: 20,
                              ),
                              Expanded(
                                child: Container(
                                  child: SingleChildScrollView(
                                    child: Column(
                                      children: [
                                        SizedBox(
                                          height: 20,
                                        ),
                                        payment(
                                            index: 0,
                                            image: "assets/images/debitCard.png",
                                            title: "Credit / Debit Card",
                                            subTitle: "VISA, Mastercard etc"),
                                        payment(
                                            boolValue:
                                                appController.paypal.value,
                                            index: 1,
                                            image: "assets/images/paypal.png",
                                            title: "Paypal",
                                            subTitle: "Add paypal account"),
                                        payment(
                                            boolValue:
                                                appController.applePay.value,
                                            index: 2,
                                            image: "assets/images/p3.png",
                                            title: "Apple Pay",
                                            subTitle: "Add Apple Pay account"),
                                        payment(
                                            boolValue: appController.gPay.value,
                                            index: 3,
                                            image: "assets/images/p4.png",
                                            title: "G Pay",
                                            subTitle: "Add G-Pay account"),
                                        payment(
                                            boolValue:
                                                appController.blockchain.value,
                                            index: 4,
                                            image: "assets/images/blockChain.png",
                                            title: "Blockchain",
                                            subTitle: "Add / Connect Wallet"),
                                        Divider(
                                          height: 1,
                                          thickness: 2,
                                          color: lightGrey.value,
                                        ),
                                        SizedBox(
                                          height: 24,
                                        ),
                                        Row(
                                          children: [
                                            Expanded(
                                              child: CustomButton(
                                                onTap: () {
                                                  Navigator.pop(context);
                                                  // Get.offAll(BottomNavBar());
                                                },
                                                title:
                                                    'Choose a payment method',
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                          height: 24,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      )),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget payment({
    bool? boolValue,
    int? index,
    String? image,
    String? title,
    String? subTitle,
  }) {
    return InkWell(
      onTap: () {
        if (index == 0) {
          appController.debitCard.value = true;
          appController.applePay.value = false;
          appController.gPay.value = false;
          appController.blockchain.value = false;
          appController.paypal.value = false;

          // appController.paypal.value=true;
        } else if (index == 1) {
          appController.debitCard.value = false;
          appController.applePay.value = false;
          appController.gPay.value = false;
          appController.blockchain.value = false;
          appController.paypal.value = true;
        } else if (index == 2) {
          appController.debitCard.value = false;

          appController.applePay.value = true;
          appController.gPay.value = false;
          appController.blockchain.value = false;
          appController.paypal.value = false;
        } else if (index == 3) {
          appController.debitCard.value = false;

          appController.applePay.value = false;
          appController.gPay.value = true;
          appController.blockchain.value = false;
          appController.paypal.value = false;
          ;
        } else if (index == 4) {
          appController.debitCard.value = false;

          appController.applePay.value = false;
          appController.gPay.value = false;
          appController.blockchain.value = true;
          appController.paypal.value = false;
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Container(
          // height: 80,
          width: MediaQuery.of(context).size.width,
          padding: EdgeInsets.only(left: 13, right: 24, bottom: 10, top: 10),

          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(width: 1, color: lightGrey.value)),
          child: Column(
            children: [
              Row(
                children: [
                  if (index == 0)
                    Container(
                        height: 24,
                        width: 24,
                        child: Image.asset("assets/images/Group 38.png")),
                  if (index == 1)
                    index == 1 && appController.paypal.value == true
                        ? Container(
                            height: 24,
                            width: 24,
                            child: Image.asset(
                              "assets/images/wer.png",
                              fit: BoxFit.fill,
                            ))
                        : Container(
                            height: 24,
                            width: 24,
                            child: Image.asset("assets/images/Group 38.png")),
                  if (index == 2)
                    index == 2 && appController.applePay.value == true
                        ? Container(
                            height: 24,
                            width: 24,
                            child: Image.asset(
                              "assets/images/wer.png",
                              fit: BoxFit.fill,
                            ))
                        : Container(
                            height: 24,
                            width: 24,
                            child: Image.asset("assets/images/Group 38.png")),
                  if (index == 3)
                    index == 3 && appController.gPay.value == true
                        ? Container(
                            height: 24,
                            width: 24,
                            child: Image.asset(
                              "assets/images/wer.png",
                              fit: BoxFit.fill,
                            ))
                        : Container(
                            height: 24,
                            width: 24,
                            child: Image.asset("assets/images/Group 38.png")),
                  if (index == 4)
                    index == 4 && appController.blockchain.value == true
                        ? Container(
                            height: 24,
                            width: 24,
                            child: Image.asset(
                              "assets/images/wer.png",
                              fit: BoxFit.fill,
                            ))
                        : Container(
                            height: 24,
                            width: 24,
                            child: Image.asset("assets/images/Group 38.png")),
                  SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        Container(
                          height: 56,
                          width: 56,
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: lightGrey.value,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Image.asset("$image"),
                        ),
                        SizedBox(
                          width: 16,
                        ),
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("$title",
                                      textAlign: TextAlign.start,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontFamily: "Nunito Sans",
                                        fontWeight: FontWeight.w700,
                                        color: darkGrey.value,
                                      )),
                                  SizedBox(
                                    height: 8,
                                  ),
                                  Container(
                                    width: 120,
                                    child: Text("$subTitle",
                                        textAlign: TextAlign.start,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontFamily: "Nunito Sans",
                                          fontWeight: FontWeight.w400,
                                          color: grey3.value,
                                        )),
                                  ),
                                ],
                              ),
                              // Icon(
                              //   Icons.arrow_forward_ios,
                              //   color: grey3.value,
                              //   size: 20,
                              // )
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
              index == 0
                  ? Row(
                      children: [
                        SizedBox(
                          width: 34,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              height: 10,
                            ),
                            Row(
                              children: [
                                index == 0 &&
                                        appController.debitCard.value == true &&
                                        appController.visaCard.value == true
                                    ? Container(
                                        height: 24,
                                        width: 24,
                                        child: Image.asset(
                                          "assets/images/wer.png",
                                          fit: BoxFit.fill,
                                        ))
                                    : Container(
                                        height: 24,
                                        width: 24,
                                        child: Image.asset(
                                            "assets/images/Group 38.png")),
                                SizedBox(
                                  width: 10,
                                ),
                                Text("Visa ending with 6682",
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontFamily: "Nunito Sans",
                                      fontWeight: FontWeight.w400,
                                      color: grey3.value,
                                    )),
                              ],
                            ),
                            SizedBox(
                              height: 5,
                            ),
                            InkWell(
                              onTap: () {
                                appController.masterCard.value == true;
                                appController.visaCard.value == false;
                              },
                              child: Row(
                                children: [
                                  index == 0 &&
                                          appController.debitCard.value ==
                                              true &&
                                          appController.masterCard.value == true
                                      ? Container(
                                          height: 24,
                                          width: 24,
                                          child: Image.asset(
                                            "assets/images/wer.png",
                                            fit: BoxFit.fill,
                                          ))
                                      : Container(
                                          height: 24,
                                          width: 24,
                                          child: Image.asset(
                                              "assets/images/Group 38.png")),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Container(
                                    width: 170,
                                    child: Text(
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        "Mastercard ending with 0073",
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontFamily: "Nunito Sans",
                                          fontWeight: FontWeight.w400,
                                          color: grey3.value,
                                        )),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 16,
                            ),
                            Row(
                              children: [
                                Icon(
                                  Icons.add,
                                  size: 20,
                                  color: primaryColor.value,
                                ),
                                SizedBox(
                                  width: 8,
                                ),
                                Text("Add new card",
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontFamily: "Nunito Sans",
                                      fontWeight: FontWeight.w400,
                                      color: primaryColor.value,
                                    )),
                              ],
                            ),
                          ],
                        ),
                      ],
                    )
                  : SizedBox(
                      height: 0,
                      width: 0,
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
class _MyDropdownField extends StatefulWidget {
  final List<Item> items;

  _MyDropdownField({required this.items});

  @override
  _MyDropdownFieldState createState() => _MyDropdownFieldState();
}

class _MyDropdownFieldState extends State<_MyDropdownField> {
  Item? selectedItem;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: 56,
        child: DropdownButtonFormField<Item>(
           borderRadius: BorderRadius.circular(16),
          elevation: 5,

          itemHeight: 50,





          decoration: InputDecoration(
            


              border:OutlineInputBorder(
                  borderSide: BorderSide(width: 1,color: grey2.value),
                  borderRadius: BorderRadius.circular(16)
              ),
              enabledBorder:OutlineInputBorder(
                  borderSide: BorderSide(width: 1,color: grey2.value),
                  borderRadius: BorderRadius.circular(16)
              ),
              focusedBorder:OutlineInputBorder(
                  borderSide: BorderSide(width: 1,color:  grey2.value),
                  borderRadius: BorderRadius.circular(16)
              )
          ),
          icon: Icon(CupertinoIcons.chevron_down,size: 20,),
          hint: Row(
            children: [
              Image.asset(
                "assets/images/australia.png",
                width: 30,
                height: 30,
              ),
              SizedBox(
                width: 10,
              ),
              Text('Australia',style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: darkGrey.value
              ),),
            ],
          ),
          value: selectedItem,
          onChanged: (Item? newValue) {
            setState(() {

              selectedItem = newValue;
            });
          },
          items: widget.items.map((Item item) {

            return DropdownMenuItem<Item>(
               
              alignment: Alignment.center,



              value: item,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 0,horizontal: 0.0),
                child: Row(
                  children: [
                    Image.asset(
                      item.imageUrl,
                      width: 30,
                      height: 30,
                    ),
                    SizedBox(width: 10),
                    Text(item.name,style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: darkGrey.value
                    ),),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
class Item {
  final String name;
  final String imageUrl;

  Item(this.name, this.imageUrl);
}*/
