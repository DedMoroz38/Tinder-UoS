import 'package:hooks_riverpod/hooks_riverpod.dart';

final swipeCardsProvider = StateNotifierProvider<SwipeCardsNotifier, List<String>>((ref) {
  return SwipeCardsNotifier();
});

class SwipeCardsNotifier extends StateNotifier<List<String>> {
  SwipeCardsNotifier() : super(['Card 1', 'Card 2', 'Card 3', 'Card 4', 'Card 5']);

  void removeCard() {
    state = state.sublist(1);
  }
}
