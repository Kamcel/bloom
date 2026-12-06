/// Bump this whenever the consent wording on the review screen changes.
/// It is stored with every submission as proof of what the mother agreed to.
const String kExperienceConsentVersion = '2026-12-v1';

/// Marks the first screen of the share flow, so the whole flow can be closed
/// in one go (see closeExperienceFlow).
const String kExperienceFlowRoute = 'experience-flow';

const int kExperienceTitleMax = 80;
const int kExperienceStoryMin = 40;
const int kExperienceStoryMax = 2000;
const int kExperienceNameMax = 24;
