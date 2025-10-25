import 'package:flutter/material.dart';
import 'input_page.dart';
import 'constants.dart';

void main()
{
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        appBarTheme:AppBarTheme(
          backgroundColor: Colors.black,
        )
      ),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          title: Text(kTitleText,style: kTitleStyle,),
          centerTitle: true,
        ),
        body: InputPage()
      ),
    );
  }
}
