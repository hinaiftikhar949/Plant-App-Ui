import 'package:flutter/material.dart';
import 'package:plant_app/constants.dart';

class TitleWithMoreButton extends StatelessWidget {
  const TitleWithMoreButton({
    super.key,
     required this.title,
     this.press,
   
  });
    final String title;
    final VoidCallback? press;

  @override
  Widget build(BuildContext context) {
    return Padding(
     
      padding: EdgeInsets.symmetric(horizontal: kDefaultPadding),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
                 
        children: [
          TitleWithCustomeUnderline(text: title),
          Spacer(),
         TextButton(
           style: TextButton.styleFrom(
             backgroundColor: kPrimaryColor,
             padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
             minimumSize: Size(2, 2),
             shape: RoundedRectangleBorder(
               borderRadius:BorderRadius.circular(20),
               ),
                
               
           ),
          
          
           onPressed: press?? (){} ,
            child: Text("More",
         style: TextStyle(color:Colors.white),
         ),
           
           ),
        ],
      ),
    );
  }
}

class TitleWithCustomeUnderline extends StatelessWidget {
  const TitleWithCustomeUnderline({
    super.key, 
    required this.text,
  });
  final String text;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
     height: 32,
     child: Stack(
      
       children: [
         Padding(
           padding: const EdgeInsets.only(left:kDefaultPadding/4),
           child: Text(
           text,
           style: TextStyle(fontSize: 24,
           fontWeight: FontWeight.bold
           ),
           ),
         ),
         Positioned(
           bottom: 0,
           right: 0,
           left: 6,
           child: Container(
            
             height: 3,
             color: kPrimaryColor.withAlpha(77) ,
           ),
         )
       ],
     ),
    );
  }
}

