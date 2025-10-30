import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:plant_app/constants.dart';

class BottomNavigation extends StatelessWidget {
  const BottomNavigation({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
      left:kDefaultPadding*2,
      right:kDefaultPadding*2,
      bottom: kDefaultPadding),
      height: 80,
      decoration: BoxDecoration(
      color: Colors.white,
      boxShadow:[BoxShadow(offset: Offset(0, -10),
      blurRadius: 35,
      color: kPrimaryColor.withAlpha(60)
      ),
    ],
      ),
      child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      IconButton(
        highlightColor:kPrimaryColor.withAlpha(90),
       icon:SvgPicture.asset('assets/icons/flower.svg',
        colorFilter: ColorFilter.mode(kPrimaryColor,BlendMode.srcIn)),
       onPressed:(){},
       ),
       IconButton(
       highlightColor:kPrimaryColor.withAlpha(90),
       icon:SvgPicture.asset('assets/icons/heart.svg',
        width: 24,
        height: 24,
        colorFilter: ColorFilter.mode(kPrimaryColor,BlendMode.srcIn)
        ),
       onPressed:(){},
       ),
       IconButton(
        highlightColor:kPrimaryColor.withAlpha(90),
       icon:SvgPicture.asset('assets/icons/user-icon.svg',
        width: 24,
        height: 24,
        colorFilter: ColorFilter.mode(kPrimaryColor,BlendMode.srcIn)
        ),
       onPressed:(){},
       )
    ],
      ),
     );
  }
}
