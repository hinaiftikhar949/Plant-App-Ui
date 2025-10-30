import 'package:flutter/material.dart';
import 'package:plant_app/constants.dart';
import 'package:plant_app/screens/details/components/icon_card.dart';

class image_and_icon extends StatelessWidget {
  const image_and_icon({
    super.key,
    required this.size,
  });

  final Size size;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: kDefaultPadding*3),
      child: SizedBox(
        height: size.height*0.8,
        child: Row(
          children: [
            Expanded(
              child:Padding(
                padding: const EdgeInsets.symmetric(vertical: kDefaultPadding*3),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                      child: IconButton(
                         highlightColor:kPrimaryColor.withAlpha(90), 
                       padding: EdgeInsets.symmetric(horizontal: kDefaultPadding),
                       icon: Icon(Icons.arrow_back),
                       onPressed:(){
                          Navigator.pop(context);
                        },
                       ),
                    ),
                    Spacer(),
                    IconCard(icon: 'assets/icons/sun.svg'),
                    IconCard(icon: 'assets/icons/temp-hum.svg'),
                    IconCard(icon: 'assets/icons/water-level.svg'),
                    IconCard(icon: 'assets/icons/wind.svg')
                  ],
                ),
              )
               ),
               Container(
                   height: size.height*0.8,
                   width: size.width*0.75,
                   decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft:Radius.circular(63),
                      bottomLeft:Radius.circular(63)
                      ),
                      boxShadow: [BoxShadow(
                        offset: Offset(0, 10),
                        blurRadius: 60,
                        color: kPrimaryColor.withAlpha(90),
                      )
                      ],
                    image: DecorationImage(
                      
                      fit:BoxFit.cover,
                      alignment: Alignment.center,
                      image: AssetImage('assets/images/main2.png')
                      )
                      ),
               )
          ],
        ),
      ),
    );
  }
}

