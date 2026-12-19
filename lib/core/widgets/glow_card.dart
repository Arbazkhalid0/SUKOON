import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
class GlowCard extends StatelessWidget {
 final Widget child; final EdgeInsets padding; final Color? tint;
 const GlowCard({super.key, required this.child, this.padding=const EdgeInsets.all(18), this.tint});
 @override Widget build(BuildContext context)=>Container(
  padding: padding, decoration: BoxDecoration(
   borderRadius: BorderRadius.circular(24),
   gradient: LinearGradient(begin: Alignment.topLeft,end: Alignment.bottomRight,colors:[tint??AppColors.panel,AppColors.ink]),
   border: Border.all(color: AppColors.white.withOpacity(.09)),
   boxShadow:[BoxShadow(color:AppColors.violet.withOpacity(.13),blurRadius:24,offset:const Offset(0,8))]), child:child);
}
