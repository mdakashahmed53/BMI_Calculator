import 'package:flutter/material.dart';

import '../../core/app_colors.dart';

class BmiReferenceTable extends StatelessWidget {
  const BmiReferenceTable({super.key});

  @override
  Widget build(BuildContext context) {

    const rows = [
      ('< 18.5', 'Underweight', AppColors.underweight),
      ('18.5 – 24.9', 'Normal weight', AppColors.normal),
      ('25 – 29.9', 'Overweight', AppColors.overweight),
      ('≥ 30', 'Obese', AppColors.obese),
    ];

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('BMI Categories', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),),
            const SizedBox(
              height: 12,
            ),

            ...rows.map((row)=>Padding(padding: const EdgeInsets.symmetric(vertical: 4), child: Row(
              children: [
                Container(
                  height: 12,
                  width: 12,
                  decoration: BoxDecoration(

                    color: row.$3,
                    shape: BoxShape.circle
                  ),
                ),
                const SizedBox(width: 10,),
                 SizedBox(
                  width: 100,
                  child: Text(row.$2, style: const TextStyle(
                    fontWeight: FontWeight.w500
                  ),),
                ),
                Text(row.$2, style: const TextStyle(
                  color: Colors.black54
                ),)
              ],
            ),))
          ],
        ),
      ),
    );
  }
}
