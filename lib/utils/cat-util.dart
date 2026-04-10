import 'package:cat_breed/models/cat/cat_model.dart';
import 'package:easy_localization/easy_localization.dart';

String getTrueFalseStringByInt(int? i) {
  if (i == 0) {
    return 'general.false'.tr();
  } else if (i == 1) {
    return 'general.true'.tr();
  } else {
    return '-';
  }
}

String getLevelByInt(int? level) {
  switch (level) {
    case 0:
      return 'cat-level.veryLow'.tr();
    case 1:
      return 'cat-level.low'.tr();
    case 2:
      return 'cat-level.ratherLow'.tr();
    case 3:
      return 'cat-level.medium'.tr();
    case 4:
      return 'cat-level.much'.tr();
    case 5:
      return 'cat-level.veryMuch'.tr();
    default:
      return 'cat-level.unknown'.tr();
  }
}

List<Map<String, String?>> getCatFieldList(CatModel cat, String keyword) {
  switch (keyword) {
    case 'general':
      return [
        {'label': 'single-cat-view.name'.tr(), 'value': cat.name},
      ];
    case 'appearance':
      return [
        {
          'label': 'single-cat-view.weight-imperial'.tr(),
          'value': cat.weight?.imperial,
        },
        {
          'label': 'single-cat-view.weight-metric'.tr(),
          'value': cat.weight?.metric,
        },
        {'label': 'single-cat-view.lifeSpan'.tr(), 'value': cat.lifeSpan},
        {
          'label': 'single-cat-view.shortLegs'.tr(),
          'value': getTrueFalseStringByInt(cat.shortLegs),
        },
        {
          'label': 'single-cat-view.hairless'.tr(),
          'value': getTrueFalseStringByInt(cat.hairless),
        },
        {
          'label': 'single-cat-view.suppressedTail'.tr(),
          'value': getTrueFalseStringByInt(cat.suppressedTail),
        },
        {
          'label': 'single-cat-view.rare'.tr(),
          'value': getTrueFalseStringByInt(cat.rare),
        },
        {
          'label': 'single-cat-view.natural'.tr(),
          'value': getTrueFalseStringByInt(cat.natural),
        },
        {
          'label': 'single-cat-view.hypoallergenic'.tr(),
          'value': getTrueFalseStringByInt(cat.hypoallergenic),
        },
      ];
    case 'origin':
      return [
        {'label': 'single-cat-view.origin'.tr(), 'value': cat.origin},
        {'label': 'single-cat-view.countryCode'.tr(), 'value': cat.countryCode},
        {
          'label': 'single-cat-view.countryCodes'.tr(),
          'value': cat.countryCodes,
        },
        {'label': 'single-cat-view.breedGroup'.tr(), 'value': cat.breedGroup},
      ];

    case 'behavior':
      return [
        {'label': 'single-cat-view.temperament'.tr(), 'value': cat.temperament},
        {
          'label': 'single-cat-view.adaptability'.tr(),
          'value': getLevelByInt(cat.adaptability),
        },
        {
          'label': 'single-cat-view.childFriendly'.tr(),
          'value': getLevelByInt(cat.childFriendly),
        },
        {
          'label': 'single-cat-view.dogFriendly'.tr(),
          'value': getLevelByInt(cat.dogFriendly),
        },
        {
          'label': 'single-cat-view.energyLevel'.tr(),
          'value': getLevelByInt(cat.energyLevel),
        },
        {
          'label': 'single-cat-view.grooming'.tr(),
          'value': getLevelByInt(cat.grooming),
        },
        {
          'label': 'single-cat-view.intelligence'.tr(),
          'value': getLevelByInt(cat.intelligence),
        },
        {
          'label': 'single-cat-view.sheddingLevel'.tr(),
          'value': getLevelByInt(cat.sheddingLevel),
        },
        {
          'label': 'single-cat-view.socialNeeds'.tr(),
          'value': getLevelByInt(cat.socialNeeds),
        },
        {
          'label': 'single-cat-view.strangerFriendly'.tr(),
          'value': getLevelByInt(cat.strangerFriendly),
        },
        {
          'label': 'single-cat-view.vocalisation'.tr(),
          'value': getLevelByInt(cat.vocalisation),
        },
        {
          'label': 'single-cat-view.vocalisation'.tr(),
          'value': getTrueFalseStringByInt(cat.lap),
        },
      ];
    case 'health':
      return [
        {
          'label': 'single-cat-view.healthIssues'.tr(),
          'value': getLevelByInt(cat.healthIssues),
        },
        {
          'label': 'single-cat-view.experimental'.tr(),
          'value': getTrueFalseStringByInt(cat.experimental),
        },
        {
          'label': 'single-cat-view.hypoallergenic'.tr(),
          'value': getTrueFalseStringByInt(cat.hypoallergenic),
        },
      ];
    case 'url':
      return [
        {
          'label': 'single-cat-view.vetstreetUrl'.tr(),
          'value': cat.vetstreetUrl,
        },
        {'label': 'single-cat-view.cfaUrl'.tr(), 'value': cat.cfaUrl},
        {
          'label': 'single-cat-view.vcahospitalsUrl'.tr(),
          'value': cat.vcahospitalsUrl,
        },
        {
          'label': 'single-cat-view.wikipediaUrl'.tr(),
          'value': cat.wikipediaUrl,
        },
      ];

    default:
      return [];
  }
}


