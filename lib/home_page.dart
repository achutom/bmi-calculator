import 'reusable_card.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'icon_card.dart';

const bottomContainerHeight = 65.0;
const iconSize = 80.0;
const textColour = Color(0XFF8D8E98);
const layoutTappedColor = Color(0xFF1D1E33);
const defaultLayoutColor = Color(0XFF111328);
const bottomContainerColor = Color(0XFFEB1555);

enum Gender { male, female }

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Gender? selectedGender;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text(
            'BMI Calculator',
            style: TextStyle(
              color: Colors.white,
            ),
          ),
        ),
        body: Column(
          children: <Widget>[
            Row(
              children: [
                Expanded(
                  child: ReusableCard(
                    onPress: () {
                      setState(() {
                        selectedGender = Gender.male;
                      });
                    },
                    colour: selectedGender == Gender.male
                        ? layoutTappedColor
                        : defaultLayoutColor,
                    cardChild: const IconCard(
                      icon: FontAwesomeIcons.person,
                      text: 'MALE',
                    ),
                  ),
                ),
                Expanded(
                  child: ReusableCard(
                    onPress: () {
                      selectedGender = Gender.female;
                    },
                    colour: selectedGender == Gender.female
                        ? layoutTappedColor
                        : defaultLayoutColor,
                    cardChild: const IconCard(
                      icon: FontAwesomeIcons.personDress,
                      text: 'FEMALE',
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                    color: defaultLayoutColor,
                    borderRadius: BorderRadius.circular(15.0)),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: ReusableCard(
                    onPress: () {
                      print('pressed');
                    },
                    colour: defaultLayoutColor,
                    cardChild: const Text('add'),
                  ),
                ),
                Expanded(
                    child: ReusableCard(
                  onPress: () {
                    print('pressed');
                  },
                  colour: defaultLayoutColor,
                  cardChild: const Text('add'),
                )),
              ],
            ),
            Container(
              color: bottomContainerColor,
              margin: const EdgeInsets.only(top: 10.0),
              width: double.infinity,
              height: bottomContainerHeight,
            )
          ],
        ));
  }
}
