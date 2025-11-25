import 'package:flutter/material.dart';

class RebuildFixed extends StatefulWidget {
  const RebuildFixed({super.key});
  @override
  State<RebuildFixed> createState() => _RebuildFixedState();
}

class _RebuildFixedState extends State<RebuildFixed> {
  int counter = 0;
  final heavy = List.generate(1000, (i) => i);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fixed Rebuild Example')),
      body: Column(
        children: [
          Text('Counter: $counter'),
          ElevatedButton(onPressed: () => setState(() => counter++), child: const Text('Inc')),
          Expanded(
            child: ListView.builder(
              itemCount: heavy.length,
              itemBuilder: (context, index) => Text('Item ${heavy[index]}'),
            ),
          ),
        ],
      ),
    );
  }
}
