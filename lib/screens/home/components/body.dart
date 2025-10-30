import 'package:flutter/material.dart';
import 'package:plant_app/constants.dart';
import 'package:plant_app/screens/home/components/featured_plants.dart';
import 'package:plant_app/screens/home/components/header_with_searchbox.dart';
import 'package:plant_app/screens/home/components/recommend_plants.dart';
import 'package:plant_app/screens/home/components/title_with_more_btn.dart';


class Body extends StatelessWidget {
   const Body({super.key});

  @override
  Widget build(BuildContext context) {
    //provide total height and width of screen
    Size size= MediaQuery.of(context).size;
    //enable scrolling on small devices
    return SingleChildScrollView(


      child:Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           HeaderWithSearchBox(size: size),
           SizedBox(height: 50), 

           TitleWithMoreButton(title:"Recommended", press:(){}),
           SizedBox(height: 20), 
           
           RecommendPlants(),
           
           TitleWithMoreButton(title: "Featured Plants",press: (){}),
           SizedBox(height: 20), 

          FeaturedPlants(size: size),
          SizedBox(height: kDefaultPadding),
      ],
      
      ), 
      );
  }
}

