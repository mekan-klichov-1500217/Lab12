import 'package:flutter/material.dart';

class RebuildProblem extends StatefulWidget {
  const RebuildProblem({super.key});
  @override
  State<RebuildProblem> createState() => _RebuildProblemState();
}

class _RebuildProblemState extends State<RebuildProblem> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    final heavy = List.generate(1000, (i) => i); // simulating expensive work
    return Scaffold(
      appBar: AppBar(title: const Text('Bad Rebuild Example')),
      body: Column(
        children: [
          Text('Counter: $counter'),
          ElevatedButton(onPressed: () => setState(() => counter++), child: const Text('Inc')),
          Expanded(
            child: ListView(
              children: heavy.map((e) => Text('Item $e')).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
