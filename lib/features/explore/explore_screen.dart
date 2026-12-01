import 'package:flutter/material.dart';
import '../../core/widgets/section_heading.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});
  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final _search = TextEditingController();
  final topics = const [
    ('#SmallWins', '18.4k whispers', Icons.wb_sunny_outlined),
    ('#FutureOfWork', '12.8k whispers', Icons.work_outline_rounded),
    ('#LearningTogether', '9.6k whispers', Icons.school_outlined),
    ('#LateNightThoughts', '7.2k whispers', Icons.nightlight_outlined),
  ];
  @override
  void dispose() { _search.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final query = _search.text.toLowerCase();
    final filtered = topics.where((e) => e.$1.toLowerCase().contains(query)).toList();
    return ListView(padding: const EdgeInsets.fromLTRB(20, 22, 20, 28), children: [
      const SectionHeading(title: 'Explore', subtitle: 'Find the conversations worth your time.'),
      const SizedBox(height: 20),
      TextField(
        controller: _search,
        onChanged: (_) => setState(() {}),
        decoration: const InputDecoration(prefixIcon: Icon(Icons.search_rounded), hintText: 'Search topics and hashtags'),
      ),
      const SizedBox(height: 26),
      Row(children: [Text('Trending topics', style: Theme.of(context).textTheme.titleLarge), const Spacer(), Text('DEMO', style: TextStyle(fontSize: 10, letterSpacing: 1.2, color: colors.tertiary, fontWeight: FontWeight.w800))]),
      const SizedBox(height: 12),
      for (var i = 0; i < filtered.length; i++)
        Card(
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
            leading: Container(width: 42, height: 42, decoration: BoxDecoration(color: colors.primary.withValues(alpha: .1), borderRadius: BorderRadius.circular(14)), child: Icon(filtered[i].$3, color: colors.primary)),
            title: Text(filtered[i].$1, style: const TextStyle(fontWeight: FontWeight.w800)),
            subtitle: Text(filtered[i].$2),
            trailing: const Icon(Icons.arrow_outward_rounded, size: 18),
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Live topic discovery is planned for Phase 3.'))),
          ),
        ),
      const SizedBox(height: 22),
      Text('Discover by mood', style: Theme.of(context).textTheme.titleLarge),
      const SizedBox(height: 12),
      Wrap(spacing: 9, runSpacing: 9, children: [
        for (final item in ['Curious', 'Creative', 'Thoughtful', 'Playful', 'Supportive', 'Unexpected'])
          Chip(avatar: const Icon(Icons.bubble_chart_outlined, size: 16), label: Text(item), side: BorderSide.none, backgroundColor: colors.surfaceContainerHighest),
      ]),
      const SizedBox(height: 18),
      Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), gradient: const LinearGradient(colors: [Color(0xFF7667E8), Color(0xFF49BDAA)])),
        child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(Icons.public_rounded, color: Colors.white, size: 26),
          SizedBox(height: 12),
          Text('A world of perspectives.', style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w800)),
          SizedBox(height: 4),
          Text('Explore freely. Your identity stays out of the conversation.', style: TextStyle(color: Colors.white70, height: 1.4)),
        ]),
      ),
    ]);
  }
}
