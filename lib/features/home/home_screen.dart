import 'package:flutter/material.dart';
import '../../ui/widgets/elevation_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('SAI Talent Platform'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
          ),
          children: [
            _HomeCard(
              color: Colors.green.shade600,
              label: 'Upload Video',
              subtitle: 'Use existing footage',
              icon: Icons.cloud_upload_outlined,
              onTap: () => Navigator.pushNamed(context, '/upload-video'),
            ),
            _HomeCard(
              color: theme.colorScheme.primary,
              label: 'Start Test',
              subtitle: 'Begin new assessment',
              icon: Icons.sports_kabaddi,
              onTap: () => Navigator.pushNamed(context, '/tests'),
            ),
            _HomeCard(
              color: Colors.amber.shade700,
              label: 'Leaderboard',
              subtitle: 'Top performers',
              icon: Icons.leaderboard,
              onTap: () => Navigator.pushNamed(context, '/leaderboard'),
            ),
            _HomeCard(
              color: Colors.blue.shade600,
              label: 'Profile',
              subtitle: 'View and edit',
              icon: Icons.person,
              onTap: () => Navigator.pushNamed(context, '/profile'),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeCard extends StatelessWidget {
  final String label;
  final String? subtitle;
  final IconData icon;
  final VoidCallback onTap;
  final Color color;

  const _HomeCard({
    required this.label,
    this.subtitle,
    required this.icon,
    required this.onTap,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return ElevationCard(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: color.withValues(alpha: 0.12),
            child: Icon(icon, size: 28, color: color),
          ),
          const SizedBox(height: 12),
          Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(subtitle!, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
          ],
        ],
      ),
    );
  }
}
