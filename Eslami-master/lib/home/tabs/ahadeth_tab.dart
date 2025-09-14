import 'package:carousel_slider/carousel_slider.dart';
import 'package:eslami/hadeth_etailes/hadeth_detailes.dart';
import 'package:eslami/model/hadeth_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AhadethTab extends StatefulWidget {

   AhadethTab({super.key});

  @override
  State<AhadethTab> createState() => _AhadethTabState();
}

class _AhadethTabState extends State<AhadethTab> {
  List<HadethModel> ahadeth =[];
  @override
  Widget build(BuildContext context) {
    loadHadethFie();
    return Column(
      children: [
        Expanded(
          child: CarouselSlider(
            options: CarouselOptions(height: double.infinity),
            items: ahadeth.map((hadeth) {
              return Builder(
                builder: (BuildContext context) {
                  return InkWell(
                    onTap: (){
                      Navigator.pushNamed(context, HadethDetailes.routeName,arguments: hadeth);
                    },
                    child: Container(
                      margin: EdgeInsets.symmetric(horizontal: 12),
                      child: Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          Image(image: AssetImage('assets/images/hadith_card.png'),width: double.infinity,
                            fit: BoxFit.fill,height: double.infinity,),
                          Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 30,right: 22,left: 22),
                                child: Text(hadeth.title,textAlign: TextAlign.center
                                  ,style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Color(0xff202020)),),
                              ),
                              Directionality(
                                textDirection:TextDirection.rtl,
                                child: Padding(
                                  padding: const EdgeInsets.only(top: 30,right: 22,left: 22),
                                  child: Text(hadeth.content.first,textAlign: TextAlign.center,overflow: TextOverflow.ellipsis,
                                    maxLines: 13, style: Theme.of(context).textTheme.bodySmall!
                                        .copyWith(color: Color(0xff202020),fontWeight: FontWeight.bold),),
                                ),
                              ),

                            ],
                          )
                        ],
                      ),
                    ),
                  );
                },
              );
            }).toList(),
          ),
        ),
        SizedBox(height: 16,)
      ],
    );
  }

  loadHadethFie()async{
    //String file = await rootBundle.loadString('assets/files/ahadeth.txt');
    //another answer
    rootBundle.loadString('assets/files/ahadeth.txt').then((file){
      List<String> Ahadeth =file.split('#');
      for(String data in Ahadeth){
        //String hadethOne = Ahadeth[0];
        List<String> lines =data.trim().split('\n');
        String hadethTitle = lines[0];
        lines.removeAt(0);
        List<String> content = lines;
        HadethModel hadethModel=HadethModel(
          content: content,
          title:hadethTitle,
        );
        ahadeth.add(hadethModel);
      }
      setState(() {});
    }).catchError((error){
      print(error.toString());
    });

  }
}
