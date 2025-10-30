import 'package:flutter/material.dart';
import 'package:plant_app/constants.dart';
import 'package:plant_app/screens/details/components/image_and_icons.dart';
import 'package:plant_app/screens/details/components/title_and_price.dart';

class Body extends StatelessWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    Size size=MediaQuery.of(context).size;
    return SingleChildScrollView(
      child: Column(
        children: [
          image_and_icon(size: size),
          TitleandPrice(title: 'Angelica', country: 'Pakistan', price: 488),
          SizedBox(height: 10),
          Row(
            children: [
              SizedBox(
                width: size.width/2,
                height: 84,
                child: TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: kPrimaryColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(20),
                    ),
                    ),
                  ),
                  onPressed: (){},
                   child: Text('Buy Now',
                   style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                   ),
                   ),
                ),
              ),
              Expanded(
                child: TextButton(
                  onPressed: (){},
                   child: Text('Description',
                   style: TextStyle(
                    color: kTextColor,
                    fontSize: 16
                   ),)),
                   )
            ],
          ),
      
        ],
      ),
    );
  }
}

