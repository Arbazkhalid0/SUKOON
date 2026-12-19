import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import 'home_screen.dart';
import '../prayer/prayer_screen.dart';
import '../azkar/azkar_screen.dart';
import '../settings/settings_screen.dart';

class HomeShell extends StatefulWidget { const HomeShell({super.key}); @override State<HomeShell> createState()=>_HomeShellState(); }
class _HomeShellState extends State<HomeShell>{ int index=0;
 final pages=const [HomeScreen(),PrayerScreen(),AzkarScreen(),SettingsScreen()];
 @override Widget build(BuildContext context)=>Scaffold(body:SafeArea(child:IndexedStack(index:index,children:pages)),bottomNavigationBar:Container(decoration:BoxDecoration(color:AppColors.ink,border:Border(top:BorderSide(color:AppColors.white.withOpacity(.08)))),child:NavigationBar(height:70,backgroundColor:AppColors.ink,indicatorColor:AppColors.violet.withOpacity(.25),selectedIndex:index,onDestinationSelected:(v)=>setState(()=>index=v),destinations:const [NavigationDestination(icon:Icon(Icons.home_outlined),selectedIcon:Icon(Icons.home),label:'Home'),NavigationDestination(icon:Icon(Icons.account_balance_outlined),selectedIcon:Icon(Icons.mosque),label:'Prayer'),NavigationDestination(icon:Icon(Icons.auto_awesome_outlined),selectedIcon:Icon(Icons.auto_awesome),label:'Dua'),NavigationDestination(icon:Icon(Icons.grid_view_rounded),selectedIcon:Icon(Icons.grid_view),label:'More')])));
}
