import 'package:cat_breed/api/cat_api.dart';
import 'package:cat_breed/models/interfaces/cats_with_index_interface.dart';
import 'package:cat_breed/services/log_service.dart';
import 'package:cat_breed/models/cat/cat_model.dart';
import 'package:cat_breed/models/interfaces/cat_with_image_interface.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

class CatCubit extends Cubit<CatCubitState> {
  CatCubit() : super(CatCubitState()) {
    init();
  }

  final CatApi catApi = CatApi();
  List<CatWithImageInterface> catsWithImageList = [];
  List<CatsWithIndexInterface> catsWithIndexList = [];

  List<CatModel> cats = [];

  Future<void> init() async {
    await getIndexedCatBreedData();
  }

  Future<void> getIndexedCatBreedData() async {
    final Map<String, List<CatWithImageInterface>> groupedCats = {};
    try {
      final cats = await catApi.fetchCatBreeds();

      /// load image for cat
      final futures = cats.map((cat) async {
        final catImageModel = await catApi.fetchCatImageById(
          cat.referenceImageId,
        );
        return CatWithImageInterface(cat, catImageModel!.url.toString());
      });

      final catsWithImageList = await Future.wait(futures);

      for (final cat in catsWithImageList) {
        final letter = cat.catData!.name![0].toUpperCase();
        groupedCats.putIfAbsent(letter, () => []);
        groupedCats[letter]!.add(cat);
      }

      final sortedLetters = groupedCats.keys.toList()..sort();

      final catsWithIndexList = List.generate(sortedLetters.length, (index) {
        final letter = sortedLetters[index];
        return CatsWithIndexInterface(
          id: index,
          catSectionName: letter,
          cats: groupedCats[letter],
        );
      });

      emit(
        state.copyWith(
          catsWithIndex: catsWithIndexList,
          filteredCats: catsWithIndexList,
          isLoading: false,
          errorMessage: '',
        ),
      );
    } catch (e) {
      log.e('Failed to fetch cats $e');
    }
  }

  void filterCats(String query) {}
}

class CatCubitState {
  final List<CatsWithIndexInterface>? catsWithIndex;
  final List<CatsWithIndexInterface>? filteredCats;
  final bool isLoading;
  final String errorMessage;

  CatCubitState({
    this.catsWithIndex,
    this.filteredCats,
    this.isLoading = true,
    this.errorMessage = '',
  });

  CatCubitState copyWith({
    List<CatsWithIndexInterface>? catsWithIndex,
    List<CatsWithIndexInterface>? filteredCats,
    bool? isLoading,
    String? errorMessage,
  }) {
    return CatCubitState(
      catsWithIndex: catsWithIndex ?? this.catsWithIndex,
      filteredCats: filteredCats ?? this.filteredCats,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
