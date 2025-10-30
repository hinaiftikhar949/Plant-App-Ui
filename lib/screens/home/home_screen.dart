import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plant_app/components/bottom_navbar.dart';
import 'package:plant_app/constants.dart';
import 'package:plant_app/screens/home/components/body.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar: buildAppBar(),
    body:SafeArea(
    child: Body()),
    bottomNavigationBar: BottomNavigation(),
      
       );
  }
    AppBar buildAppBar(){
      return AppBar(
        backgroundColor: kPrimaryColor,
         elevation: 0,
        leading: IconButton(
          onPressed: () {}, 
          icon: ColorFiltered(
           colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
           child: SvgPicture.asset("assets/icons/menu.svg"),
),
         
           ),
      );
      
    }
          
  }

