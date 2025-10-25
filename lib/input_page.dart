import 'package:cal/calculator_brain.dart';
import 'package:cal/result_page.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'reuseableelements.dart';
import 'constants.dart';

int weight = 60;
int height = 163;
int age = 19;
enum Gender { male, female }

Gender selectedGender = Gender.male;

class InputPage extends StatefulWidget {
  @override
  State<InputPage> createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  @override
  Widget build(BuildContext context) {
       return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Row(
            children: [
              Expanded(
                child: ReuseableCard(
                  colour: selectedGender == Gender.male
                      ? kActiveCardColour
                      : kInactiveCardColour,
                  widget: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ReUseableIcon(
                        data: 'MALE',
                        icon: FontAwesomeIcons.mars,
                      )
                    ],
                  ),
                  press: () {
                    setState(() {
                      selectedGender = Gender.male;
                    });
                  },
                ),
              ),
              Expanded(
                child: ReuseableCard(
                    colour: selectedGender == Gender.female
                        ? kActiveCardColour
                        : kInactiveCardColour,
                    widget: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ReUseableIcon(
                          data: 'FEMALE',
                          icon: FontAwesomeIcons.venus,
                        )
                      ],
                    ),
                    press: () {
                      setState(() {
                        selectedGender = Gender.female;
                      });
                    }),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 6,
        ),
        Expanded(
          child: ReuseableCard(
            colour: kActiveCardColour,
            widget: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  'HEIGHT',
                  style: kLabelTextStyle,
                ),

                Flexible(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          height.toString(),
                          style: kNumberTextStyle,
                        ),
                      ),
                      Text(
                        'cm',
                        style: kLabelTextStyle,
                      )
                    ],
                  ),
                ),
                Flexible(
                  child: SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        inactiveTrackColor: Color(0xFF8D8E98),
                        activeTrackColor: Colors.white,
                        thumbColor: Color(0xFFEB1555),
                        overlayColor: Color(0x29EB1555),
                        thumbShape:
                        RoundSliderThumbShape(enabledThumbRadius: 15.0),
                        overlayShape:
                        RoundSliderOverlayShape(overlayRadius: 30.0),
                      ),
                      child: Slider(
                        value: height.toDouble(),
                        onChanged: (value) {
                          setState(() {
                            height = value.round();
                          });
                        },
                        min: 0,
                        max: 220,
                        divisions: 240,
                      )),
                )
              ],
            ),
          ),
        ),
        SizedBox(
          height: 6,
        ),
        Expanded(
          child: Row(
            children: [
              Expanded(
                child: ReuseableCard(
                  colour: kActiveCardColour,
                  widget:
                  //
                  // 3. MODIFIED: Added Flexible and FittedBox
                  //
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('WEIGHT', style: kLabelTextStyle),
                      Flexible(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            weight.toString(),
                            style: kNumberTextStyle,
                          ),
                        ),
                      ),
                      Flexible(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            RoundedRawMaterialButton(
                              icon: FontAwesomeIcons.minus,
                              onPress: () {
                                setState(() {
                                  --weight;
                                });
                              },
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            RoundedRawMaterialButton(
                              icon: FontAwesomeIcons.plus,
                              onPress: () {
                                setState(() {
                                  ++weight;
                                });
                              },
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
              Expanded(
                child: ReuseableCard(
                  colour: kActiveCardColour,
                  widget:
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Age', style: kLabelTextStyle),
                      Flexible(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            age.toString(),
                            style: kNumberTextStyle,
                          ),
                        ),
                      ),
                      Flexible(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            RoundedRawMaterialButton(
                              icon: FontAwesomeIcons.minus,
                              onPress: () {
                                setState(() {
                                  --age;
                                });
                              },
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            RoundedRawMaterialButton(
                              icon: FontAwesomeIcons.plus,
                              onPress: () {
                                setState(() {
                                  ++age;
                                });
                              },
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 6,
        ),
        GetBottomContainer(
          data: 'CALCULATE',
          onPress: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  CalculatorBrain clc =
                  CalculatorBrain(height: height, weight: weight);
                  return ResultPage(
                      resultData: clc.calculateBMI(),
                      resultText: clc.getResult(),
                      resultInterpretation: clc.getInterpretation());
                },
              ),
            );
          },
        ),
      ],
    );
  }
}