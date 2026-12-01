import '../models/post.dart';

/// Local-only demo service. Replace with a repository backed by a trusted
/// moderation API before enabling public publishing.
class DemoPostService {
  final List<WhisperPost> _drafts = [];

  List<WhisperPost> get drafts => List.unmodifiable(_drafts);

  WhisperPost saveDraft({
    required String content,
    required PostKind kind,
    String? pollQuestion,
    List<String> pollOptions = const [],
    String? imageLabel,
  }) {
    final post = WhisperPost(
      id: 'local-${DateTime.now().microsecondsSinceEpoch}',
      alias: 'You · local preview',
      content: content,
      category: 'Draft',
      timeLabel: 'Just now',
      likes: 0,
      comments: 0,
      kind: kind,
      pollQuestion: pollQuestion,
      pollOptions: pollOptions,
      imageLabel: imageLabel,
      isSample: false,
    );
    _drafts.insert(0, post);
    return post;
  }
}
