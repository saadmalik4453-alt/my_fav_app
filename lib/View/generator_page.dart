import 'package:english_words/english_words.dart';
import 'package:flutter/material.dart';
import 'package:my_fav_app/View/history_list_view.dart';
import 'package:provider/provider.dart';

import '../Provider/generator_page_provider.dart';
import '../Provider/my_state.dart';

class GeneratorPage extends StatelessWidget {
  const GeneratorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => GeneratorPageProvider(context.read<MyState>()),
      child: Consumer<GeneratorPageProvider>(
        builder: (context, provider, child) {
          final theme = Theme.of(context);

          return Scaffold(
            backgroundColor: theme.colorScheme.surface,
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Column(
                  children: [
                    // Category switcher
                    _CategorySwitcher(provider: provider),
                    const SizedBox(height: 16),

                    // History
                    Expanded(
                      flex: 3,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: HistoryListView(),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Word card
                    BigCard(pair: provider.current),

                    const SizedBox(height: 24),

                    // Buttons row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        FilledButton.icon(
                          onPressed: provider.toggleFavorite,
                          icon: Icon(
                            provider.isFavorite
                                ? Icons.favorite
                                : Icons.favorite_border,
                          ),
                          label: Text(provider.isFavorite ? "Liked" : "Like"),
                          style: FilledButton.styleFrom(
                            backgroundColor: provider.isFavorite
                                ? theme.colorScheme.primaryContainer
                                : theme.colorScheme.primary,
                            foregroundColor: provider.isFavorite
                                ? theme.colorScheme.onPrimaryContainer
                                : theme.colorScheme.onPrimary,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        OutlinedButton.icon(
                          onPressed: provider.getNext,
                          icon: const Icon(Icons.arrow_forward_rounded),
                          label: const Text("Next"),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Spacer(flex: 2),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _CategorySwitcher extends StatelessWidget {
  const _CategorySwitcher({required this.provider});

  final GeneratorPageProvider provider;

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<WordCategory>(
      segments: const <ButtonSegment<WordCategory>>[
        ButtonSegment(
          value: WordCategory.all,
          label: Text('All'),
          icon: Icon(Icons.all_inclusive),
        ),
        ButtonSegment(
          value: WordCategory.adjectives,
          label: Text('Adjectives'),
          icon: Icon(Icons.sentiment_very_satisfied),
        ),
        ButtonSegment(
          value: WordCategory.nouns,
          label: Text('Nouns'),
          icon: Icon(Icons.category),
        ),
      ],
      selected: {provider.category},
      onSelectionChanged: (newSelection) {
        provider.setCategory(newSelection.first);
      },
    );
  }
}

class BigCard extends StatelessWidget {
  const BigCard({super.key, required this.pair});

  final WordPair pair;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeOutCubic,
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.shadow.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        transitionBuilder: (child, animation) {
          // A combination of fade, slide, and scale
          final fade = CurvedAnimation(
            parent: animation,
            curve: Curves.easeInOut,
          );

          final slide =
              Tween<Offset>(
                begin: const Offset(0.0, 0.3), // start slightly below
                end: Offset.zero,
              ).animate(
                CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
              );

          final scale = Tween<double>(begin: 0.95, end: 1.0).animate(
            CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
          );

          return FadeTransition(
            opacity: fade,
            child: SlideTransition(
              position: slide,
              child: ScaleTransition(scale: scale, child: child),
            ),
          );
        },
        child: Text(
          pair.asPascalCase,
          key: ValueKey(pair.asPascalCase),
          style: theme.textTheme.headlineMedium?.copyWith(
            color: theme.colorScheme.onPrimary,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.0,
          ),
        ),
      ),
    );
  }
}
