import 'package:bmi_calculetor/core/app_colors.dart';
import 'package:bmi_calculetor/presentetion/widgets/input_card.dart';
import 'package:bmi_calculetor/presentetion/widgets/result_card.dart';
import 'package:flutter/material.dart';

class BmiCalculatorScreen extends StatefulWidget {
  const BmiCalculatorScreen({super.key});



  @override
  State<BmiCalculatorScreen> createState() => _BmiCalculatorScreenState();
}

class _BmiCalculatorScreenState extends State<BmiCalculatorScreen> {

  final _heightController = TextEditingController();
  final _weightController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('BMI Calculator'),
        centerTitle: true,
      ),
      body: SafeArea(child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          spacing: 16,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            InputCard(heightController: _heightController, weightController: _weightController),

            ElevatedButton(onPressed: (){},
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              foregroundColor: Colors.white,
              backgroundColor: AppColors.primaryButton,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10)
              )
            ), child: Text('Calculate BMI',),
            ),
            ResultCard()
          ],
        ),
      )),
    );
  }
}
