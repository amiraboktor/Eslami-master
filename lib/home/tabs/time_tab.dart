import 'package:carousel_slider/carousel_slider.dart';
import 'package:eslami/home/time_model.dart';
import 'package:flutter/material.dart';

class TimeTab extends StatelessWidget {
  TimeTab({super.key});

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                  decoration: BoxDecoration(
                    color: const Color(0xff856B3F),
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: const Image(
                      image: AssetImage('assets/images/time_frame.png'))),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      Text(
                        '16 Jul,',
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(color: const Color(0xffFFFFFF)),
                      ),
                      Text(
                        '2024',
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(color: const Color(0xffFFFFFF)),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Text('Pray Time',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(color: Colors.black26)),
                        Text('Tuesday',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(color: Colors.black54)),
                      ],
                    ),
                  ),
                  Column(
                    children: [
                      Text(
                        '09 Muh,',
                        textAlign: TextAlign.right,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: const Color(0xffFFFFFF),
                            ),
                      ),
                      Text(
                        '1446',
                        textAlign: TextAlign.right,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: const Color(0xffFFFFFF),
                            ),
                      ),
                    ],
                  ),
                ],
              ),
              Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: CarouselSlider(
                      options: CarouselOptions(
                        viewportFraction: 0.25,
                        enableInfiniteScroll: false,
                        enlargeCenterPage: true,
                        aspectRatio: 4 / 3,
                      ),
                      items: List.generate(5, (index) {
                        TimeModel item = TimeModel.getTimeModel(index);
                        return Stack(
                          alignment: Alignment.center,
                          children: [
                            Image(image: AssetImage('assets/images/container_list.png'),height: 100,fit: BoxFit.fill,),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(item.time,style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.white),),
                                Text(item.pray,style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.white)),
                                Text(item.aorm,style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.white))

                              ],)
                          ],
                        );
                      }),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                      Text('Next Pray - ',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: Colors.black26)),
                        Text(' 02:32',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: Colors.black)),
                      SizedBox(width: 50,),
                      Padding(
                        padding: const EdgeInsets.only(right:  20),
                        child: Image(image: AssetImage("assets/images/sound.png")),
                      )

                    ],),
                  )
                ],
              ),

            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 10,bottom: 10),
            child: Row(
              children: [
                Text(' Azkar',
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: Colors.white)),
              ],
            ),
          ),
          Container(
            height: 215,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
              Image(image: AssetImage("assets/images/rectangle1.png"),),
              Image(image: AssetImage("assets/images/rectangle2.png")),

            ],),
          )

        ],
      ),
    );
  }
}
