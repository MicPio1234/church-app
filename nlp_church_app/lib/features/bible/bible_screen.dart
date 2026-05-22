import 'package:flutter/material.dart';

class BibleScreen extends StatelessWidget {
  const BibleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text('Verse of the Day', style: TextStyle(fontWeight: FontWeight.bold)),
                    SizedBox(height: 10),
                    Text('"For I know the plans I have for you," declares the Lord...', textAlign: TextAlign.center),
                    SizedBox(height: 5),
                    Text('Jeremiah 29:11', style: TextStyle(fontStyle: FontStyle.italic)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text('Your Reading Plan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const LinearProgressIndicator(value: 0.6, minHeight: 10),
            const Text('60% Complete (Day 12 of 20)'),
            const SizedBox(height: 20),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 5,
              itemBuilder: (context, index) => CheckboxListTile(
                title: Text('Chapter ${index + 1}'),
                value: index < 3,
                onChanged: (val) {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
