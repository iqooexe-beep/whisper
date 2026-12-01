
import 'package:flutter/material.dart';

import '../../core/models/activity_item.dart';
import '../../core/models/post.dart';

// DEMO DATA ONLY: These posts and activities are bundled sample content.
// They are not fetched from a server and are not publicly visible.

const samplePosts = <WhisperPost>[
  WhisperPost(
    id: 'sample-01',
    alias: 'QuietComet',
    content:
        'Somewhere out there, someone is starting over today. I hope it goes gently for them.',
    category: 'Life',
    timeLabel: '2 min ago',
    likes: 284,
    comments: 32,
    kind: PostKind.text,
  ),
  WhisperPost(
    id: 'sample-02',
    alias: 'PixelNomad',
    content:
        'What small piece of technology has genuinely made your everyday life better?',
    category: 'Technology',
    timeLabel: '14 min ago',
    likes: 196,
    comments: 48,
    kind: PostKind.poll,
    pollQuestion: 'Which innovation changed your routine most?',
    pollOptions: [
      'Wireless earbuds',
      'Maps on my phone',
      'Password managers',
    ],
  ),
  WhisperPost(
    id: 'sample-03',
    alias: 'PaperLantern',
    content:
        'A reminder: learning slowly is still learning. You do not have to turn every interest into a race.',
    category: 'Education',
    timeLabel: '38 min ago',
    likes: 421,
    comments: 19,
    kind: PostKind.text,
  ),
  WhisperPost(
    id: 'sample-04',
    alias: 'BlueHour',
    content:
        'The best conversations often begin with a question you were almost afraid to ask.',
    category: 'Random Thoughts',
    timeLabel: '1 hr ago',
    likes: 128,
    comments: 12,
    kind: PostKind.image,
    imageLabel: 'A calm dusk gradient · image preview',
  ),
  WhisperPost(
    id: 'sample-05',
    alias: 'OrbitingMind',
    content: 'What is one skill you wish schools taught everyone?',
    category: 'Education',
    timeLabel: '2 hr ago',
    likes: 357,
    comments: 76,
    kind: PostKind.text,
  ),
];

const sampleActivities = <ActivityItem>[
  ActivityItem(
    title: 'A quiet connection',
    detail: 'Someone appreciated a thought you shared.',
    time: '8 min ago',
    icon: Icons.favorite_outline,
    unread: true,
  ),
  ActivityItem(
    title: 'Conversation growing',
    detail: 'A new comment was added to a featured discussion.',
    time: '42 min ago',
    icon: Icons.chat_bubble_outline,
  ),
  ActivityItem(
    title: 'Trending now',
    detail: '“Small wins” is gaining momentum around the world.',
    time: '2 hr ago',
    icon: Icons.trending_up,
  ),
  ActivityItem(
    title: 'Poll update',
    detail: 'A community poll has new results to explore.',
    time: 'Yesterday',
    icon: Icons.poll_outlined,
  ),
];

const categories = [
  'For You',
  'Trending',
  'Latest',
  'Technology',
  'Education',
  'Entertainment',
  'Life',
  'Random Thoughts',
];
