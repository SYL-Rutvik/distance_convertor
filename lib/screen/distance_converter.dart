import 'package:flutter/material.dart';

void main() {
  runApp(DistanceConverterApp());
}

class DistanceConverterApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Distance Converter',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: DistanceConverterScreen(),
    );
  }
}

class DistanceConverterScreen extends StatefulWidget {
  @override
  _DistanceConverterScreenState createState() =>
      _DistanceConverterScreenState();
}

class _DistanceConverterScreenState extends State<DistanceConverterScreen> {
  final TextEditingController _controller = TextEditingController();

  String _fromUnit = 'Meter';
  String _toUnit = 'Kilometer';
  double? _result;

  final List<String> _units = [
    'Meter',
    'Kilometer',
    'Centimeter',
    'Millimeter',
    'Mile',
    'Yard',
    'Foot',
    'Inch',
  ];

  // Conversion factors to meters
  final Map<String, double> _conversionToMeter = {
    'Meter': 1.0,
    'Kilometer': 1000.0,
    'Centimeter': 0.01,
    'Millimeter': 0.001,
    'Mile': 1609.34,
    'Yard': 0.9144,
    'Foot': 0.3048,
    'Inch': 0.0254,
  };

  void _convert() {
    double input = double.tryParse(_controller.text) ?? 0.0;
    double meters = input * _conversionToMeter[_fromUnit]!;
    double converted = meters / _conversionToMeter[_toUnit]!;
    setState(() {
      _result = converted;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Distance Converter')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Enter distance',
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 16),

            // From unit dropdown
            DropdownButton<String>(
              value: _fromUnit,
              isExpanded: true,
              onChanged: (value) {
                setState(() {
                  _fromUnit = value!;
                });
              },
              items: _units
                  .map(
                    (unit) => DropdownMenuItem(value: unit, child: Text(unit)),
                  )
                  .toList(),
            ),
            SizedBox(height: 16),

            // To unit dropdown
            DropdownButton<String>(
              value: _toUnit,
              isExpanded: true,
              onChanged: (value) {
                setState(() {
                  _toUnit = value!;
                });
              },
              items: _units
                  .map(
                    (unit) => DropdownMenuItem(value: unit, child: Text(unit)),
                  )
                  .toList(),
            ),
            SizedBox(height: 16),

            ElevatedButton(onPressed: _convert, child: Text('Convert')),
            SizedBox(height: 16),

            if (_result != null)
              Text(
                'Result: $_result $_toUnit',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
          ],
        ),
      ),
    );
  }
}
