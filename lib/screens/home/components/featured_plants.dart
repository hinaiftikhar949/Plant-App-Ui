import 'package:flutter/material.dart';
import 'package:plant_app/constants.dart';

class FeaturedPlants extends StatelessWidget {
  const FeaturedPlants({
    super.key,
    required this.size,
  });

  final Size size;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            FeaturedPlantCard(
               size: size, 
            image: 'assets/images/bottom4.jpeg',
             press: (){},
             ),
              FeaturedPlantCard(
               size: size, 
            image: 'assets/images/bottom2.jpeg',
             press: (){},
             ),
               FeaturedPlantCard(
               size: size, 
            image: 'assets/images/bottom3.jpeg',
             press: (){},
             ),
               FeaturedPlantCard(
               size: size, 
            image: 'assets/images/bottom.jpg',
             press: (){},
             ),
               FeaturedPlantCard(
               size: size, 
            image: 'assets/images/bottom5.jpeg',
             press: (){},
             ),
          ],
        ),
      );
  }
}

class FeaturedPlantCard extends StatelessWidget {
  const FeaturedPlantCard({
    super.key,
     required this.image, 
     required this.press, 
     required Size size,
    
   
  });

  final String image;
  final Function press;

  @override
  Widget build(BuildContext context) {
    Size size= MediaQuery.of(context).size;
    return GestureDetector(
      onTap:()=> press,
      child: Container(
        margin: EdgeInsets.only(left: kDefaultPadding,
        bottom: kDefaultPadding/2,
        top: kDefaultPadding/2),
           width: size.width*0.8,
           height: 200,
           decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            image: DecorationImage(
              fit: BoxFit.cover,
              image: (AssetImage(image)
              )
              )
      
      
            
           ),
      ),
    );
  }
}

