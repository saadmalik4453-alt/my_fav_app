import 'package:english_words/english_words.dart';
import 'package:flutter/material.dart';

import 'my_state.dart';

/// A dedicated provider for the FavoritePage.
///
/// This class acts as a view model for the FavoritePage, handling the
/// presentation logic for the list of favorite words and the "Focus Mode".
class FavoritePageProvider with ChangeNotifier {
  final MyState _myState;

  FavoritePageProvider(this._myState) {
    // Listen to changes in the main app state.
    _myState.addListener(_onMyStateChanged);
  }

  // --- State ---

  WordPair? _focusedWord;

  /// The currently focused word for the "Focus Mode". Null if not in focus mode.
  WordPair? get focusedWord => _focusedWord;

  /// Exposes the list of favorite words from the main app state.
  List<WordPair> get favorites => _myState.favorite;

  // --- Actions ---

  /// Removes a word from the favorites list.
  void removeFavorite(WordPair pair) {
    _myState.removeFavorite(pair);
  }

  /// Reorders the list of favorite words.
  void reorderFavorite(int oldIndex, int newIndex) {
    _myState.reorderFavorite(oldIndex, newIndex);
  }

  /// Sets the given word to be in "Focus Mode".
  void setFocusedWord(WordPair word) {
    _focusedWord = word;
    notifyListeners();
  }

  /// Exits "Focus Mode".
  void clearFocus() {
    _focusedWord = null;
    notifyListeners();
  }

  // --- Private Logic ---

  void _onMyStateChanged() {
    // If the focused word was removed from the main state, exit focus mode.
    if (_focusedWord != null && !_myState.favorite.contains(_focusedWord)) {
      _focusedWord = null;
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _myState.removeListener(_onMyStateChanged);
    super.dispose();
  }
}
