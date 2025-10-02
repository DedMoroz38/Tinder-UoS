import 'package:dating_front/features/home/data/card_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:swipe_cards/swipe_cards.dart';
import 'home_controller.dart';
import 'widgets/card_content.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  late MatchEngine _matchEngine;
  final _swipeItems = <SwipeItem>[];

  @override
  void initState() {
    super.initState();
    _matchEngine = MatchEngine(swipeItems: _swipeItems);
  }

  void _onSwipe(String action) {
    debugPrint('action: $action');
    ref.read(swipeCardsProvider.notifier).removeCard();
    ref.read(swipeCardsProvider.notifier).fetchNewCard();
  }

  void _updateSwipeItems(List<CardModel> cards) {
    _swipeItems.clear();
    for (var card in cards) {
      _swipeItems.add(
        SwipeItem(
          content: CardContent(card: card),
          likeAction: () => _onSwipe('like'),
          nopeAction: () => _onSwipe('nope'),
          superlikeAction: () => _onSwipe('superlike'),
        ),
      );
    }
    _matchEngine = MatchEngine(swipeItems: _swipeItems);
  }

  @override
  Widget build(BuildContext context) {
    final cards = ref.watch(swipeCardsProvider);
    if (cards.isNotEmpty) {
      _updateSwipeItems(cards);
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Home")),
      body: Column(
        children: [
          Expanded(
            child: cards.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : SwipeCards(
                    matchEngine: _matchEngine,
                    itemBuilder: (BuildContext context, int index) {
                      return _swipeItems[index].content;
                    },
                    onStackFinished: () {
                      // TODO: Handle stack finished
                    },
                    upSwipeAllowed: true,
                    fillSpace: true,
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () => _matchEngine.currentItem?.nope(),
                  child: const Text("Nope"),
                ),
                ElevatedButton(
                  onPressed: () => _matchEngine.currentItem?.superLike(),
                  child: const Text("Superlike"),
                ),
                ElevatedButton(
                  onPressed: () => _matchEngine.currentItem?.like(),
                  child: const Text("Like"),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
