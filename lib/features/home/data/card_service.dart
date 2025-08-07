import 'package:dating_front/features/home/data/card_model.dart';
import 'package:dating_front/core/network/dio_client.dart';

class CardService {
  final DioClient _dioClient;

  CardService(this._dioClient);

  Future<CardModel> getRandomCard() async {
    try {
      final response = await _dioClient.dio.get('/user/card/get_random');
      return CardModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }
} 