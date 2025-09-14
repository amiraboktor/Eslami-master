import 'package:eslami/model/sura_model.dart';
import 'package:eslami/sura_detailes/sura_details.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'sura_name_horzintal.dart';
import 'sura_name_item.dart';

class QuranTab extends StatefulWidget {
   QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
   var searchController = TextEditingController();

   @override
  void initState() {
    // TODO: implement initState
    super.initState();
   searchController.addListener(onSearch) ;
  }
  onSearch(){
     SuraModel.searchResult.clear();
     String text =searchController.text;
     if(text.isNotEmpty){
       for(String data in SuraModel.suraNameEnglish){
         if(data.toLowerCase().contains(text.toLowerCase() )){
           SuraModel.searchResult.add(data);
         }
       }
     }
     setState(() {
        
     });
  }
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ()=>FocusScope.of(context).unfocus(),
      highlightColor: Colors.transparent,
      hoverColor: Colors.transparent,
      focusColor: Colors.transparent,
      splashColor: Colors.transparent,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(

          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _searchItem(),
            SizedBox(height: 16,),
            if(SuraModel.searchResult.isEmpty&&searchController.text.isEmpty) ...[_suraNamesHorizontalList()],
            _suraNamesVerticalList()
          ],
        ),
      ),
    );
  }
  Widget _searchItem(){
     return TextField(
       controller: searchController,
       style:GoogleFonts.elMessiri(
         fontSize: 20,
         fontWeight: FontWeight.bold,
         color: Colors.white,
       ) ,
       cursorWidth: 3,
       cursorColor: Color(0xffE2BE7F),
       decoration: InputDecoration(
         labelText: 'Sura Name',
         labelStyle: GoogleFonts.elMessiri(
           fontSize: 16,
           fontWeight: FontWeight.bold,
           color: Colors.white,
         ),
         prefixIcon: Image(image: AssetImage('assets/icons/icon_1.png'),color: Color(0xffE2BE7F)),
         enabledBorder: OutlineInputBorder(
           borderRadius: BorderRadius.circular(10),
           borderSide: BorderSide(color: Color(0xffE2BE7F),width: 2),
         ),
         focusedBorder: OutlineInputBorder(
           borderRadius: BorderRadius.circular(10),
           borderSide: BorderSide(color: Color(0xffE2BE7F),width: 2),
         ),


       ),

     );
  }
  Widget _suraNamesVerticalList(){
     return Expanded(child: Column(
       crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Suras List ',style:GoogleFonts.elMessiri(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ) ,),
        Expanded(
          child: ListView.separated(
            separatorBuilder: (context,index)=> Divider(
              color:Colors.white,
              endIndent: 40,
              indent: 40,
            ),
            itemBuilder: (context,index){
              return InkWell(
                onTap: (){
                  Navigator.pushNamed(context, SuraDetails.routeName,arguments: SuraModel.getSuraModel(index));

                },
                child: SuraNameItem(
                   model: searchController.text.isNotEmpty?
                   SuraModel.getSelectedSuraModel(index):
                   SuraModel.getSuraModel(index),),
              );
            }
            ,itemCount: searchController.text.isNotEmpty?
              SuraModel.searchResult.length:
              SuraModel.length,),
        )
      ],
     ),);
  }
  Widget _suraNamesHorizontalList(){
     return Expanded(child: Column(
       crossAxisAlignment: CrossAxisAlignment.start,
       children: [
         Text('Most Recently ',style:GoogleFonts.elMessiri(
           fontSize: 16,
           fontWeight: FontWeight.bold,
           color: Colors.white,

         ) ,),
         SizedBox(height: 10,),
         Container(
           height: 150,
           child: ListView.separated(
             separatorBuilder: (context,index)=>SizedBox(width: 10,),
             scrollDirection: Axis.horizontal,
             itemBuilder: (context,index){
               return SuraNameHorzintal(
                model: SuraModel.getSuraModel(index),);
             }
             ,itemCount: SuraModel.length,),
         ),
       ],
     ),);
  }
}
