import 'package:bloom/features/support/features/calm_space/data/models/calm_practice.dart';

/// SAMPLE CONTENT. Replaces your empty CalmPracticeCatalog so the screens have
/// something to show. Have a midwife or perinatal physiotherapist review the
/// wording and safety notes before release. These are relaxation practices,
/// not treatments, and they make no health claims.
abstract final class CalmPracticeCatalog {
  static const List<CalmPractice> practices = [
    CalmPractice(
      id: CalmPracticeId.deepBellyBreathing,
      title: 'Deep belly breathing',
      description:
          'A few minutes of slow, gentle breathing. Follow the circle and go at your own pace.',
      estimatedDurationMinutes: 3,
      safetyNotes: [
        'Breathe gently. Never strain or hold your breath.',
        'If you feel dizzy or light-headed, go back to your normal breathing and rest.',
        'From around 16 weeks, sit up or lie on your side rather than flat on your back.',
      ],
      steps: [
        CalmPracticeStep(
          stepNumber: 1,
          title: 'Find a comfortable position',
          instruction:
              'Sit upright with your back supported, or lie on your side with a pillow between your knees. Let your shoulders soften.',
        ),
        CalmPracticeStep(
          stepNumber: 2,
          title: 'Rest a hand on your belly',
          instruction:
              'Place one hand low on your belly and the other on your chest. Simply notice them move as you breathe.',
        ),
        CalmPracticeStep(
          stepNumber: 3,
          title: 'Breathe in slowly',
          instruction:
              'Breathe in through your nose for about four counts and let your belly rise like a soft balloon. Keep it gentle, never forced.',
        ),
        CalmPracticeStep(
          stepNumber: 4,
          title: 'Breathe out even more slowly',
          instruction:
              'Breathe out through your mouth for about six counts and let your belly fall. Let the out-breath be longer than the in-breath.',
        ),
        CalmPracticeStep(
          stepNumber: 5,
          title: 'Keep a gentle rhythm',
          instruction:
              'Carry on at your own pace. If your mind wanders, that is completely okay. Just return to the feeling of your breath.',
        ),
        CalmPracticeStep(
          stepNumber: 6,
          title: 'Come back slowly',
          instruction:
              'Let your breathing return to normal. Take a moment before you move.',
        ),
      ],
    ),
    CalmPractice(
      id: CalmPracticeId.bodyScanRelaxation,
      title: 'Body scan',
      description:
          'Soften your body one part at a time, from your head to your toes.',
      estimatedDurationMinutes: 5,
      safetyNotes: [
        'Choose a position that feels comfortable. Lying on your side with pillows, or propped up, is often easier later in pregnancy.',
        'From around 16 weeks, avoid lying flat on your back for long.',
        'This is for relaxation, not for checking your health. If something worries you, speak to your midwife or doctor.',
      ],
      steps: [
        CalmPracticeStep(
          stepNumber: 1,
          title: 'Settle in',
          instruction:
              'Get comfortable and let your eyes close if you like. Take a slow breath in and a longer breath out.',
        ),
        CalmPracticeStep(
          stepNumber: 2,
          title: 'Head and face',
          instruction:
              'Soften your forehead, the space between your eyebrows, your jaw and your tongue.',
        ),
        CalmPracticeStep(
          stepNumber: 3,
          title: 'Shoulders and arms',
          instruction:
              'Let your shoulders drop away from your ears. Let your arms, hands and fingers feel heavy and supported.',
        ),
        CalmPracticeStep(
          stepNumber: 4,
          title: 'Chest and back',
          instruction:
              'Notice your breathing without changing it. Let your back be held by whatever is beneath you.',
        ),
        CalmPracticeStep(
          stepNumber: 5,
          title: 'Belly and hips',
          instruction:
              'Let your belly be soft and your hips loose. There is nothing to hold or control here.',
        ),
        CalmPracticeStep(
          stepNumber: 6,
          title: 'Legs and feet',
          instruction:
              'Let your legs and feet feel heavy and warm. Soften all the way down to your toes.',
        ),
        CalmPracticeStep(
          stepNumber: 7,
          title: 'The whole of you',
          instruction:
              'Rest for a few breaths, feeling your whole body supported. When you are ready, move gently and slowly.',
        ),
      ],
    ),
    CalmPractice(
      id: CalmPracticeId.selfCompassion,
      title: 'A kind moment',
      description:
          'A short, quiet reflection for when things feel heavy or uncertain.',
      estimatedDurationMinutes: 4,
      safetyNotes: [
        'This is a gentle reflection, not therapy or treatment.',
        'If your feelings feel too heavy, please talk to your midwife or doctor. If you are thinking of harming yourself, contact your local emergency number or a crisis service right away.',
      ],
      steps: [
        CalmPracticeStep(
          stepNumber: 1,
          title: 'Pause',
          instruction:
              'Stop for a moment. Rest a hand over your heart or your belly, and feel its warmth.',
        ),
        CalmPracticeStep(
          stepNumber: 2,
          title: 'Name what is here',
          instruction:
              'Quietly notice what you are feeling right now. You can say it to yourself: “This is a hard moment.”',
        ),
        CalmPracticeStep(
          stepNumber: 3,
          title: 'You are not alone',
          instruction:
              'Many women have mixed or difficult feelings during pregnancy. Having them does not make you any less of a good mother.',
        ),
        CalmPracticeStep(
          stepNumber: 4,
          title: 'Offer yourself kind words',
          instruction:
              'Choose a few kind words you would say to a friend, such as “I’m doing my best” or “I am allowed to ask for help.”',
        ),
        CalmPracticeStep(
          stepNumber: 5,
          title: 'Breathe and close',
          instruction:
              'Take one slow breath in and a slower breath out. Carry the kindness with you as you go on with your day.',
        ),
      ],
    ),
    CalmPractice(
      id: CalmPracticeId.prenatalYogaNidra,
      title: 'Guided deep rest',
      description:
          'A longer, guided rest, inspired by yoga nidra, for when you need to fully let go.',
      estimatedDurationMinutes: 8,
      safetyNotes: [
        'Rest on your side or propped up with pillows. From around 16 weeks, avoid lying flat on your back.',
        'When you finish, move slowly and sit up before standing, in case you feel light-headed.',
        'Skip this if you feel unwell, and speak to your midwife or doctor if anything worries you.',
      ],
      steps: [
        CalmPracticeStep(
          stepNumber: 1,
          title: 'Make yourself comfortable',
          instruction:
              'Use pillows to support your head, belly and knees. Make sure you are warm and will not be disturbed.',
        ),
        CalmPracticeStep(
          stepNumber: 2,
          title: 'Set a gentle intention',
          instruction:
              'Choose one kind phrase for this rest, such as “I am safe and supported.” Repeat it silently three times.',
        ),
        CalmPracticeStep(
          stepNumber: 3,
          title: 'Travel through your body',
          instruction:
              'Move your attention slowly: right hand, arm, shoulder, then left. Then your face, chest, back, hips and each leg. Just notice.',
        ),
        CalmPracticeStep(
          stepNumber: 4,
          title: 'Follow your breath',
          instruction:
              'Let your breath move by itself. Notice the cool air in and the warm air out, with no need to change it.',
        ),
        CalmPracticeStep(
          stepNumber: 5,
          title: 'Rest in the stillness',
          instruction:
              'Let your body feel heavy and your mind soft. If thoughts come, let them drift by like clouds.',
        ),
        CalmPracticeStep(
          stepNumber: 6,
          title: 'Return gently',
          instruction:
              'Wiggle your fingers and toes. Take a deeper breath, roll to your side, and rise slowly when you are ready.',
        ),
      ],
    ),
    CalmPractice(
      id: CalmPracticeId.progressiveMuscleRelaxation,
      title: 'Tense and release',
      description:
          'Gently tighten and let go of one muscle group at a time to feel the difference.',
      estimatedDurationMinutes: 6,
      safetyNotes: [
        'Tense gently, at about half effort, and never tense your belly.',
        'Skip any muscle that is sore or cramping. If you are prone to leg cramps, skip your calves and feet.',
        'Stop if anything feels uncomfortable.',
      ],
      steps: [
        CalmPracticeStep(
          stepNumber: 1,
          title: 'Settle',
          instruction:
              'Sit or lie on your side in a supported position. Take a slow breath in and a longer breath out.',
        ),
        CalmPracticeStep(
          stepNumber: 2,
          title: 'Hands and forearms',
          instruction:
              'Gently make a loose fist for about five seconds, then let go. Notice how your hands feel when they soften.',
        ),
        CalmPracticeStep(
          stepNumber: 3,
          title: 'Shoulders',
          instruction:
              'Lift your shoulders slightly toward your ears for a few seconds, then let them drop. Let them drop a little further.',
        ),
        CalmPracticeStep(
          stepNumber: 4,
          title: 'Face',
          instruction:
              'Scrunch your face lightly for a few seconds, then release. Let your jaw hang loose.',
        ),
        CalmPracticeStep(
          stepNumber: 5,
          title: 'Legs',
          instruction:
              'Gently press your thighs together or tighten them lightly, then release. Skip this if your legs feel crampy.',
        ),
        CalmPracticeStep(
          stepNumber: 6,
          title: 'Rest',
          instruction:
              'Let your whole body be soft and heavy. Breathe slowly for a few moments before you move.',
        ),
      ],
    ),
  ];
}
