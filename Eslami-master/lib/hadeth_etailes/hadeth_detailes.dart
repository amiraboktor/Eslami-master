import 'package:eslami/model/hadeth_model.dart';
import 'package:flutter/material.dart';

class HadethDetailes extends StatelessWidget {
  static const String routeName ='HadethDetailes';
  const HadethDetailes({super.key});

  @override
  Widget build(BuildContext context) {
    var model =ModalRoute.of(context)?.settings.arguments as HadethModel;
    return Scaffold(
      backgroundColor: Color(0xff202020),
      appBar: AppBar(
        title: Text(model.title),
      ),
      body:Stack(
        alignment: Alignment.topCenter,
        children: [
          Image(image: AssetImage('assets/images/sura_details.PNG'),width: double.infinity,fit: BoxFit.fill,),
          Column(
            children: [

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(right:  20,left: 20,top: 90),
                  child: ListView.separated(
                    separatorBuilder: (context,index)=>SizedBox(height: 8,),
                    itemBuilder: (context,index){
                      return Container(
                        padding: EdgeInsets.symmetric(vertical: 8),
                        // decoration: BoxDecoration(
                        //     borderRadius: BorderRadius.circular(16),
                        //     border: Border.all(
                        //       color: Theme.of(context).primaryColor,
                        //     )
                        // ),
                        child: Directionality(
                          textDirection: TextDirection.rtl,
                          child: Text.rich(
                              textAlign: TextAlign.center,
                              TextSpan(
                                  children: [
                                    TextSpan(text: "${model.content[index]}",
                                      style:Theme.of(context).textTheme.bodyMedium,),

                                  ])),
                        ),
                      );
                    },
                    itemCount: model.content.length,),
                ),
              ),
              SizedBox(height: 70,)
            ],
          ),


        ],
      ),
    );
  }
}
