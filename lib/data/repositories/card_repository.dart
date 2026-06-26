import '../mock/mock_cards.dart';
import '../models/card_on_file.dart';

class CardRepository {
  final List<CardOnFile> _cards = List.of(mockCards);

  Future<List<CardOnFile>> getAll() async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return _cards;
  }

  Future<CardOnFile?> getById(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    try {
      return _cards.firstWhere((c) => c.id == id);
    } catch (_) {
      return null;
    }
  }
}
