import 'package:bmi_calculetor/core/app_colors.dart';
import 'package:bmi_calculetor/presentetion/widgets/bmi_reference_table.dart';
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
  final _fromKey = GlobalKey<FormState>();

  double? _bmi;
  String _categroy = '';
  Color _categroyColor = AppColors.normal;

  void _calculate() {
    if (_fromKey.currentState!.validate()) return;

    final double heightFoot = double.parse(_heightController.text.toString());
    final double weightKg = double.parse(_weightController.text.toString());
    final double heightInc = 12 * heightFoot;
    final double heightMeter = 0.0254 * heightInc;

    final double bmi = weightKg / (heightMeter * heightMeter);

    final (categroy, categriyColor) = _classify(bmi);

    setState(() {
      _bmi = bmi;
      _categroy = categroy;
      _categroyColor = categriyColor;
    });
  }

  void onTapReset() {
    _heightController.clear();
    _weightController.clear();
    setState(() {
      _bmi = null;
      _categroy = '';
      _categroyColor = AppColors.normal;
    });
  }

  (String, Color) _classify(double bmi) {
    if (bmi < 18.5) return ('Underweight', AppColors.underweight);
    if (bmi < 25) return ('Normal weight', AppColors.normal);
    if (bmi < 30) return ('Over weight', AppColors.overweight);
    return ('Obese', AppColors.obese);
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _heightController.dispose();
    _weightController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('BMI Calculator'), centerTitle: true),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Form(
            key: _fromKey,
            child: Column(
              spacing: 16,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                InputCard(
                  heightController: _heightController,
                  weightController: _weightController,
                ),

                ElevatedButton(
                  onPressed: _calculate,
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                    foregroundColor: Colors.white,
                    backgroundColor: AppColors.primaryButton,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text('Calculate BMI'),
                ),

                if (_bmi != null) ...[
                  ResultCard(
                    bmi: _bmi!,
                    category: _categroy,
                    categoryColor: _categroyColor,
                  ),
                  TextButton(onPressed: onTapReset, child: Text('Reset')),
                ],

                BmiReferenceTable(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
