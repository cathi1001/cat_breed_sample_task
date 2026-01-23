import 'dart:convert';

import 'package:cat_breed/models/cat/cat_image_model.dart';
import 'package:cat_breed/models/cat/cat_model.dart';
import 'package:cat_breed/models/cat/cat_vote_model.dart';
import 'package:cat_breed/services/log_service.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class CatApi {
  static final _baseUrl = dotenv.env['CAT_URL'];
  static final _apiKey = dotenv.env['API_KEY']; // optional

  Future<List<CatModel>> fetchCatBreeds() async {
    final List<CatModel> emptyCatList = [];
    final Uri uri = Uri.parse('$_baseUrl/breeds');
    final response = await http.get(uri, headers: {'x-api-key': _apiKey!});

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return CatModel.listFromJson(data);
    } else {
      return emptyCatList;
    }
  }

  Future<CatImageModel?> fetchCatImageById(String? id) async {
    final CatImageModel emptyCat = CatImageModel();
    final Uri uri = Uri.parse('$_baseUrl/images/$id');
    final response = await http.get(uri, headers: {'x-api-key': _apiKey!});

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return CatImageModel.fromJson(data);
    } else {
      return emptyCat;
    }
  }

  Future<List<CatImageModel>?> fetchRandomCatImages() async {
    final List<CatImageModel>? emptyCat = [];
    final Uri uri = Uri.parse('$_baseUrl/images/search?limit=10');
    final response = await http.get(uri, headers: {'x-api-key': _apiKey!});
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return CatImageModel.listFromJson(data);
    } else {
      return emptyCat;
    }
  }

  Future<void> postCatVoting(CateVoteModel catVoteModel) async {
    final Uri uri = Uri.parse('$_baseUrl/votes');
    final response = await http.post(
      uri,
      headers: {'x-api-key': _apiKey!},
      body: catVoteModel,
    );

    if (response.statusCode == 200) {
      log.e('voting successfully ');
    } else {
      log.e('voting failed ${response.statusCode} ');
    }
  }
}
