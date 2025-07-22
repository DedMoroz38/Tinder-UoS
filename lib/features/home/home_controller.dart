import 'package:dating_front/features/home/data/card_model.dart';
import 'package:dating_front/features/home/data/card_service.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final swipeCardsProvider =
    StateNotifierProvider<SwipeCardsNotifier, List<CardModel>>((ref) {
  return SwipeCardsNotifier();
});

class SwipeCardsNotifier extends StateNotifier<List<CardModel>> {
  SwipeCardsNotifier() : super([]) {
    _fetchInitialCard();
  }

  final CardService _cardService = CardService();

  Future<void> _fetchInitialCard() async {
    try {
      final card = await _cardService.getRandomCard();
      state = [card];
    } catch (e) {
      // TODO: Handle error
    }
  }

  Future<void> fetchNewCard() async {
    try {
      final card = await _cardService.getRandomCard();
      state = [...state, card];
    } catch (e) {
      // TODO: Handle error
    }
  }

  void removeCard() {
    state = state.sublist(1);
  }
}
