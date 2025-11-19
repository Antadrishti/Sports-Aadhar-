import 'package:flutter/material.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: Fetch from backend: global/regional leaderboards
    final demo = [
      {'name': 'Aman Y', 'score': 95},
      {'name': 'Ravi K', 'score': 92},
      {'name': 'Priya S', 'score': 90},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Leaderboard')),
      body: ListView.separated(
        itemCount: demo.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = demo[index];
          return ListTile(
            leading: CircleAvatar(child: Text('${index + 1}')),
            title: Text(item['name'].toString()),
            trailing: Text('Score: ${item['score']}'),
          );
        },
      ),
    );
  }
}
