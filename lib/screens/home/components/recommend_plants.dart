import 'package:flutter/material.dart';
import 'package:plant_app/constants.dart';
import 'package:plant_app/screens/details/details_screen.dart';

class RecommendPlants extends StatelessWidget {
  const RecommendPlants({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          RecommendCard(
           country: 'Pakistan', 
           title: 'Samantha', 
           image: 'assets/images/image1.jpeg',
           price: 488,
           press: (){ 
          Navigator.push(
                  context,
                  MaterialPageRoute(
                  builder:(context)=>DetailsScreen(),
                ),
                 );
                 },
            ),
           
          RecommendCard(
           country: 'Pakistan', 
           title: 'Monstera', 
           image: 'assets/images/image2.jpeg',
           price: 488,
           press: (){
            Navigator.push(
                  context,
                  MaterialPageRoute(
                  builder:(context)=>DetailsScreen(),
                ),
                 );
           },
            ),
           RecommendCard(
            country: 'Pakistan', 
            title: 'Monstera', 
            image: 'assets/images/image3.jpeg',
            price: 488,
            press: (){Navigator.push(
                  context,
                  MaterialPageRoute(
                  builder:(context)=>DetailsScreen(),
                ),
                 );
                 },
             ),
           RecommendCard(
            country: 'Pakistan', 
            title: 'Monstera', 
            image: 'assets/images/image4.jpeg',
            price: 500,
            press: (){Navigator.push(
                  context,
                  MaterialPageRoute(
                  builder:(context)=>DetailsScreen(),
                ),
                 );
                 },
             ),
            RecommendCard(
             country: 'Pakistan', 
             title: 'Monstera',
             image: 'assets/images/image5.png',
             price: 488,
             press: (){Navigator.push(
                  context,
                  MaterialPageRoute(
                  builder:(context)=>DetailsScreen(),
                ),
                 );
                 },
              ),
              
             
        ],
      ),
    );
  }
}

class RecommendCard extends StatelessWidget {
  const RecommendCard({
    super.key,

    required this.country,
    required this.title,
    required this.image,
    required this.press,
    required this.price,
  });

  final String image, title, country;
  final int price;
  final Function press;

  @override
  Widget build(BuildContext context) {
     Size size= MediaQuery.of(context).size;
    return Container(
      margin: EdgeInsets.only(
        left: kDefaultPadding,
        right: kDefaultPadding/2,
        bottom: kDefaultPadding*2.5,
        
      ),
    width: size.width * 0.4,
     
      child: Column(
        children: [
          Image.asset(
            image,
            fit: BoxFit.cover,
            ),
          GestureDetector(
            onTap:()=>press(),
            child: Container(
              
              padding: EdgeInsets.all(kDefaultPadding/2),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(10),
                bottomRight: Radius.circular(10),
                
                ),
                boxShadow:[
                  BoxShadow(
                    offset: Offset(0, 10),
                    blurRadius: 50,
                    color:kPrimaryColor.withAlpha(59),
                  )
                ]
              ),
              child: Row(
                children: [
                  RichText(
                    text:TextSpan(
                      children: [
                        TextSpan(
                         text: "${title.toUpperCase()}\n",
                         
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: kPrimaryColor,
                    fontWeight: FontWeight.bold,
                
                  ),
                 ),
                  TextSpan(
                  text:country.toUpperCase(),
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: kPrimaryColor.withAlpha(128),
                 ),
             ),
           ],
         ),         
     ),
                Spacer(),
                Text("\$$price",
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: kPrimaryColor
                ),
                ),
                
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

