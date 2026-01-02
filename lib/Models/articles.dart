class Article {
  final String? text;
  final String? domain;
  final String? by;
  final int? age;
  final int? score;
  final int? commentCount;

  Article({
    this.text,
    this.domain,
    this.by,
    this.age,
    this.score,
    this.commentCount,
  });

}
  final articles = [
   Article(
      text: 'Dart 3.5 Released: What’s New and Improved',
      domain: 'dart.dev',
      by: 'flutter_team',
      age: 2,
      score: 120,
      commentCount: 34,
    ),
    Article(
      text: 'Understanding Null Safety in Flutter',
      domain: 'medium.com',
      by: 'dev_maria',
      age: 5,
      score: 89,
      commentCount: 18,
    ),
    Article(
      text: 'Building a Chat App with Firebase and Riverpod',
      domain: 'github.io',
      by: 'alex_code',
      age: 1,
      score: 210,
      commentCount: 45,
    ),
    Article(
      text: 'Top 10 Flutter Packages in 2025',
      domain: 'pub.dev',
      by: 'sam_flutter',
      age: 3,
      score: 178,
      commentCount: 27,
    ),
    Article(
      text: 'Mastering State Management with Riverpod 3',
      domain: 'dev.to',
      by: 'tech_guru',
      age: 4,
      score: 132,
      commentCount: 22,
    ),
    // --- Additional 5 Articles ---
    Article(
      text: 'AI-Powered Flutter: Integrating OpenAI APIs',
      domain: 'aiinsider.io',
      by: 'nina_dev',
      age: 1,
      score: 250,
      commentCount: 61,
    ),
    Article(
      text: 'Improving App Performance with Isolates',
      domain: 'flutterweekly.net',
      by: 'daniel_lee',
      age: 6,
      score: 97,
      commentCount: 15,
    ),
    Article(
      text: 'Migrating from Bloc to Riverpod: A Step-by-Step Guide',
      domain: 'medium.com',
      by: 'linda_codes',
      age: 3,
      score: 140,
      commentCount: 30,
    ),
    Article(
      text: 'Flutter Web: Building Responsive Dashboards',
      domain: 'flutter.dev',
      by: 'flutter_team',
      age: 2,
      score: 198,
      commentCount: 40,
    ),
    Article(
      text: 'Using SQLite and Drift for Local Persistence',
      domain: 'drift.run',
      by: 'data_wizard',
      age: 7,
      score: 83,
      commentCount: 12,
    ),
  ];
