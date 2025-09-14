import 'package:eslami/home/tabs/ahadeth_tab.dart';
import 'package:eslami/home/tabs/radio_tab.dart';
import 'package:eslami/home/tabs/sebha_tab.dart';
import 'package:eslami/home/tabs/time_tab.dart';
import 'package:flutter/material.dart';

import 'tabs/quran_tab/quran_tab.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName='Home';
   HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
int selectedIndex =0;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image:DecorationImage(image: AssetImage('assets/images/${getBackgroundName(selectedIndex)}.png'),fit: BoxFit.fill),
      ),
      child: Scaffold(
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: (value){
            selectedIndex=value;
            setState(() {
            });
          },
            items: [
              BottomNavigationBarItem(icon:selectedIndex==0 ? Container(
            padding: EdgeInsets.symmetric(vertical: 6,horizontal: 20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(66),
              color: Color(0x99202020),
            ),
              child: Image(image: AssetImage('assets/icons/icon_1.png'),)) : Image(image: AssetImage('assets/icons/icon_1.png'),),label: 'Quran',),
              BottomNavigationBarItem(icon:selectedIndex==1 ? Container(
                  padding: EdgeInsets.symmetric(vertical: 6,horizontal: 20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(66),
                    color: Color(0x99202020),
                  ),
                  child: Image(image: AssetImage('assets/icons/icon_2.png'),)) : Image(image: AssetImage('assets/icons/icon_2.png')),label: 'Hadith'),
              BottomNavigationBarItem(icon:selectedIndex==2 ? Container(
                  padding: EdgeInsets.symmetric(vertical: 6,horizontal: 20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(66),
                    color: Color(0x99202020),
                  ),
                  child: Image(image: AssetImage('assets/icons/icon_3.png'),)) : Image(image: AssetImage('assets/icons/icon_3.png')),label: 'Sebha'),
              BottomNavigationBarItem(icon:selectedIndex==3 ? Container(
                  padding: EdgeInsets.symmetric(vertical: 6,horizontal: 20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(66),
                    color: Color(0x99202020),
                  ),
                  child: Image(image: AssetImage('assets/icons/icon_4.png'),)) : Image(image: AssetImage('assets/icons/icon_4.png')),label: 'Radio'),
              BottomNavigationBarItem(icon:selectedIndex==4 ? Container(
                  padding: EdgeInsets.symmetric(vertical: 6,horizontal: 20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(66),
                    color: Color(0x99202020),
                  ),
                  child: Image(image: AssetImage('assets/icons/icon_5.png'),)) : Image(image: AssetImage('assets/icons/icon_5.png')),label: 'Time'),

        ]),

        body: Center(
          child: Column(
            children: [
              Image(image: AssetImage('assets/images/islami.png')),
              Expanded(child: tabs[selectedIndex]),
            ],
          ),
        ),


      ),
    );
  }
  List<Widget>tabs=[
    QuranTab(),
    AhadethTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab(),
  ];
  String getBackgroundName(int index){
    switch(index){
      case 0: return "background";
      case 1: return "hadith";
      case 2: return "sebha";
      case 3: return "radio";
      default:
      return "background";
    }
  }
}
