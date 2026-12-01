enum PostKind { text, image, poll }

class WhisperPost {
  const WhisperPost({
    required this.id,
    required this.alias,
    required this.content,
    required this.category,
    required this.timeLabel,
    required this.likes,
    required this.comments,
    required this.kind,
    this.imageLabel,
    this.pollQuestion,
    this.pollOptions = const [],
    this.isSample = true,
  });

  final String id;
  final String alias;
  final String content;
  final String category;
  final String timeLabel;
  final int likes;
  final int comments;
  final PostKind kind;
  final String? imageLabel;
  final String? pollQuestion;
  final List<String> pollOptions;
  final bool isSample;
}
