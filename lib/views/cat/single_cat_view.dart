import 'package:cat_breed/models/interfaces/cat_with_image_interface.dart';
import 'package:cat_breed/utils/cat-util.dart';
import 'package:cat_breed/utils/theme/constants.dart';
import 'package:cat_breed/utils/theme/theme.dart';
import 'package:cat_breed/views/base_view.dart';
import 'package:cat_breed/widgets/background_container.dart';
import 'package:flutter/material.dart';

class SingleCatView extends StatelessWidget {
  final CatWithImageInterface cat;
  final String? url;

  const SingleCatView({super.key, required this.cat, this.url});

  @override
  Widget build(BuildContext context) {
    final catFieldsGeneral = getCatFieldList(cat.catData!, 'general');
    final catFieldsAppearance = getCatFieldList(cat.catData!, 'appearance');
    final catFieldsOrigin = getCatFieldList(cat.catData!, 'origin');
    final catFieldsBehavior = getCatFieldList(cat.catData!, 'behavior');
    final catFieldsHealth = getCatFieldList(cat.catData!, 'health');
    final catFieldsUrl = getCatFieldList(cat.catData!, 'url');
    final categories = [
      {'label': 'General', 'fields': catFieldsGeneral},
      {'label': 'Appearance', 'fields': catFieldsAppearance},
      {'label': 'Origin', 'fields': catFieldsOrigin},
      {'label': 'Behavior', 'fields': catFieldsBehavior},
      {'label': 'Health', 'fields': catFieldsHealth},
      {'label': 'Links', 'fields': catFieldsUrl},
    ];
    return BaseView(
      title: cat.catData!.name!,
      automaticallyImplyLeading: true,
      showAppBar: true,
      body: BackgroundContainer(
        backgroundColor: AppTheme.white,
        child: ListView(
          children: [
            buildImageView(url),

            ...categories.map((category) {
              final fields = category['fields']! as List<Map<String, dynamic>>;

              return Padding(
                padding: const EdgeInsets.all(mediumPadding),
                child: ExpansionTile(
                  title: Text(
                    category['label']! as String,
                    style: AppTheme.regularBoldStyle,

                  ),
                  children: fields.map((field) {
                    return buildTextRow(
                      field['label'] as String,
                      field['value'],
                    );
                  }).toList(),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget buildTextRow(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: mediumPadding),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Flexible(
            child: Text(
              '$label :',
              style: AppTheme.regularTextExtraBold,
              softWrap: true,
            ),
          ),
          sizedBoxWidth8,
          Flexible(
            flex: 2,
            child: Text(
              value ?? '-',
              style: AppTheme.regularTextStyle.copyWith(
                fontWeight: FontWeight.w400,
              ),
              softWrap: true,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildImageView(String? url) {
    if (url != '' && url != null) {
      return Image.network(url, width: 250, height: 250, fit: BoxFit.cover);
    } else {
      return const Icon(Icons.camera);
    }
  }
}
