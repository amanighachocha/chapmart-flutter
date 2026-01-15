import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nextshop/View/Widgets/inputFields.dart';
import 'package:smooth_star_rating_null_safety/smooth_star_rating_null_safety.dart';

import '../../../Constants/colors.dart';

class AddReview extends StatefulWidget {
  const AddReview({super.key});

  @override
  State<AddReview> createState() => _AddReviewState();
}

class _AddReviewState extends State<AddReview> {
  double rating = 5;
  final List<Item> items = [
    Item('Switzerland', 'assets/images/swtzerland.png'),
    Item('Dubai', 'assets/images/dubai.png'),
    Item('Pakistan', 'assets/images/pakistan.png'),
    Item('Turkey', 'assets/images/turkey.png'),
    Item('Australia', 'assets/images/australia.png'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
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
                    Text("Add Review",
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 20,
                          fontFamily: "Nunito Sans",
                          fontWeight: FontWeight.w600,
                          color: darkGrey.value,
                        )),
                    SizedBox(
                      width: 40,
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 24,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: Row(
                  children: [
                    Text("Write Review",
                        style: TextStyle(
                          fontSize: 20,
                          fontFamily: "Nunito Sans",
                          fontWeight: FontWeight.w600,
                          color: darkGrey.value,
                        )),
                  ],
                ),
              ),
              SizedBox(
                height: 24,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: Row(
                  children: [
                    Text("Rate",
                        style: TextStyle(
                          fontSize: 12,
                          fontFamily: "Nunito Sans",
                          fontWeight: FontWeight.w400,
                          color: grey3.value,
                        )),
                  ],
                ),
              ),
              SizedBox(
                height: 4,
              ),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18.0),
                    child: SmoothStarRating(
                        allowHalfRating: false,
                        onRatingChanged: (v) {
                          rating = v;
                          setState(() {});
                        },
                        starCount: 5,
                        rating: rating,
                        size: 20.0,
                        filledIconData: Icons.star,
                        halfFilledIconData: Icons.star_border,
                        color: Color(0xffEDB539),
                        borderColor: grey2.value,
                        spacing: 0.0),
                  ),
                ],
              ),
              SizedBox(
                height: 24,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: InputFields(
                  headerText: "",
                  hintText: "Description",
                  onChange: (value) {},
                  maxlines: 4,
                ),
              ),
              SizedBox(
                height: 16,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(5.0),
                      child: Container(
                        height: 72,
                        width: 72,
                        decoration: BoxDecoration(),
                        child: Image.asset(
                          "assets/images/w1.png",
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(5.0),
                      child: Container(
                        height: 72,
                        width: 72,
                        decoration: BoxDecoration(),
                        child: Image.asset(
                          "assets/images/watch.png",
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(5.0),
                      child: Container(
                          height: 72,
                          width: 72,
                          decoration: BoxDecoration(
                              border: Border.all(width: 1, color: grey2.value)),
                          child: Icon(
                            Icons.add,
                            color: darkGrey.value,
                          )),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 16,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: InputFields(
                  headerText: "",
                  hintText: "Username",
                  onChange: (value) {},
                  maxlines: 1,
                ),
              ),
              SizedBox(
                height: 24,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: InputFields(
                  headerText: "",
                  hintText: "Email",
                  onChange: (value) {},
                  maxlines: 1,
                ),
              ),
              SizedBox(
                height: 24,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: MyDropdownField(
                  items: items,
                ),
              ),
              SizedBox(
                height: 24,
              ),
              Container(
                height: 120,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(color: background.value, boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 5,
                    spreadRadius: 2,
                  )
                ]),
                child: Center(
                  child: InkWell(
                    onTap: () {},
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18.0),
                      child: InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Container(
                          height: 56,
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: primaryColor.value),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                  height: 17.5,
                                  width: 16.5,
                                  child: Image.asset(
                                      "assets/images/starIcon.png")),
                              SizedBox(
                                width: 10,
                              ),
                              Text("Post Review",
                                  textAlign: TextAlign.start,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontFamily: "Nunito Sans",
                                    fontWeight: FontWeight.w600,
                                    color: background.value,
                                  )),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class MyDropdownField extends StatefulWidget {
  final List<Item> items;

  MyDropdownField({required this.items});

  @override
  _MyDropdownFieldState createState() => _MyDropdownFieldState();
}

class _MyDropdownFieldState extends State<MyDropdownField> {
  Item? selectedItem;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: 56,
        child: DropdownButtonFormField<Item>(
          itemHeight: 50,
          decoration: InputDecoration(
              border: OutlineInputBorder(
                  borderSide: BorderSide(width: 1, color: grey2.value),
                  borderRadius: BorderRadius.circular(16)),
              enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(width: 1, color: grey2.value),
                  borderRadius: BorderRadius.circular(16)),
              focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(width: 1, color: grey2.value),
                  borderRadius: BorderRadius.circular(16))),
          icon: Icon(
            CupertinoIcons.chevron_down,
            size: 20,
          ),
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
              Text(
                'Australia',
                style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: grey3.value),
              ),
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
                padding:
                    const EdgeInsets.symmetric(vertical: 0, horizontal: 0.0),
                child: Row(
                  children: [
                    Image.asset(
                      item.imageUrl,
                      width: 30,
                      height: 30,
                    ),
                    SizedBox(width: 10),
                    Text(item.name),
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
}
