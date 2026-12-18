import 'package:flutter/material.dart';

import '../../main.dart';

class HotelDM{
  String imagePath;
  String name;
  HotelDM({required this.name,required this.imagePath});
}
class HotelWidget extends StatelessWidget {
  HotelDM hotelDM;

  HotelWidget(this.hotelDM);

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(
            hotelDM.imagePath,
            width: double.infinity,
            fit: BoxFit.fill,
          ),
        ),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: blue,
          ),
          margin: EdgeInsets.all(16),
          padding: EdgeInsets.symmetric(vertical: 4),
          child: Text(hotelDM.name, style: white16Bold, textAlign: TextAlign.center),
        ),
      ],
    );
  }


}
