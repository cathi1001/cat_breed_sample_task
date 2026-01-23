import 'package:cat_breed/models/interfaces/cat_with_image_interface.dart';
import 'package:cat_breed/utils/cat_util.dart';
import 'package:cat_breed/utils/theme/constants.dart';
import 'package:cat_breed/utils/theme/theme.dart';
import 'package:cat_breed/views/base_view.dart';
import 'package:cat_breed/widgets/background_container.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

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
    ];
    return BaseView(
      title: cat.catData!.name!,
      automaticallyImplyLeading: true,
      showBottomNavigationBar: false,
      showAppBar: true,
      body: BackgroundContainer(
        backgroundColor: AppTheme.white,
        child: ListView(
          children: [
            _buildImageView(url),

            ...categories.map((category) {
              final fields = category['fields']! as List<Map<String, dynamic>>;

              return Padding(
                padding: const EdgeInsets.all(mediumPadding),
                child: ExpansionTile(
                  title: Text(
                    category['label']! as String,
                    style: AppTheme.regularBoldStyle,
                  ),
                  children:
                      fields.map((field) {
                        return _buildTextRow(
                          field['label'] as String,
                          field['value'],
                        );
                      }).toList(),
                ),
              );
            }),

            Padding(
              padding: const EdgeInsets.all(mediumPadding),
              child: ExpansionTile(
                title: const Text('Links', style: AppTheme.regularBoldStyle),
                children:
                    catFieldsUrl.map((field) {
                      return _buildTextRow(
                        field['label'] as String,
                        field['value'],
                        isUrl: true,
                      );
                    }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextRow(String label, String? value, {bool isUrl = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: largePadding),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
            child:
                isUrl
                    ? RichText(
                      text: TextSpan(
                        text: value,
                        style: AppTheme.regularTextStyle.copyWith(
                          color: Colors.blue,
                          decoration: TextDecoration.underline,
                        ),
                        recognizer:
                            TapGestureRecognizer()
                              ..onTap = () async {
                                final uri = Uri.parse(value!);
                                if (await canLaunchUrl(uri)) {
                                  await launchUrl(
                                    uri,
                                    mode: LaunchMode.externalApplication,
                                  );
                                }
                              },
                      ),
                    )
                    : Text(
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

  Widget _buildImageView(String? url) {
    if (url != '' && url != null) {
      return Image.network(url, width: 250, height: 250, fit: BoxFit.cover);
    } else {
      return const Icon(Icons.camera);
    }
  }
}
