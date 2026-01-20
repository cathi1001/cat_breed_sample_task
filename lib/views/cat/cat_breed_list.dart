import 'package:cat_breed/api/cat_api.dart';
import 'package:cat_breed/models/cat/cat_model.dart';
import 'package:cat_breed/utils/theme/theme.dart';
import 'package:cat_breed/views/base_view.dart';
import 'package:cat_breed/widgets/background_container.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CatBreedList extends StatelessWidget {
  CatBreedList({super.key});

  final CatApi catApi = CatApi();

  @override
  Widget build(BuildContext context) {
    return BaseView(
      title: 'cat-list-view.title'.tr(),
      automaticallyImplyLeading: false,
      showAppBar: true,
      body: BackgroundContainer(
        backgroundColor: AppTheme.white,
        child: FutureBuilder<List<CatModel>>(
          future: catApi.fetchCatBreeds(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            final cats = snapshot.data ?? [];

            if (cats.isEmpty) {
              return Center(child: Text('cat-list-view.no-cats'.tr()));
            }

            return ListView.builder(
              itemCount: cats.length,
              itemBuilder: (context, index) {
                final cat = cats[index];

                return buildCatListTile(cat, context);
              },
            );
          },
        ),
      ),
    );
  }

  Widget buildCatListTile(CatModel cat, BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final catImageModel = await catApi.fetchCatImageById(
          cat.referenceImageId!,
        );
        final String url = catImageModel?.url ?? '';
        if (context.mounted) {
          context.pushNamed(
            'catDetails',
            extra: cat,
            queryParameters: {'url': url},
          );
        }
      },
      child: ListTile(
        title: Text('${cat.name}', style: AppTheme.regularBoldStyle),
      ),
    );
  }
}
