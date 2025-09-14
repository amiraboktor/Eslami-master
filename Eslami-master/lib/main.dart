import 'package:eslami/cashe/cashe_helper.dart';
import 'package:eslami/theme/my_theme_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'hadeth_etailes/hadeth_detailes.dart';
import 'home/home.dart';
import 'on_boarding_screen.dart';
import 'sura_detailes/sura_details.dart';

void main()async{
  WidgetsFlutterBinding.ensureInitialized();
  await CashHelper.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  ScreenUtilInit(
      designSize: const Size(430, 932),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp(
        theme: MyThemeData.lightTheme,
        darkTheme: MyThemeData.darkTheme,
        themeMode: ThemeMode.light,
        debugShowCheckedModeBanner: false,
        initialRoute:CashHelper.getEligibility()==true
            ? HomeScreen.routeName
            :OnBoardingScreen.routeName ,
        routes: {
          OnBoardingScreen.routeName: (context) => OnBoardingScreen(),
          HomeScreen.routeName: (context) => HomeScreen(),
          SuraDetails.routeName: (context) => SuraDetails(),
          HadethDetailes.routeName: (context) =>  HadethDetailes(),


        },

      ),
    );
  }
}
