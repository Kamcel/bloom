import 'package:bloom/features/tools/preparation_checklist/data/models/preparation_checklist_category.dart';
import 'package:bloom/features/tools/preparation_checklist/data/models/preparation_checklist_item.dart';

const preparationChecklistCatalog = <PreparationChecklistItem>[
  // Birth planning

  PreparationChecklistItem(
    id: 'birth_plan_discussion',
    category: PreparationChecklistCategory.birthPlanning,
    title: 'Discuss your birth preferences',
    description: 'Talk with your maternity care provider about your preferences, available options, and what may change if your care needs change.',
    suggestedTiming: 'During antenatal visits',
  ),

  PreparationChecklistItem(
    id: 'birth_companion',
    category: PreparationChecklistCategory.birthPlanning,
    title: 'Choose your birth companion',
    description: 'Decide who you would like to support you and confirm your maternity facility’s companion policy.',
    suggestedTiming: 'Before the final month',
  ),

  PreparationChecklistItem(
    id: 'maternity_records',
    category: PreparationChecklistCategory.birthPlanning,
    title: 'Organise your maternity records',
    description: 'Keep your antenatal notes, test results, scan reports, identification, and required documents together.',
    suggestedTiming: 'Before your due date',
  ),

  PreparationChecklistItem(
    id: 'facility_requirements',
    category: PreparationChecklistCategory.birthPlanning,
    title: 'Confirm your facility’s requirements',
    description: 'Ask your maternity facility what to bring, what they provide, visiting rules, payment arrangements, and who to contact.',
    suggestedTiming: 'A few weeks before your due date',
  ),

  // Mother's bag
  PreparationChecklistItem(
    id: 'mothers_clothing',
    category: PreparationChecklistCategory.mothersBag,
    title: 'Pack comfortable clothes',
    description: 'Pack loose, comfortable clothing and a going-home outfit.',
    suggestedTiming: 'Around 4–6 weeks before your due date',
  ),

  PreparationChecklistItem(
    id: 'mothers_toiletries',
    category: PreparationChecklistCategory.mothersBag,
    title: 'Pack personal care items',
    description: 'Add toiletries, a towel, slippers, underwear, and other personal items you normally use.',
    suggestedTiming: 'Around 4–6 weeks before your due date',
  ),

  PreparationChecklistItem(
    id: 'maternity_pads',
    category: PreparationChecklistCategory.mothersBag,
    title: 'Pack maternity pads',
    description: 'Pack maternity pads or the alternative recommended by your maternity facility.',
    suggestedTiming: 'Before your due date',
  ),

  PreparationChecklistItem(
    id: 'phone_charger',
    category: PreparationChecklistCategory.mothersBag,
    title: 'Pack your phone and charger',
    description:
        'Keep your phone, charger, and any permitted power bank together.',
    suggestedTiming: 'Before your due date',
  ),

  // Baby's bag
  PreparationChecklistItem(
    id: 'baby_clothes',
    category: PreparationChecklistCategory.babysBag,
    title: 'Pack newborn clothes',
    description: 'Pack a few clean outfits appropriate for the weather, including a going-home outfit.',
    suggestedTiming: 'Around 4–6 weeks before your due date',
  ),

  PreparationChecklistItem(
    id: 'baby_nappies',
    category: PreparationChecklistCategory.babysBag,
    title: 'Pack nappies and changing supplies',
    description: 'Pack newborn nappies and the changing supplies recommended by your facility.',
    suggestedTiming: 'Before your due date',
  ),

  PreparationChecklistItem(
    id: 'baby_blanket',
    category: PreparationChecklistCategory.babysBag,
    title: 'Pack a baby blanket',
    description: 'Choose a clean blanket suitable for the weather and your facility’s guidance.',
    suggestedTiming: 'Before your due date',
  ),

  // Travel and support
  PreparationChecklistItem(
    id: 'transport_plan',
    category: PreparationChecklistCategory.travelAndSupport,
    title: 'Arrange transport to the facility',
    description: 'Plan how you will get to your maternity facility, including a backup option.',
    suggestedTiming: 'Before the final month',
  ),

  PreparationChecklistItem(
    id: 'emergency_contacts',
    category: PreparationChecklistCategory.travelAndSupport,
    title: 'Save important contact numbers',
    description: 'Save your maternity facility, care provider, birth companion, and transport contact numbers.',
    suggestedTiming: 'Before the final month',
  ),

  PreparationChecklistItem(
    id: 'support_arrangements',
    category: PreparationChecklistCategory.travelAndSupport,
    title: 'Arrange help with home responsibilities',
    description: 'Discuss who can help with meals, household tasks, other children, pets, or errands while you are away.',
    suggestedTiming: 'Before your due date',
  ),

  // Home preparation
  PreparationChecklistItem(
    id: 'baby_sleep_space',
    category: PreparationChecklistCategory.homePreparation,
    title: 'Prepare a safe sleep space',
    description: 'Prepare a separate, firm, flat sleep surface for your baby and follow current safe-sleep guidance.',
    suggestedTiming: 'Before the baby arrives',
  ),

  PreparationChecklistItem(
    id: 'baby_laundry',
    category: PreparationChecklistCategory.homePreparation,
    title: 'Wash and organise baby clothes',
    description: 'Wash the baby’s clothes and bedding, then store them somewhere clean and easy to reach.',
    suggestedTiming: 'Before the baby arrives',
  ),
];

const preparationChecklistGeneralNote =
    'This is a general preparation guide, not a universal packing list or medical plan. '
    'Follow your maternity care provider’s advice and confirm your facility’s specific requirements. '
    'You do not need to complete everything at once.';
