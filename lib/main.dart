import 'package:flutter/material.dart';
class CustomButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const CustomButton({
    Key? key,
    required this.label,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 14),
          textStyle: const TextStyle(fontSize: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: onPressed,
        child: Text(label),
      ),
    );
  }
}
class ListCycleApp extends StatefulWidget {
  @override
  State<ListCycleApp> createState() => _ListCycleAppState();
}

class _ListCycleAppState extends State<ListCycleApp> {
  final List<String> items = ['Dodax', 'Jarlinks', 'Raymundox', 'Ianers', 'Axlers'];
  String selectedItem = 'No person selected';
  void showSelected(String item) {
    setState(() {
      selectedItem = 'You selected $item';
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Research Activity',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Passing Function Example'),
          backgroundColor: Colors.blueAccent,
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            Text(
              selectedItem,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: items
                    .map(
                      (item) => CustomButton(
                        label: item,
                        onPressed: () => showSelected(item),
                      ),
                    )
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(ListCycleApp());
}
