import 'package:eslami/home/tabs/quran_tab/quran_tab.dart';
import 'package:eslami/model/sura_model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SuraNameHorzintal extends StatelessWidget {
  SuraModel model;
   SuraNameHorzintal({required this.model,super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xffE2BE7F),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 12,left: 17),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Text(model.nameEn,style:GoogleFonts.elMessiri(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),),
              Text(model.nameAr,style:GoogleFonts.elMessiri(
                    fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),),
                SizedBox(height: 16,),
                Text('${model.versesNum} Verses  ',style:GoogleFonts.elMessiri(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),),
            ],),
          ),
          Column(children: [
            Padding(
              padding: const EdgeInsets.all(6.0),
              child: Image(image: AssetImage('assets/images/sura_item.png')),
            )
          ],),

        ],
      ),
    );
  }
}
