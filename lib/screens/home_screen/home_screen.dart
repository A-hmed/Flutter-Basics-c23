import 'package:flutter/material.dart';

import '../../main.dart';
import 'hotel_widget.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  List<HotelDM> hotels = [
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Dahab", imagePath: "assets/hotel2.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Dahab", imagePath: "assets/hotel2.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Dahab", imagePath: "assets/hotel2.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Dahab", imagePath: "assets/hotel2.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Dahab", imagePath: "assets/hotel2.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Dahab", imagePath: "assets/hotel2.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Dahab", imagePath: "assets/hotel2.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Dahab", imagePath: "assets/hotel2.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Dahab", imagePath: "assets/hotel2.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Dahab", imagePath: "assets/hotel2.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Dahab", imagePath: "assets/hotel2.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Dahab", imagePath: "assets/hotel2.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
    HotelDM(name: "Sharm", imagePath: "assets/hotel1.png"),
  ];

  static const routeName = "Home";

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: blue,
              ),
              margin: EdgeInsets.all(16),
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Text(
                "Available Hotels",
                style: white16Bold,
                textAlign: TextAlign.center,
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: hotels.length,
                itemBuilder: (_, index) =>
                    HotelWidget(hotels[index]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget myItemBuilder(BuildContext context, int index) {
    print("index = $index");
    return HotelWidget(hotels[index]);
  }


}

