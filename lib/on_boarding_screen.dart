import 'package:eslami/cashe/cashe_helper.dart';
import 'package:eslami/home/home.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:introduction_screen/introduction_screen.dart';

class OnBoardingScreen extends StatelessWidget {
  static const String routeName="OnBoardingScreen";

  OnBoardingScreen({super.key});
  Widget _buildImage(String assetName, [double width = 280]) {
    return Image.asset('assets/images/$assetName', width: width);
  }

  @override
  Widget build(BuildContext context) {
    var bodyStyle = GoogleFonts.elMessiri(fontSize: 16.0,color: Theme.of(context).primaryColor,);
     var pageDecoration = PageDecoration(
      titleTextStyle: TextStyle(fontSize: 24.0, fontWeight: FontWeight.w700,color: Theme.of(context).primaryColor,),
      bodyTextStyle: bodyStyle,
      pageColor: Color(0xff202020),
      imagePadding: EdgeInsets.zero,
       imageFlex: 3,
     );

    return IntroductionScreen(
      globalBackgroundColor: Color(0xff202020),
      showDoneButton: true,
      globalHeader: Image(image: AssetImage('assets/images/islami.png')),
      done: Text('Finish',style: TextStyle(color: Theme.of(context).primaryColor,),),
      showBackButton: true,
      back:Text('Back',style: TextStyle(color: Theme.of(context).primaryColor,),) ,
      onDone: (){
        CashHelper.saveEligibility();
        Navigator.pushReplacementNamed(context, HomeScreen.routeName);
      },
      dotsFlex: 3,

      dotsDecorator: DotsDecorator(
        color: Color(0xff707070),
        activeColor: Theme.of(context).primaryColor,

      ),
      showNextButton: true,
      next: Text('Next',style: TextStyle(color: Theme.of(context).primaryColor,),),
      pages: [
        PageViewModel(
          title: "Welcome To Islmi App",
          body:'',
          image: _buildImage('onboarding_1.png'),
          decoration: pageDecoration,
        ),
        PageViewModel(
        title: "Welcome To Islami",
        body:'We Are Very Excited To Have You In Our Community',
        image: _buildImage('onboarding_2.png'),
          decoration: pageDecoration,
        ),
        PageViewModel(
         title: "Reading the Quran",
         body:'Read, and your Lord is the Most Generous',
         image: _buildImage('onboarding_3.png'),
           decoration: pageDecoration,
         ),
        PageViewModel(
           title: "Bearish",
           body:'Praise the name of your Lord, the Most High',
            image: _buildImage('onboarding_4.png'),
              decoration: pageDecoration,
            ),
        PageViewModel(

          title: "Holy Quran Radio",
           body:'You can listen to the Holy Quran Radio through the application for free and easily',
            image: _buildImage('onboarding_5.png'),
              decoration: pageDecoration,

            ),

      ],

    );
  }
}


