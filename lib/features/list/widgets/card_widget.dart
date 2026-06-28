import 'package:flutter/material.dart';

class CardWidget<T> extends StatelessWidget {
  const CardWidget({super.key, required this.index, required this.value});

  final int index;
  final T value;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(1.0),
              decoration: const BoxDecoration(color: Colors.grey, shape: BoxShape.circle),
              child: CircleAvatar(backgroundColor: Colors.white, child: Text('$value')),
            ),
            Text('$index'),
          ],
        ),
      ),
    );
  }
}
