import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/models/post.dart';
import '../../core/services/demo_post_service.dart';
import '../../core/widgets/section_heading.dart';

class CreateScreen extends StatefulWidget {
  const CreateScreen({super.key});
  @override
  State<CreateScreen> createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> {
  final _text = TextEditingController();
  final _pollQuestion = TextEditingController();
  final _options = [TextEditingController(), TextEditingController()];
  final _service = DemoPostService();
  PostKind _kind = PostKind.text;
  bool _showPreview = false;

  @override
  void dispose() {
    _text.dispose(); _pollQuestion.dispose();
    for (final option in _options) { option.dispose(); }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ListView(padding: const EdgeInsets.fromLTRB(20, 22, 20, 28), children: [
      const SectionHeading(title: 'Create a whisper', subtitle: 'Say what matters. Leave the identity behind.'),
      const SizedBox(height: 20),
      Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(color: colors.tertiary.withValues(alpha: .1), borderRadius: BorderRadius.circular(16)),
        child: const Row(children: [
          Icon(Icons.shield_outlined, color: Color(0xFF3DAE9A)),
          SizedBox(width: 10),
          Expanded(child: Text('Anonymous preview · No account needed in this demo', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700))),
        ]),
      ),
      const SizedBox(height: 18),
      SegmentedButton<PostKind>(
        segments: const [
          ButtonSegment(value: PostKind.text, label: Text('Text'), icon: Icon(Icons.notes_rounded)),
          ButtonSegment(value: PostKind.image, label: Text('Image'), icon: Icon(Icons.image_outlined)),
          ButtonSegment(value: PostKind.poll, label: Text('Poll'), icon: Icon(Icons.poll_outlined)),
        ],
        selected: {_kind},
        onSelectionChanged: (value) => setState(() => _kind = value.first),
      ),
      const SizedBox(height: 16),
      if (_kind == PostKind.text || _kind == PostKind.image) ...[
        TextField(
          controller: _text,
          maxLength: AppConstants.maxPostLength,
          maxLines: 6,
          minLines: 5,
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(hintText: 'What is on your mind?', alignLabelWithHint: true, helperText: '${_text.text.length}/${AppConstants.maxPostLength} characters'),
        ),
      ],
      if (_kind == PostKind.image) ...[
        const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Image selection and upload are planned for Phase 4.'))),
          icon: const Icon(Icons.add_photo_alternate_outlined),
          label: const Text('Attach an image (coming later)'),
        ),
        const SizedBox(height: 5),
        Text('Image posts are preview-only in Phase 1.', style: TextStyle(color: colors.onSurfaceVariant, fontSize: 11)),
      ],
      if (_kind == PostKind.poll) ...[
        TextField(controller: _pollQuestion, maxLength: 160, decoration: const InputDecoration(labelText: 'Ask your question')),
        const SizedBox(height: 10),
        for (var i = 0; i < _options.length; i++) ...[
          TextField(controller: _options[i], decoration: InputDecoration(labelText: 'Option ${i + 1}', suffixIcon: i > 1 ? IconButton(icon: const Icon(Icons.close), onPressed: () => setState(() { _options.removeAt(i).dispose(); })) : null)),
          const SizedBox(height: 9),
        ],
        TextButton.icon(
          onPressed: _options.length >= 5 ? null : () => setState(() => _options.add(TextEditingController())),
          icon: const Icon(Icons.add), label: const Text('Add option'),
        ),
      ],
      const SizedBox(height: 14),
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        value: true,
        onChanged: null,
        title: const Text('Post anonymously', style: TextStyle(fontWeight: FontWeight.w700)),
        subtitle: const Text('Your public identity is not shown in this preview.'),
        secondary: const Icon(Icons.visibility_off_outlined),
      ),
      const SizedBox(height: 8),
      OutlinedButton.icon(
        onPressed: () => setState(() => _showPreview = !_showPreview),
        icon: Icon(_showPreview ? Icons.visibility_off_outlined : Icons.visibility_outlined),
        label: Text(_showPreview ? 'Hide preview' : 'Preview post'),
      ),
      if (_showPreview) ...[
        const SizedBox(height: 12),
        Card(child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('PREVIEW · LOCAL ONLY', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1.2)),
          const SizedBox(height: 9),
          Text(_kind == PostKind.poll ? _pollQuestion.text : (_text.text.isEmpty ? 'Your message will appear here.' : _text.text)),
          if (_kind == PostKind.poll) ..._options.map((e) => Padding(padding: const EdgeInsets.only(top: 6), child: Text('○  ${e.text}'))),
        ]))),
      ],
      const SizedBox(height: 16),
      FilledButton(
        onPressed: _canSave ? _saveDraft : null,
        style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
        child: const Text('Save local demo draft'),
      ),
      const SizedBox(height: 8),
      Text('This does not publish to the internet. Public publishing requires the future backend and moderation pipeline.', textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: colors.onSurfaceVariant, height: 1.4)),
    ]);
  }

  bool get _canSave {
    if (_kind == PostKind.poll) return _pollQuestion.text.trim().isNotEmpty && _options.where((e) => e.text.trim().isNotEmpty).length >= 2;
    return _text.text.trim().isNotEmpty;
  }

  void _saveDraft() {
    final content = _kind == PostKind.poll ? _pollQuestion.text.trim() : _text.text.trim();
    _service.saveDraft(
      content: content,
      kind: _kind,
      pollQuestion: _kind == PostKind.poll ? content : null,
      pollOptions: _options.map((e) => e.text.trim()).where((e) => e.isNotEmpty).toList(),
      imageLabel: _kind == PostKind.image ? 'Image attachment not connected' : null,
    );
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Saved in this screen session as a local demo draft. Not published.')));
    _text.clear(); _pollQuestion.clear();
    for (final option in _options) { option.clear(); }
    setState(() { _showPreview = false; });
  }
}
