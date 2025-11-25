import 'package:flutter/material.dart';

class ResponsiveHome extends StatelessWidget {
  const ResponsiveHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Responsive Demo')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          if (width < 360) {
            return const Center(child: Text('Small phone layout'));
          } else if (width < 600) {
            return Row(
              children: const [
                Expanded(child: Text('Large phone - left')),
                Expanded(child: Text('Large phone - right')),
              ],
            );
          } else {
            return GridView.count(
              crossAxisCount: width > 900 ? 3 : 2,
              children: List.generate(6, (i) => Card(child: Center(child: Text('Item $i')))),
            );
          }
        },
      ),
    );
  }
}
