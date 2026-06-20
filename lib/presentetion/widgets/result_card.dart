import 'package:bmi_calculetor/core/app_colors.dart';
import 'package:bmi_calculetor/presentetion/widgets/bmi_reference_table.dart';
import 'package:flutter/material.dart';
import 'package:gauge_indicator/gauge_indicator.dart';

class ResultCard extends StatelessWidget {
  const ResultCard({super.key, required this.bmi, required this.category, required this.categoryColor});

  final double bmi;
  final String category;
  final Color categoryColor;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Column(
        children: [
          Text(
            'Your BMI ',
            style: TextStyle(fontSize: 18, color: Colors.grey.shade800),
          ),
          SizedBox(height: 8),
          Text(
            bmi.toStringAsFixed(1),
            style: TextStyle(
              fontSize: 45,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade800,
            ),
          ),
          const SizedBox(height: 8),

          Container(
            padding: EdgeInsets.symmetric(vertical: 6, horizontal: 16),
            decoration: BoxDecoration(
              color: categoryColor.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              category,
              style: TextStyle(fontSize: 18, color: AppColors.normal),
            ),
          ),
          const SizedBox(height: 12),
          _BmiGauge(bmi: 20),

          

        ],
      ),
    );
  }
}

// working here gauge_indicator.....

class _BmiGauge extends StatelessWidget {
  const _BmiGauge({super.key, required this.bmi});

  final double bmi;

  @override
  Widget build(BuildContext context) {
    return AnimatedRadialGauge(
      duration: Duration(milliseconds: 800),
      curve: Curves.elasticOut,
      radius: 100,
      value: bmi.clamp(10, 40),
      axis: GaugeAxis(
        min: 10,
        max: 40,
        sweepDegrees: 180,
        style: GaugeAxisStyle(
          thickness: 12,
          background: Colors.white,
          zoneSpacing: 3,
          blendColors: false,
        ),
        pointer: GaugePointer.needle(
          width: 15,
          height: 70,
          color: Colors.black87,
          borderRadius: 8,
        ),
        progressBar: GaugeProgressBar.rounded(color: Colors.transparent),
        zones: [
          GaugeZone(from: 10, to: 18.5, color: AppColors.underweight),
          GaugeZone(from: 18.5, to: 25, color: AppColors.normal),
          GaugeZone(from: 25, to: 30, color: AppColors.overweight),
          GaugeZone(from: 30, to: 40, color: AppColors.obese),
        ]
      ),
    );
  }
}
