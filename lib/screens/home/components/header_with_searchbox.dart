
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plant_app/constants.dart';

class HeaderWithSearchBox extends StatelessWidget {
  const HeaderWithSearchBox({
    super.key,
    required this.size,
  });

  final Size size;

  @override
  Widget build(BuildContext context) {
    return Column(
        children: [
            SizedBox(
                //cover 20% of total height
               height:size.height*0.2,
               child: Stack(
                children: [
                    Container(
                      padding: EdgeInsets.only(
                        left: kDefaultPadding,
                        right: kDefaultPadding,
                        bottom: 36+ kDefaultPadding,
                      ),
                        height: size.height *0.2-27,
                        decoration: BoxDecoration(color:kPrimaryColor,
                        borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(36),
                            bottomRight: Radius.circular(36),
                        )
                        ),
                        child: Row(
                          children: [
                           Text("PlantNetic",
                            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold
                            ),
                            ),
                            Spacer(),
                            
                               Image.asset('assets/images/logo.png',
                              
                               width: 50,
                               height: 50,
                              
                               ),
                            
                          ],
                        ),
                    ),
                    Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                        alignment:Alignment.center, 
                        margin: EdgeInsets.symmetric(horizontal: kDefaultPadding),
                        padding: EdgeInsets.symmetric(horizontal: kDefaultPadding),
                        height:     54,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow:[BoxShadow(
                                offset: Offset(0,10),
                                blurRadius: 50,
                                color: kPrimaryColor.withAlpha(51),
                                ),
                         ], 
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextField(
                                onChanged: (value){},
                                  decoration: InputDecoration(
                                      hintText:"Search",
                                      hintStyle: TextStyle(color:kPrimaryColor.withAlpha(255*0.5.round()
                                      ),
                                      ),
                                      enabledBorder:InputBorder.none,
                                      focusedBorder: InputBorder.none,  
                                      
                                  ),
                              
                              ),
                            ),
                            SvgPicture.asset("assets/icons/search.svg",
                            width: 24,
                            height: 24,
                            colorFilter: ColorFilter.mode(
                           kPrimaryColor,
                             BlendMode.srcIn,
                              ),
                            ),
                          ],
                        ),
                    ))
    
                ],
               ), 
            )
        ],
    );
  }
}