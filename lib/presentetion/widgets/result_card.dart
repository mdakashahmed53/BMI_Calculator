import 'package:bmi_calculetor/core/app_colors.dart';
import 'package:flutter/material.dart';

class ResultCard extends StatelessWidget {
  const ResultCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Column(
        children: [
          Text('Your BMI ', style: TextStyle(
            fontSize: 18,
            color: Colors.grey.shade800
          ),),
          SizedBox(height: 8,),
           Text('20 ', style: TextStyle(
            fontSize: 45,
            fontWeight: FontWeight.bold,
            color: Colors.grey.shade800
          ),),
          const SizedBox(height: 8,),

          Container(
            padding: EdgeInsets.symmetric(vertical: 6,horizontal: 16),
            decoration: BoxDecoration(
              color: AppColors.normal.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20)
            ),
            child: Text('Normal', style: TextStyle(
              fontSize: 18,
              color: AppColors.normal
            ),),
          ),
          const SizedBox(height: 12,)
        ],
      ),
    );
  }
}


// working here gauge_indicator.....
