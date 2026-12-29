import '../chapter_learning_data.dart';
import '../curriculum_models.dart';

/// Complete English learning module for Class 10 Mathematics — Printed Chapter 12:
/// `Surface Areas and Volumes` (`ktbs_c10_en_maths_p2_2026_27`, `order: 5`,
/// DIKSHA `do_314673478270500864116`, QR `1062CH13`).
/// Note: PDF p. 1 prints `161` (legacy carryover); pp. 2–10 print `50–58`.
/// Kannada fields are intentionally empty (`''`) for this English-medium module.
const ChapterLearningContent c10MathsCh12En = ChapterLearningContent(
  id: 'c10_en_maths_p2_2627_ch12',
  textbookId: 'ktbs_c10_en_maths_p2_2026_27',
  chapterOrder: 5,
  subjectId: 'maths',
  studentClass: 10,
  titleKn: '',
  titleEn: 'Chapter 12: Surface Areas and Volumes',
  summaryKn: '',
  summaryEn:
      'Real-world objects—capsules, toys, tents, storage sheds, and bird-baths—are '
      'built by combining basic 3D solids (cuboids, cylinders, cones, spheres, '
      'and hemispheres). In this chapter, you will master finding the exposed '
      'surface area and total volume of composite and hollowed solids.',
  concepts: [
    ChapterConcept(
      emoji: '🧱',
      titleKn: '',
      titleEn: '1. Quick Formula Sheet: Basic 3D Solids',
      detailKn: '',
      detailEn:
          '• Cuboid (l, b, h):  TSA = 2(lb + bh + hl)  |  V = lbh\n'
          '• Cube (edge a):  TSA = 6a²  |  V = a³\n'
          '• Cylinder (r, h):  CSA = 2πrh  |  TSA = 2πr(r + h)  |  V = πr²h\n'
          '• Cone (r, h, l = √(r² + h²)):  CSA = πrl  |  V = (1/3)πr²h\n'
          '• Sphere (r):  SA = 4πr²  |  V = (4/3)πr³\n'
          '• Hemisphere (r):  CSA = 2πr²  |  TSA = 3πr²  |  V = (2/3)πr³',
    ),
    ChapterConcept(
      emoji: '🧩',
      titleKn: '',
      titleEn: '2. Surface Area of Combined Solids (Sec. 12.2, pp. 50–54)',
      detailKn: '',
      detailEn:
          'GOLDEN RULE: Never simply add the individual TSAs of joined solids! '
          'Count ONLY the visible (exposed) outer surfaces.\n\n'
          'Common patterns:\n'
          '• Toy (cone + hemisphere): CSA_cone + CSA_hemi = πrl + 2πr².\n'
          '• Capsule (cylinder + 2 hemispheres): 2πrh + 4πr² = 2πr(h + 2r).\n'
          '• Block + hemisphere on top: TSA_cube − πr² (covered base) + 2πr² '
          '= 6a² + πr².\n'
          '• Hollowed hemisphere/cone INSIDE a block or cylinder: ADD the inner '
          'curved surface area — hollowing creates MORE exposed surface, not less!',
    ),
    ChapterConcept(
      emoji: '🫗',
      titleKn: '',
      titleEn: '3. Volume of Combined & Hollowed Solids (Sec. 12.3, pp. 55–58)',
      detailKn: '',
      detailEn:
          'Unlike surface area, hidden joining faces do NOT affect volume!\n'
          '• Combined solid (e.g., shed, cone + hemisphere): ADD constituent volumes.\n'
          '• Solid with cavity or raised base (e.g., juice glass with raised '
          'hemispherical bottom, pen stand with conical holes): SUBTRACT the '
          'removed/raised volume from the outer solid’s volume.\n\n'
          'Unit conversion reminder: 1 m³ = 1,000 litres | 1 m² = 10,000 cm² '
          '| 1 cm³ = 1 mL.',
    ),
  ],
  learningItems: [
    LearningItem(
      id: 'c10_m12_v1',
      symbol: 'CSA Only',
      sound: 'Composite SA',
      word: 'Count exposed surfaces only',
      wordKn: '',
      wordEn: 'Count exposed surfaces only',
      meaning: 'Subtract hidden contact circles',
      descriptionKn: '',
      descriptionEn: 'Add inner CSA when a cavity is scooped out',
      emoji: '🎨',
    ),
    LearningItem(
      id: 'c10_m12_v2',
      symbol: 'V = V₁ + V₂',
      sound: 'Combined Volume',
      word: 'Add joined · Subtract scooped',
      wordKn: '',
      wordEn: 'Add joined · Subtract scooped',
      meaning: 'Joining faces do not hide volume',
      descriptionKn: '',
      descriptionEn: 'Check unit consistency (cm vs. m) first',
      emoji: '🫗',
    ),
    LearningItem(
      id: 'c10_m12_v3',
      symbol: 'l=√(r²+h²)',
      sound: 'Slant Height',
      word: 'Cone CSA = πrl',
      wordKn: '',
      wordEn: 'Cone CSA = πrl',
      meaning: 'Use h for volume, l for surface area',
      descriptionKn: '',
      descriptionEn: 'Never mix h and l in cone problems!',
      emoji: '🎉',
    ),
    LearningItem(
      id: 'c10_m12_v4',
      symbol: '6a² + πr²',
      sound: 'Cube + Hemi',
      word: '6a² − πr² + 2πr²',
      wordKn: '',
      wordEn: '6a² − πr² + 2πr²',
      meaning: 'Net added area is exactly +πr²',
      descriptionKn: '',
      descriptionEn: 'Works for both topped and scooped hemisphere',
      emoji: '🧊',
    ),
    LearningItem(
      id: 'c10_m12_v5',
      symbol: '2πr(h+r)',
      sound: 'Cylinder + Hemi',
      word: 'Hollow vessel inner SA',
      wordKn: '',
      wordEn: 'Hollow vessel inner SA',
      meaning: 'Total height = h + r',
      descriptionKn: '',
      descriptionEn: 'Saves time in Ex. 4 & Ex. 12.1 Q2',
      emoji: '🏺',
    ),
  ],
  examples: [
    ChapterExample(
      emoji: '🧊',
      titleKn: '',
      titleEn: 'Example 1: Cube Surmounted by a Hemisphere (Ex. 2, p. 52)',
      bodyKn: '',
      bodyEn:
          'A cube of edge 5 cm has a hemisphere of diameter 4.2 cm (r = 2.1 cm) '
          'fixed on its top face.\n'
          'TSA = 6a² − πr² + 2πr² = 6(25) + (22/7)(2.1)²\n'
          '    = 150 + 13.86 = 163.86 cm².',
    ),
    ChapterExample(
      emoji: '🕊️',
      titleKn: '',
      titleEn: 'Example 2: Cylindrical Bird-Bath (Ex. 4, p. 54)',
      bodyKn: '',
      bodyEn:
          'Cylinder height h = 1.45 m = 145 cm, common radius r = 30 cm.\n'
          'TSA = CSA_cyl + CSA_hemi = 2πrh + 2πr² = 2πr(h + r)\n'
          '    = 2 × (22/7) × 30 × (145 + 30) = 2 × 22 × 30 × 25 = 33,000 cm² = 3.3 m².',
    ),
    ChapterExample(
      emoji: '🥤',
      titleKn: '',
      titleEn: 'Example 3: Juice Glass With Raised Bottom (Ex. 6, p. 56)',
      bodyKn: '',
      bodyEn:
          'Cylindrical glass d = 5 cm (r = 2.5 cm), h = 10 cm, π = 3.14.\n'
          'Apparent capacity = πr²h = 3.14 × 6.25 × 10 = 196.25 cm³.\n'
          'Raised hemisphere = (2/3)πr³ = (2/3)(3.14)(15.625) ≈ 32.71 cm³.\n'
          'Actual capacity = 196.25 − 32.71 = 163.54 cm³.',
    ),
    ChapterExample(
      emoji: '💊',
      titleKn: '',
      titleEn: 'Example 4: Medicine Capsule (Ex. 12.1 Q6)',
      bodyKn: '',
      bodyEn:
          'Total length = 14 mm, diameter = 5 mm (r = 2.5 mm).\n'
          'Cylinder length h = 14 − 2(2.5) = 9 mm.\n'
          'SA = 2πrh + 2(2πr²) = 2πr(h + 2r) = 2 × (22/7) × 2.5 × 14 = 220 mm².',
    ),
  ],
  practiceQuestions: [
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] Two cubes each of volume 64 cm³ are joined end to end. Find the surface area of the resulting cuboid (Ex. 12.1 Q1).',
      hintKn: '',
      hintEn: 'Cube edge a = ∛64 = 4 cm; cuboid is 8 × 4 × 4 cm.',
      answerKn: '',
      answerEn:
          'TSA = 2(lb + bh + hl) = 2(8×4 + 4×4 + 8×4) = 2(32 + 16 + 32) = 160 cm².',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] A solid is in the shape of a cone standing on a hemisphere with both radii = 1 cm and cone height = 1 cm. Find its volume in terms of π (Ex. 12.2 Q1).',
      hintKn: '',
      hintEn: 'Add (1/3)πr²h + (2/3)πr³.',
      answerKn: '',
      answerEn: 'V = (1/3)π(1)²(1) + (2/3)π(1)³ = (1/3)π + (2/3)π = π cm³.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] A vessel is a hollow hemisphere (d = 14 cm) mounted by a hollow cylinder; total height is 13 cm. Find its inner surface area (Ex. 12.1 Q2).',
      hintKn: '',
      hintEn: 'Radius r = 7 cm, cylinder height h = 13 − 7 = 6 cm.',
      answerKn: '',
      answerEn: 'SA = 2πr(h + r) = 2 × (22/7) × 7 × 13 = 44 × 13 = 572 cm².',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] A cubical block of side 7 cm is surmounted by a hemisphere. What is the greatest diameter the hemisphere can have, and find the solid’s surface area (Ex. 12.1 Q4)?',
      hintKn: '',
      hintEn: 'Greatest diameter = side of cube = 7 cm (r = 3.5 cm).',
      answerKn: '',
      answerEn:
          'Max diameter = 7 cm.\n'
          'SA = 6a² + πr² = 6(49) + (22/7)(3.5)² = 294 + 38.5 = 332.5 cm².',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] A spinning top (lattu) has total height 5 cm and hemisphere diameter 3.5 cm (r = 1.75 cm). Find its total surface area (Ex. 1, pp. 51–52).',
      hintKn: '',
      hintEn: 'Cone height = 5 − 1.75 = 3.25 cm; slant height l ≈ 3.7 cm.',
      answerKn: '',
      answerEn:
          'TSA = πrl + 2πr² = (22/7)(1.75)(3.7 + 3.5) = 5.5 × 7.2 ≈ 39.6 cm².',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] A solid toy consists of a hemisphere + cone (both r = 2 cm, h_cone = 2 cm) circumscribed by a cylinder (r = 2 cm, h = 4 cm). Find the difference of their volumes (π = 3.14, Ex. 7).',
      hintKn: '',
      hintEn: 'Cylinder volume − toy volume.',
      answerKn: '',
      answerEn:
          'Toy V = (2/3)π(8) + (1/3)π(4)(2) = 8π = 25.12 cm³.\n'
          'Cylinder V = π(4)(4) = 16π = 50.24 cm³.\n'
          'Difference = 50.24 − 25.12 = 25.12 cm³.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] A conical hole of height 2.4 cm and diameter 1.4 cm is hollowed out from a solid cylinder of the same height and diameter. Find total surface area of the remaining solid (Ex. 12.1 Q8).',
      hintKn: '',
      hintEn: 'TSA = cylinder CSA + base circle + inner cone CSA (r = 0.7, h = 2.4 → l = 2.5 cm).',
      answerKn: '',
      answerEn:
          'l = √(0.7² + 2.4²) = 2.5 cm.\n'
          'TSA = 2πrh + πr² + πrl = πr(2h + r + l)\n'
          '    = (22/7)(0.7)(4.8 + 0.7 + 2.5) = 2.2 × 8 = 17.6 cm² (nearest cm²: 18 cm²).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] A gulab jamun (cylinder + 2 hemispheres) has length 5 cm and diameter 2.8 cm (r = 1.4 cm). If syrup is 30% of volume, estimate syrup in 45 gulab jamuns (Ex. 12.2 Q3).',
      hintKn: '',
      hintEn: 'Cylinder height = 5 − 2.8 = 2.2 cm; find 1 gulab jamun volume first.',
      answerKn: '',
      answerEn:
          'One V = πr²h + (4/3)πr³ = π(1.96)(2.2 + 5.6/3) ≈ 25.05 cm³.\n'
          '45 gulab jamuns ≈ 1127.28 cm³.\n'
          '30% syrup ≈ 0.30 × 1127.28 ≈ 338 cm³.',
    ),
  ],
  quizQuestions: [
    // --- Easy (4) ---
    CurriculumQuestion(
      id: 'c10m12_q1',
      lessonId: 'c10_en_maths_p2_2627_ch12',
      promptKn: '',
      promptEn: 'Two cubes each of volume 64 cm³ are joined end to end. What is the surface area of the resulting cuboid (Ex. 12.1 Q1)?',
      bigDisplay: '8 × 4 × 4 cm',
      options: ['128 cm²', '144 cm²', '160 cm²', '192 cm²'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '2(32 + 16 + 32) = 160 cm².',
    ),
    CurriculumQuestion(
      id: 'c10m12_q2',
      lessonId: 'c10_en_maths_p2_2627_ch12',
      promptKn: '',
      promptEn: 'A cone of height 1 cm stands on a hemisphere of radius 1 cm (same base). Find the total volume (Ex. 12.2 Q1).',
      bigDisplay: 'r = h = 1 cm',
      options: ['π cm³', '2π cm³', '(4/3)π cm³', '(2/3)π cm³'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '(1/3)π + (2/3)π = π cm³.',
    ),
    CurriculumQuestion(
      id: 'c10m12_q3',
      lessonId: 'c10_en_maths_p2_2627_ch12',
      promptKn: '',
      promptEn: 'When a hemispherical depression is cut out from the top face of a cube of side a (radius r), the net change in surface area is:',
      bigDisplay: '−πr² + 2πr²',
      options: ['−πr²', '+πr²', '+2πr²', '0'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'The removed flat circle (−πr²) is replaced by the curved hemisphere (+2πr²), giving net +πr².',
    ),
    CurriculumQuestion(
      id: 'c10m12_q4',
      lessonId: 'c10_en_maths_p2_2627_ch12',
      promptKn: '',
      promptEn: 'How many litres equal 1 m³ of volume?',
      bigDisplay: 'Unit Conversion',
      options: ['10 L', '100 L', '1,000 L', '10,000 L'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: '1 m³ = 1,000 litres (1,000 cm³ = 1 L).',
    ),
    // --- Medium (4) ---
    CurriculumQuestion(
      id: 'c10m12_q5',
      lessonId: 'c10_en_maths_p2_2627_ch12',
      promptKn: '',
      promptEn: 'A hollow hemisphere (d = 14 cm) topped by a hollow cylinder has total height 13 cm. Find the inner surface area (Ex. 12.1 Q2).',
      bigDisplay: 'r = 7, h_cyl = 6',
      options: ['286 cm²', '440 cm²', '572 cm²', '616 cm²'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '2 × (22/7) × 7 × (6 + 7) = 44 × 13 = 572 cm².',
    ),
    CurriculumQuestion(
      id: 'c10m12_q6',
      lessonId: 'c10_en_maths_p2_2627_ch12',
      promptKn: '',
      promptEn: 'A medicine capsule is 14 mm long and 5 mm wide (cylinder + 2 hemispheres). Find its total surface area (Ex. 12.1 Q6).',
      bigDisplay: 'r = 2.5, h = 9 mm',
      options: ['140 mm²', '180 mm²', '220 mm²', '264 mm²'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '2 × (22/7) × 2.5 × 14 = 220 mm².',
    ),
    CurriculumQuestion(
      id: 'c10m12_q7',
      lessonId: 'c10_en_maths_p2_2627_ch12',
      promptKn: '',
      promptEn: 'A 7 cm cube is surmounted by the largest possible hemisphere. Find its total surface area (Ex. 12.1 Q4).',
      bigDisplay: 'a = 7, r = 3.5 cm',
      options: ['294 cm²', '315 cm²', '332.5 cm²', '371 cm²'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '6(49) + (22/7)(12.25) = 294 + 38.5 = 332.5 cm².',
    ),
    CurriculumQuestion(
      id: 'c10m12_q8',
      lessonId: 'c10_en_maths_p2_2627_ch12',
      promptKn: '',
      promptEn: 'Find the curved surface area of a cylindrical bird-bath (h = 1.45 m, r = 30 cm) plus its hemispherical top bowl (Ex. 4).',
      bigDisplay: 'h = 145 cm, r = 30 cm',
      options: ['2.2 m²', '3.3 m²', '4.4 m²', '33 m²'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn: '2(22/7)(30)(175) = 33,000 cm² = 3.3 m².',
    ),
    // --- Hard (4) ---
    CurriculumQuestion(
      id: 'c10m12_q9',
      lessonId: 'c10_en_maths_p2_2627_ch12',
      promptKn: '',
      promptEn: 'A conical cavity (h = 2.4 cm, d = 1.4 cm) is cut from a solid cylinder of identical height and diameter. Find the total surface area (Ex. 12.1 Q8).',
      bigDisplay: 'l = √(0.7² + 2.4²) = 2.5',
      options: ['13.2 cm²', '15.4 cm²', '17.6 cm²', '22.0 cm²'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: '(22/7)(0.7)(4.8 + 0.7 + 2.5) = 2.2 × 8 = 17.6 cm².',
    ),
    CurriculumQuestion(
      id: 'c10m12_q10',
      lessonId: 'c10_en_maths_p2_2627_ch12',
      promptKn: '',
      promptEn: 'A cylindrical juice glass (d = 5 cm, h = 10 cm) has a raised hemispherical bottom reducing capacity. What is its ACTUAL capacity (π = 3.14, Ex. 6)?',
      bigDisplay: 'V_cyl − V_hemi',
      options: ['196.25 cm³', '163.54 cm³', '130.83 cm³', '98.12 cm³'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '196.25 − 32.71 = 163.54 cm³.',
    ),
    CurriculumQuestion(
      id: 'c10m12_q11',
      lessonId: 'c10_en_maths_p2_2627_ch12',
      promptKn: '',
      promptEn: 'A hemisphere + cone toy (r = 2 cm, h_cone = 2 cm) fits snugly inside a cylinder (r = 2 cm, h = 4 cm). What empty volume remains inside the cylinder (π = 3.14, Ex. 7)?',
      bigDisplay: '16π − 8π',
      options: ['12.56 cm³', '25.12 cm³', '37.68 cm³', '50.24 cm³'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: '50.24 − 25.12 = 25.12 cm³ (exact half of cylinder volume!).',
    ),
    CurriculumQuestion(
      id: 'c10m12_q12',
      lessonId: 'c10_en_maths_p2_2627_ch12',
      promptKn: '',
      promptEn: 'A cube (a = 5 cm) carries a hemisphere of d = 4.2 cm on top. Find its total surface area (Ex. 2).',
      bigDisplay: '6a² + πr²',
      options: ['150 cm²', '163.86 cm²', '177.72 cm²', '205.44 cm²'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '150 + (22/7)(2.1)² = 150 + 13.86 = 163.86 cm².',
    ),
  ],
);
