import 'package:cat_breed/api/cat_api.dart';
import 'package:cat_breed/models/cat/cat_vote_model.dart';
import 'package:cat_breed/utils/theme/constants.dart';
import 'package:cat_breed/utils/theme/theme.dart';
import 'package:cat_breed/views/base_view.dart';
import 'package:cat_breed/widgets/custom_button.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CatVoting extends StatelessWidget {
  final CatApi catApi = CatApi();

  CatVoting({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView(
      title: 'cat-vote-view.title',
      automaticallyImplyLeading: false,
      body: FutureBuilder(
        future: catApi.fetchRandomCatImages(),
        builder: (context, snapshot) {
          if (snapshot.data!.isNotEmpty) {
            final listCatImages = snapshot.data!;

            return ListView.builder(
              itemCount: listCatImages.length,
              itemBuilder: (context, index) {
                final catImage = listCatImages[index];
                return Container(
                  child: Column(
                    children: [
                      Image.network(
                        catImage.url!,
                        width: 150,
                        height: 150,
                        fit: BoxFit.cover,
                      ),
                      Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CustomImageButton(
                              onPressed: () async {
                                final catVoteModel = CateVoteModel(
                                  imageId: catImage.id!,
                                  value: 1, // dislike
                                );

                                await catApi.postCatVoting(catVoteModel);
                              },
                              buttonIcon: const FaIcon(
                                FontAwesomeIcons.thumbsUp,
                                color: AppTheme.white,
                              ),
                              buttonColor: AppTheme.purplePrimary,
                            ),
                            sizedBoxWidth12,
                            CustomImageButton(
                              onPressed: () async {
                                final catVoteModel = CateVoteModel(
                                  imageId: catImage.id!,
                                  value: -1, // dislike
                                );

                                await catApi.postCatVoting(catVoteModel);
                              },
                              buttonIcon: const FaIcon(
                                FontAwesomeIcons.thumbsDown,
                                color: AppTheme.white,
                              ),
                              buttonColor: AppTheme.purplePrimary,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          } else {
            return sizedBoxShrink;
          }
        },
      ),
    );
  }
}
