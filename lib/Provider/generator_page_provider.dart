import 'package:english_words/english_words.dart';
import 'package:flutter/material.dart';

import 'my_state.dart';

/// A dedicated provider for the GeneratorPage.
///
/// This class acts as a view model, exposing the specific state and actions
/// needed by the GeneratorPage UI, including category selection.
class GeneratorPageProvider with ChangeNotifier {
  final MyState _myState;

  GeneratorPageProvider(this._myState) {
    _myState.addListener(_onMyStateChanged);
  }

  // --- State ---
  WordPair get current => _myState.current;
  bool get isFavorite => _myState.favorite.contains(current);
  WordCategory get category => _myState.category;

  // --- Actions ---

  void getNext() {
    _myState.getNext();
  }

  void toggleFavorite() {
    _myState.toggleFavorite();
  }

  void setCategory(WordCategory newCategory) {
    _myState.setCategory(newCategory);
  }

  // --- Private Logic ---

  void _onMyStateChanged() {
    notifyListeners();
  }

  @override
  void dispose() {
    _myState.removeListener(_onMyStateChanged);
    super.dispose();
  }
}
