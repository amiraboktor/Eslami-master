import 'package:eslami/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab ({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  double turn=0;
  List<String> azkar=["سبحان الله","ٱلْحَمْدُ لِلَّهِ","لا إله إلا الله","الله أكبر"];
  int counter=0;
  int index=0;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Text('سَبِّحِ اسْمَ رَبِّكَ الأعلى ',style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.white,fontSize: 36)),
          SizedBox(height: 16.h,),
          Stack(alignment: Alignment.topCenter,
            children: [
              Image(image: AssetImage("assets/images/sebha2.png"),width: 85.w,height: 95.h,),
              Stack(
                alignment: Alignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 55),
                    child: AnimatedRotation(
                      turns: turn,
                      duration: Duration(microseconds: 500),
                      child: GestureDetector(
                        onTap: (){
                          turn+=1/36;
                          counter++;
                          if(counter==30){
                            index++;
                            counter=0;
                            if(index==azkar.length){
                             index=0;
                            }
                          }
                          setState(() {

                          });},
                          child: Image(image: AssetImage("assets/images/sebhabody.png"),width: 379.w,height: 381.h,)),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 50),
                    child: Column(
                      children: [
                        Text(azkar[index],style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.white,fontSize: 36)),
                        Text("$counter",style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.white,fontSize: 36)),

                      ],
                    ),
                  ),

                ],
              ),



            ],),

        ],
      ),
    );
  }
}