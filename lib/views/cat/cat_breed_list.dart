import 'package:cat_breed/cubits/cat_cubit.dart';

import 'package:cat_breed/models/interfaces/cat_with_image_interface.dart';
import 'package:cat_breed/models/interfaces/cats_with_index_interface.dart';
import 'package:cat_breed/utils/theme/constants.dart';
import 'package:cat_breed/utils/theme/theme.dart';
import 'package:cat_breed/views/base_view.dart';
import 'package:cat_breed/widgets/background_container.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CatBreedList extends StatelessWidget {
  const CatBreedList({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView(
      title: 'cat-list-view.title'.tr(),
      automaticallyImplyLeading: false,
      showAppBar: true,
      body: BackgroundContainer(
        backgroundColor: AppTheme.white,
        child: BlocBuilder<CatCubit, CatCubitState>(
          builder: (context, state) {
            if (state.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            final catGroup = state.catsWithIndex ?? [];

            return Padding(
              padding: const EdgeInsets.all(mediumPadding),
              child: ListView.builder(
                itemCount: catGroup.length,
                itemBuilder: (context, index) {
                  final cat = catGroup[index];

                  return _buildCatGroup(cat, context);
                },
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildCatGroup(CatsWithIndexInterface catGroup, BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        key: PageStorageKey(catGroup.id),

        tilePadding: EdgeInsets.zero,
        title: Text(catGroup.catSectionName!),
        children:
            catGroup.cats!
                .map((cat) => _buildCatListTile(cat, context))
                .toList(),
      ),
    );
  }

  Widget _buildCatListTile(
    CatWithImageInterface catWithImage,
    BuildContext context,
  ) {
    return GestureDetector(
      onTap: () async {
        final String url = catWithImage.imageUrl ?? '';
        if (context.mounted) {
          context.pushNamed(
            'catDetails',
            extra: catWithImage,
            queryParameters: {'url': url},
          );
        }
      },
      child: ListTile(
        leading: SizedBox(
          width: 50,
          height: 50,
          child: Image.network(
            catWithImage.imageUrl!,
            fit: BoxFit.cover,
          ),
        ),
        title: Text(
          '${catWithImage.catData?.name}',
          style: AppTheme.regularBoldStyle,
        ),
      ),
    );
  }
}
