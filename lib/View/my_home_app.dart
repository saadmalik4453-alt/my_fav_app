import 'package:flutter/material.dart';
import 'package:my_fav_app/View/favorite_page.dart';
import 'package:my_fav_app/View/generator_page.dart';
import 'package:provider/provider.dart';

import '../Provider/my_state.dart';

class MyHomeApp extends StatelessWidget {
  const MyHomeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final stateApp = context.watch<MyState>();
    var colorScheme = Theme.of(context).colorScheme;

    Widget page;
    switch (stateApp.indexSelected) {
      case 0:
        page = GeneratorPage();
        break;
      case 1:
        page = FavoritePage();
        break;
      default:
        throw UnimplementedError(
          "no page is on index ${stateApp.indexSelected}",
        );
    }

    var mainArea = ColoredBox(
      color: colorScheme.surfaceBright,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        child: page,
      ),
    );

    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth < 450) {
            // Use a more mobile-friendly layout with BottomNavigationBar
            // on narrow screens.
            return Column(
              children: [
                Expanded(child: mainArea),
                SafeArea(
                  child: BottomNavigationBar(
                    items: const [
                      BottomNavigationBarItem(
                        icon: Icon(Icons.home),
                        label: 'Home',
                      ),
                      BottomNavigationBarItem(
                        icon: Icon(Icons.favorite),
                        label: 'Favorites',
                      ),
                    ],
                    currentIndex: stateApp.indexSelected,
                    onTap: (value) {
                      stateApp.changeState(value);
                    },
                  ),
                ),
              ],
            );
          } else {
            return Row(
              children: [
                SafeArea(
                  child: NavigationRail(
                    extended: constraints.maxWidth >= 600,
                    selectedIndex: stateApp.indexSelected,
                    onDestinationSelected: (value) {
                      stateApp.changeState(value);
                    },
                    destinations: const [
                      NavigationRailDestination(
                        icon: Icon(Icons.home),
                        label: Text("Home"),
                      ),
                      NavigationRailDestination(
                        icon: Icon(Icons.favorite),
                        label: Text("Favorite"),
                      ),
                    ],
                  ),
                ),
                Expanded(child: mainArea),
              ],
            );
          }
        },
      ),
    );
  }
}
