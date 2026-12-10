import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_utils.dart';

import 'package:bloom/features/tools/learn/domain/models/learn_content_type.dart';
import 'package:bloom/features/tools/learn/domain/models/learn_entry.dart';
import 'package:flutter/material.dart';

import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// Palette slots for Learn. Resolved with a BuildContext because two of them
/// come from the theme.
enum LearnAccent { rose, lavender, green, secondary, deep }

extension LearnAccentColor on LearnAccent {
  Color resolve(BuildContext context) {
    return switch (this) {
      LearnAccent.rose => AppColor.mutedRose,
      LearnAccent.lavender => AppColor.deepLavender,
      LearnAccent.green => context.colors.success,
      LearnAccent.secondary => context.colors.secondary,
      LearnAccent.deep => AppColor.primaryDeep,
    };
  }
}

typedef LearnVisual = ({IconData icon, LearnAccent accent});

const LearnVisual _fallbackGuide = (
  icon: PhosphorIconsRegular.bookOpenText,
  accent: LearnAccent.lavender,
);

/// One icon and colour per tool guide, keyed by guide id.
const Map<String, LearnVisual> _guideVisuals = {
  'due-date-calculator': (
    icon: PhosphorIconsRegular.calendarHeart,
    accent: LearnAccent.rose,
  ),
  'mood-tracker': (
    icon: PhosphorIconsRegular.smiley,
    accent: LearnAccent.lavender,
  ),
  'pregnancy-assessment': (
    icon: PhosphorIconsRegular.clipboardText,
    accent: LearnAccent.green,
  ),
  'growth-tracker': (
    icon: PhosphorIconsRegular.plant,
    accent: LearnAccent.secondary,
  ),
  'calm-space': (
    icon: PhosphorIconsRegular.flowerLotus,
    accent: LearnAccent.deep,
  ),
  'care-circle': (
    icon: PhosphorIconsRegular.usersThree,
    accent: LearnAccent.rose,
  ),
  'care-library': (
    icon: PhosphorIconsRegular.books,
    accent: LearnAccent.lavender,
  ),
  'contraction-tracker': (
    icon: PhosphorIconsRegular.timer,
    accent: LearnAccent.green,
  ),
  'baby-movement-tracker': (
    icon: PhosphorIconsRegular.baby,
    accent: LearnAccent.secondary,
  ),
  'birth-preparation-checklist': (
    icon: PhosphorIconsRegular.listChecks,
    accent: LearnAccent.deep,
  ),
};

/// Glossary colours follow the term's category.
const Map<String, LearnAccent> _categoryAccents = {
  'Anatomy': LearnAccent.lavender,
  'Pregnancy': LearnAccent.rose,
  'Pregnancy dating': LearnAccent.secondary,
  'Labour': LearnAccent.green,
  'Care': LearnAccent.deep,
};

/// Glossary icons follow the term's category too.
const Map<String, IconData> _categoryIcons = {
  'Anatomy': PhosphorIconsRegular.heartbeat,
  'Pregnancy': PhosphorIconsRegular.baby,
  'Pregnancy dating': PhosphorIconsRegular.calendarBlank,
  'Labour': PhosphorIconsRegular.timer,
  'Care': PhosphorIconsRegular.stethoscope,
};

extension LearnEntryUi on LearnEntry {
  bool get isToolGuide => type == LearnContentType.toolGuide;

  LearnVisual get visual {
    if (isToolGuide) return _guideVisuals[id] ?? _fallbackGuide;
    return (
      icon: _categoryIcons[category] ?? PhosphorIconsRegular.bookOpenText,
      accent: _categoryAccents[category] ?? LearnAccent.lavender,
    );
  }
}
