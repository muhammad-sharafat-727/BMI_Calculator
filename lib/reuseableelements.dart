import 'package:flutter/material.dart';
import 'constants.dart';

class ReuseableCard extends StatelessWidget {
  ReuseableCard({required this.widget, required this.colour, this.press});
  final Widget widget;
  final Color colour;
  final Function()? press;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: press,
      child: Container(
        child: widget,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.0),
          color: colour,
        ),
        margin: EdgeInsets.all(16),
      ),
    );
  }
}

class ReUseableIcon extends StatelessWidget {
  ReUseableIcon({required this.data, required this.icon});
  final IconData icon;
  final String data;

  @override
  Widget build(BuildContext context) {
    //
    // MODIFIED: Wrapped the Column in a FittedBox
    //
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 80,
            color: Colors.white,
          ),
          SizedBox(
            height: 15.0,
          ),
          Text(
            data,
            style: kLabelTextStyle,
          )
        ],
      ),
    );
  }
}

class RoundedRawMaterialButton extends StatelessWidget {
  RoundedRawMaterialButton({required this.icon, required this.onPress});
  final Function() onPress;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return RawMaterialButton(
      onPressed: onPress,
      shape: CircleBorder(),
      constraints: BoxConstraints.tightFor(
        width: 56.0,
        height: 56.0,
      ),
      fillColor: Color(0xFF4C4F5E),
      child: Icon(
        icon,
        color: Colors.white,
      ),
    );
  }
}

class GetBottomContainer extends StatelessWidget {
  const GetBottomContainer(
      {super.key, required this.onPress, required this.data});
  final Function() onPress;
  final String data;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: kBottomContainerHeight,
      color: kBottomContainerColour,
      alignment: Alignment.center,
      child: GestureDetector(
          onTap: onPress,
          child: Text(
            data,
            style: kLargeButtonTextStyle,
          )),
    );
  }
}