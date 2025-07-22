import 'package:dating_front/features/home/data/card_model.dart';
import 'package:dating_front/shared/dio_client.dart';
import 'package:dio/dio.dart';

class CardService {
  final Dio _dio = DioClient().dio;

  Future<CardModel> getRandomCard() async {
    try {
      final response = await _dio.get('/user/card/get_random');
      return CardModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }
} 