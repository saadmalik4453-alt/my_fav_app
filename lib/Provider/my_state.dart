import 'dart:math';

import 'package:english_words/english_words.dart';
import 'package:flutter/material.dart';

/// An enum to represent the different word categories the user can choose from.
enum WordCategory { all, adjectives, nouns }

class MyState extends ChangeNotifier {
  var current = WordPair.random();
  var history = <WordPair>[];

  final historyListKey = GlobalKey<AnimatedListState>();
  final _random = Random();

  // --- Category State ---
  var _category = WordCategory.all;
  WordCategory get category => _category;

  void setCategory(WordCategory newCategory) {
    if (_category == newCategory) return;
    _category = newCategory;
    notifyListeners();
    getNext(); // Generate a new word when the category changes.
  }

  void getNext() {
    history.insert(0, current);
    historyListKey.currentState?.insertItem(0);

    switch (_category) {
      case WordCategory.all:
        current = WordPair.random();
        break;
      case WordCategory.adjectives:
        final first = adjectives[_random.nextInt(adjectives.length)];
        final second = adjectives[_random.nextInt(adjectives.length)];
        current = WordPair(first, second);
        break;
      case WordCategory.nouns:
        final first = nouns[_random.nextInt(nouns.length)];
        final second = nouns[_random.nextInt(nouns.length)];
        current = WordPair(first, second);
        break;
    }
    notifyListeners();
  }

  var favorite = <WordPair>[];
  int indexSelected = 0;

  void toggleFavorite([WordPair? pair]) {
    pair = pair ?? current;
    if (favorite.contains(pair)) {
      favorite.remove(pair);
    } else {
      favorite.add(pair);
    }
    notifyListeners();
  }

  void removeFavorite(WordPair pair) {
    favorite.remove(pair);
    notifyListeners();
  }

  void changeState(int value) {
    indexSelected = value;
    notifyListeners();
  }

  void reorderFavorite(int oldIndex, int newIndex) {
    if (oldIndex < newIndex) {
      newIndex -= 1;
    }
    final item = favorite.removeAt(oldIndex);
    favorite.insert(newIndex, item);
    notifyListeners();
  }
}
