import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
class MotifBackground extends StatelessWidget {
 final Widget child; const MotifBackground({super.key,required this.child});
 @override Widget build(BuildContext context)=>Stack(children:[Positioned(top:-90,right:-80,child:Container(width:260,height:260,decoration:BoxDecoration(shape:BoxShape.circle,color:AppColors.violet.withOpacity(.12)))),Positioned(top:80,left:-120,child:Container(width:220,height:220,decoration:BoxDecoration(shape:BoxShape.circle,border:Border.all(color:AppColors.purpleLight.withOpacity(.08),width:2)))),child]);
}
