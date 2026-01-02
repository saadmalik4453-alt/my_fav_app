import 'package:flutter/material.dart';
import 'package:my_fav_app/View/my_home_app.dart';
import 'package:provider/provider.dart';

import 'Provider/my_state.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MyState(),
      child: MaterialApp(
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        ),
        debugShowCheckedModeBanner: false,
        home: MyHomeApp(),
      ),
    );
  }
}

// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<MyHomePage> createState() => _MyHomePageState();
// }
//
// class _MyHomePageState extends State<MyHomePage> {
//   final List<Article> _articles = articles;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // key: Key(_articles.toString()),
//       body: RefreshIndicator(
//         onRefresh: () async{
//           await Future.delayed(Duration(seconds: 1));
//           setState(() {
//             _articles.removeAt(0);
//           });
//           return await Future.delayed(const Duration(seconds: 1));
//         },
//         child: ListView(
//           shrinkWrap: true,
//           children: _articles.map(_buildItems).toList(),
//         ),
//       ),
//     );
//
//   }
//
//
//
//   Widget _buildItems(Article articles) {
//     return ExpansionTile(
//       key: Key(articles.text!),
//       title: Text(articles.text!),
//       subtitle: Text(articles.by!),
//       children: [
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 40),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text("${articles.commentCount} comments"),
//               FilledButton(onPressed: () async {
//                 final url = Uri.parse('https://${articles.domain}');
//                 if (!await launchUrl(
//                   url,
//                   mode: LaunchMode.externalApplication,
//                 )) {
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     SnackBar(content: Text('Could not open ${articles.domain}')),
//                   );
//                 }
//               }, child: Icon(Icons.launch)),
//             ],
//           ),
//         )
//       ],
//     );
//   }
// }
