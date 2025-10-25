import 'package:flutter/material.dart';
import 'constants.dart';
import 'reuseableelements.dart';
import 'input_page.dart';

class ResultPage extends StatelessWidget {
  ResultPage({
    required this.resultData,
    required this.resultInterpretation,
    required this.resultText,
  });
  final String resultData;
  final String resultText;
  final String resultInterpretation;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
          appBarTheme: AppBarTheme(
            backgroundColor: Colors.black,
          )),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(
            title: Text(
              kTitleText,
              style: kTitleStyle,
            ),
            centerTitle: true,
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                  padding: EdgeInsets.all(15.0),
                  alignment: Alignment.bottomLeft,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      'Your Result',
                      style: kTitleTextStyle,
                    ),
                  )),
              Expanded(
                flex: 6,
                child: ReuseableCard(
                  colour: kActiveCardColour,
                  widget: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Flexible(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              selectedGender == Gender.male
                                  ? 'Your Gender:Male'
                                  : 'Your Gender:FeMale',
                              style: kResultTextStyle,
                            ),
                          ),
                        ),
                        Flexible(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              resultText,
                              style: kResultTextStyle,
                            ),
                          ),
                        ),
                        Flexible(
                          flex: 2, // Give the BMI number more space
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(resultData,
                                style:
                                kBMITextStyle.copyWith(color: Colors.white)),
                          ),
                        ),
                        Flexible(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8.0),
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                resultInterpretation,
                                style: kLabelTextStyle,
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              GetBottomContainer(
                data: 'Re-CALCULATE',
                onPress: () {
                  Navigator.pop(context);
                },
              ),
            ],
          )),
    );
  }
}