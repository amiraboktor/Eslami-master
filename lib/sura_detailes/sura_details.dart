import 'package:eslami/model/sura_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class SuraDetails extends StatefulWidget {
  static const String routeName='SuraDetails';
   SuraDetails({super.key});

  @override
  State<SuraDetails> createState() => _SuraDetailsState();
}

class _SuraDetailsState extends State<SuraDetails> {
 List<String> verses=[];

  @override
  Widget build(BuildContext context) {
    var model= ModalRoute.of(context)?.settings .arguments as SuraModel;
    if(verses.isEmpty){
      loadSuraFile(model.index+1);
    }
    return Scaffold(
      backgroundColor: Color(0xff202020),
      appBar: AppBar(
        title: Text(model.nameEn),
      ),
      body:Stack(
        alignment: Alignment.topCenter,
        children: [
          Image(image: AssetImage('assets/images/sura_details.PNG'),width: double.infinity,fit: BoxFit.fill,),
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 16,bottom: 42),
                child: Text(model.nameAr,style:Theme.of(context).textTheme.titleLarge,),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: ListView.separated(
                    separatorBuilder: (context,index)=>SizedBox(height: 8,),
                    itemBuilder: (context,index){
                    return Container(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Theme.of(context).primaryColor,
                        )
                      ),
                      child: Directionality(
                        textDirection: TextDirection.rtl,
                        child: Text.rich(
                          textAlign: TextAlign.center,
                            TextSpan(
                            children: [
                              TextSpan(text: "${verses[index]}",
                              style:Theme.of(context).textTheme.bodyMedium,),
                              TextSpan(text: "(${index+1})",
                              style:Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.white)),

                        ])),
                      ),
                    );
                  },
                  itemCount: verses.length,),
                ),
              ),
              SizedBox(height: 70,)
            ],
          ),


        ],
      ),
    );
  }

  loadSuraFile(int index)async{
    String file = await rootBundle.loadString('assets/files/$index.txt');
    List <String> lines= file.split('\n');
    verses=lines;
    setState(() {

    });
  }
}

