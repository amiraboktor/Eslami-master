import 'package:eslami/model/sura_model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class SuraNameItem extends StatelessWidget {
  SuraModel model;
  SuraNameItem({required this.model,super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
          Container(
            height: 50,
              child: const Image(image: AssetImage('assets/icons/image_num.png'))),
          Text("${model.index+1}",style:GoogleFonts.elMessiri(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),),
        ], ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Text(model.nameEn,style:GoogleFonts.elMessiri(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ) ,),
              Text('${model.versesNum} Verses',style:GoogleFonts.elMessiri(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ) ,),
            ],),),),
      Text(model.nameAr,style:GoogleFonts.elMessiri(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      ),
    ],);
  }

}
