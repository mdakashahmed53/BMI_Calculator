import 'package:flutter/material.dart';

class InputCard extends StatelessWidget {
  const InputCard({super.key, required this.heightController, required this.weightController});

  final TextEditingController heightController;
  final TextEditingController weightController;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: Colors.white70,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16)
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          spacing: 12,
          children: [
            TextFormField(
              controller: heightController,
              decoration: InputDecoration(
                suffix: Text('foot'),
                labelText: 'Height',
                hintText: 'Enter your height'
              ),
              validator: (value){
                if(value == null || value.isEmpty){
                  return "Please Input height";
                } else if (value.length > 10){
                  return 'Input valid height';
                } else {
                  return null;
                }
              },
            ),
            TextFormField(
              controller: weightController,
              decoration: InputDecoration(
                suffix: Text('kg'),
                labelText: 'Weight',
                hintText: 'Enter your weight'
              ),
              validator: (value){
                if(value == null || value.isEmpty){
                  return "Please Input height";
                } else if (value.length > 200){
                  return 'Input valid height';
                } else {
                  return null;
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
