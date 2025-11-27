import 'package:flutter/material.dart';

class TemperatureScreen extends StatefulWidget {
  const TemperatureScreen({super.key});

  @override
  State<TemperatureScreen> createState() => _TemperatureScreenState();
}

class _TemperatureScreenState extends State<TemperatureScreen> {
  final TextEditingController _controller = TextEditingController();
  String fahrenheitResult = "0"; // ⬅ state to update output

  final InputDecoration inputDecoration = const InputDecoration(
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.white, width: 1.0),
      borderRadius: BorderRadius.all(Radius.circular(12)),
    ),
    hintText: 'Enter a temperature',
    hintStyle: TextStyle(color: Colors.white),
  );

  void convertTemperature() {
    final input = double.tryParse(_controller.text);
    if (input == null) {
      setState(() {
        fahrenheitResult = "Invalid input";
      });
      return;
    }

    final f = (input * 9 / 5) + 32;
    setState(() {
      fahrenheitResult = f.toStringAsFixed(1); // ⬅ update UI
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(40.0),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(
              Icons.thermostat_outlined,
              size: 120,
              color: Colors.white,
            ),
            const Center(
              child: Text(
                "Converter",
                style: TextStyle(color: Colors.white, fontSize: 45),
              ),
            ),
            const SizedBox(height: 50),
            const Text("Temperature in Degrees:"),
            const SizedBox(height: 10),

            // ⬇ Bind input using controller
            TextField(
              controller: _controller,
              decoration: inputDecoration,
              style: const TextStyle(color: Colors.white),
              keyboardType: TextInputType.number,
              onSubmitted: (_) =>
                  convertTemperature(), // convert when pressing enter
            ),

            const SizedBox(height: 20),

            // ⬇ A button to trigger conversion
            ElevatedButton(
              onPressed: convertTemperature,
              child: const Text("START"),
            ),

            const SizedBox(height: 30),
            const Text("Temperature in Fahrenheit:"),
            const SizedBox(height: 10),

            // ⬇ Now dynamic instead of static
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  fahrenheitResult,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
