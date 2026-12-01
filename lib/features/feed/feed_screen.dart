import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/models/post.dart';
import '../../core/widgets/whisper_avatar.dart';
import '../../data/mock/mock_data.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});
  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  String _filter = 'For You';
  final Set<String> _liked = {};
  final Set<String> _saved = {};

  List<WhisperPost> get _visiblePosts {
    if (_filter == 'For You' || _filter == 'Trending' || _filter == 'Latest') return samplePosts;
    return samplePosts.where((post) => post.category == _filter).toList();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return CustomScrollView(slivers: [
      SliverToBoxAdapter(child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
        child: Row(children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(AppConstants.appName, style: Theme.of(context).textTheme.headlineSmall?.copyWith(letterSpacing: 2.2, color: colors.primary)),
            const SizedBox(height: 2),
            Text('A little less noise. A little more meaning.', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant)),
          ]),
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: colors.primary.withValues(alpha: .1), borderRadius: BorderRadius.circular(15)),
            child: Icon(Icons.public_rounded, color: colors.primary, size: 22),
          ),
        ]),
      )),
      SliverToBoxAdapter(child: SizedBox(
        height: 48,
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          scrollDirection: Axis.horizontal,
          itemCount: categories.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (context, index) {
            final item = categories[index];
            final selected = _filter == item;
            return ChoiceChip(
              label: Text(item),
              selected: selected,
              onSelected: (_) => setState(() => _filter = item),
              showCheckmark: false,
              labelStyle: TextStyle(fontWeight: FontWeight.w700, color: selected ? colors.onPrimary : colors.onSurfaceVariant),
              selectedColor: colors.primary,
              backgroundColor: colors.surfaceContainerHighest.withValues(alpha: .55),
              side: BorderSide.none,
            );
          },
        ),
      )),
      SliverToBoxAdapter(child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 10),
        child: Row(children: [
          Icon(Icons.auto_awesome, color: colors.tertiary, size: 17),
          const SizedBox(width: 7),
          Text('GLOBAL CONVERSATION', style: TextStyle(fontSize: 10, letterSpacing: 1.5, fontWeight: FontWeight.w800, color: colors.onSurfaceVariant)),
          const Spacer(),
          Text('SAMPLE FEED', style: TextStyle(fontSize: 9, letterSpacing: 1.1, fontWeight: FontWeight.w800, color: colors.tertiary)),
        ]),
      )),
      if (_visiblePosts.isEmpty)
        SliverFillRemaining(hasScrollBody: false, child: Center(child: Text('No posts in this category yet.'))),
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        sliver: SliverList.separated(
          itemCount: _visiblePosts.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final post = _visiblePosts[index];
            final liked = _liked.contains(post.id);
            final saved = _saved.contains(post.id);
            return Card(
              child: Padding(
                padding: const EdgeInsets.all(17),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    WhisperAvatar(alias: post.alias, size: 40),
                    const SizedBox(width: 10),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Row(children: [
                        Flexible(child: Text(post.alias, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13))),
                        const SizedBox(width: 5),
                        Icon(Icons.verified_user_outlined, size: 13, color: colors.tertiary),
                      ]),
                      Text('${post.timeLabel}  ·  ${post.category}', style: TextStyle(fontSize: 11, color: colors.onSurfaceVariant)),
                    ])),
                    IconButton(
                      tooltip: 'More post options',
                      onPressed: () => _showPostMenu(context, post.id),
                      icon: const Icon(Icons.more_horiz_rounded),
                    ),
                  ]),
                  const SizedBox(height: 14),
                  Text(post.content, style: Theme.of(context).textTheme.bodyLarge),
                  if (post.kind == PostKind.image && post.imageLabel != null) ...[
                    const SizedBox(height: 13),
                    Container(
                      height: 150, width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(17),
                        gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF24334A), Color(0xFF7869C9), Color(0xFF4EBBA8)]),
                      ),
                      child: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
                        const Icon(Icons.image_outlined, color: Colors.white, size: 32),
                        const SizedBox(height: 6),
                        Text(post.imageLabel!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                      ])),
                    ),
                  ],
                  if (post.kind == PostKind.poll) ...[
                    const SizedBox(height: 13),
                    Text(post.pollQuestion ?? 'Community poll', style: const TextStyle(fontWeight: FontWeight.w800)),
                    const SizedBox(height: 8),
                    for (final option in post.pollOptions)
                      Container(
                        width: double.infinity,
                        margin: const EdgeInsets.only(bottom: 7),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
                        decoration: BoxDecoration(border: Border.all(color: colors.outlineVariant), borderRadius: BorderRadius.circular(12)),
                        child: Row(children: [Expanded(child: Text(option, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600))), Icon(Icons.radio_button_unchecked, size: 17, color: colors.onSurfaceVariant)]),
                      ),
                    Text('Poll preview · voting is not connected', style: TextStyle(fontSize: 10, color: colors.onSurfaceVariant)),
                  ],
                  const SizedBox(height: 13),
                  Divider(color: colors.outlineVariant.withValues(alpha: .45), height: 1),
                  const SizedBox(height: 8),
                  Row(children: [
                    _Action(icon: liked ? Icons.favorite : Icons.favorite_border, label: '${post.likes + (liked ? 1 : 0)}', active: liked, onTap: () => setState(() => liked ? _liked.remove(post.id) : _liked.add(post.id))),
                    _Action(icon: Icons.chat_bubble_outline_rounded, label: '${post.comments}', onTap: () => _message(context, 'Comments are a Phase 4 feature.')),
                    _Action(icon: Icons.share_outlined, label: 'Share', onTap: () => _message(context, 'Sharing will be connected in a later phase.')),
                    const Spacer(),
                    IconButton(
                      tooltip: saved ? 'Unsave post' : 'Save post',
                      onPressed: () => setState(() => saved ? _saved.remove(post.id) : _saved.add(post.id)),
                      icon: Icon(saved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded, color: saved ? colors.primary : colors.onSurfaceVariant),
                    ),
                  ]),
                ]),
              ),
            );
          },
        ),
      ),
    ]);
  }

  void _showPostMenu(BuildContext context, String id) {
    showModalBottomSheet<void>(context: context, builder: (context) => SafeArea(child: Column(mainAxisSize: MainAxisSize.min, children: [
      ListTile(leading: const Icon(Icons.flag_outlined), title: const Text('Report post'), onTap: () { Navigator.pop(context); _message(context, 'Reporting will be enabled with the moderation backend.'); }),
      ListTile(leading: const Icon(Icons.close), title: const Text('Close'), onTap: () => Navigator.pop(context)),
    ])));
  }

  void _message(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }
}

class _Action extends StatelessWidget {
  const _Action({required this.icon, required this.label, required this.onTap, this.active = false});
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool active;
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
        child: Row(children: [
          Icon(icon, size: 18, color: active ? const Color(0xFFE36B83) : colors.onSurfaceVariant),
          const SizedBox(width: 5),
          Text(label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: colors.onSurfaceVariant)),
        ]),
      ),
    );
  }
}
