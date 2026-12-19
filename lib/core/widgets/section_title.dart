import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
class SectionTitle extends StatelessWidget {
 final String title; final String? action;
 const SectionTitle(this.title,{super.key,this.action});
 @override Widget build(BuildContext context)=>Row(children:[Expanded(child:Text(title,style:const TextStyle(fontSize:18,fontWeight:FontWeight.w800,color:AppColors.white))),if(action!=null)Text(action!,style:const TextStyle(color:AppColors.lime,fontSize:12,fontWeight:FontWeight.w700))]);
}
