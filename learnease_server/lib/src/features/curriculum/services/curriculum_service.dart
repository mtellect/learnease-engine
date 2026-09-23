import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'i_curriculum_service.dart';

/// Curriculum service with canned topic data per track (POC ch.11).
///
/// Four tracks:
/// - **Nigerian** — NERDC / WAEC syllabus (local students).
/// - **Cambridge** — IGCSE / O-Level (British system).
/// - **US** — Common Core State Standards.
/// - **Australian** — ACARA / Australian Curriculum.
///
/// In production this would come from a curriculum content API or database.
class CurriculumService implements ICurriculumService {
  final _plans = <String, CurriculumPlan>{};
  int _seq = 0;
  String _nextId() => 'plan-${++_seq}';

  // ── Nigerian (NERDC / WAEC) ─────────────────────────────────────────

  static final _nigerianMaths = [
    _t('n', 'maths', 'nm-number', 'Number Sense', null, 1),
    _t('n', 'maths', 'nm-op', 'Operations', 'nm-number', 1),
    _t('n', 'maths', 'nm-fractions', 'Fractions & Decimals', 'nm-number', 2),
    _t('n', 'maths', 'nm-est', 'Estimation & Approximation', 'nm-number', 3),
    _t('n', 'maths', 'nm-algebra', 'Algebra', null, 2),
    _t('n', 'maths', 'nm-exp', 'Expressions & Equations', 'nm-algebra', 1),
    _t('n', 'maths', 'nm-ineq', 'Inequalities', 'nm-algebra', 2),
    _t('n', 'maths', 'nm-patterns', 'Patterns & Sequences', 'nm-algebra', 3),
    _t('n', 'maths', 'nm-geo', 'Geometry & Mensuration', null, 3),
    _t('n', 'maths', 'nm-angles', 'Angles', 'nm-geo', 1),
    _t('n', 'maths', 'nm-shapes', 'Shapes & Properties', 'nm-geo', 2),
    _t('n', 'maths', 'nm-mens', 'Mensuration', 'nm-geo', 3),
    _t('n', 'maths', 'nm-coord', 'Coordinate Geometry', 'nm-geo', 4),
    _t('n', 'maths', 'nm-stats', 'Statistics & Probability', null, 4),
    _t('n', 'maths', 'nm-data', 'Data Presentation', 'nm-stats', 1),
    _t('n', 'maths', 'nm-prob', 'Probability', 'nm-stats', 2),
  ];

  static final _nigerianEnglish = [
    _t('n', 'english', 'ne-reading', 'Reading Comprehension', null, 1),
    _t('n', 'english', 'ne-vocab', 'Vocabulary', 'ne-reading', 1),
    _t('n', 'english', 'ne-infer', 'Inference & Summary', 'ne-reading', 2),
    _t('n', 'english', 'ne-writing', 'Writing', null, 2),
    _t('n', 'english', 'ne-essay', 'Essay Writing', 'ne-writing', 1),
    _t('n', 'english', 'ne-letters', 'Letter Writing', 'ne-writing', 2),
    _t(
      'n',
      'english',
      'ne-compos',
      'Comprehension & Composition',
      'ne-writing',
      3,
    ),
    _t('n', 'english', 'ne-lang', 'Language Use', null, 3),
    _t('n', 'english', 'ne-grammar', 'Grammar & Syntax', 'ne-lang', 1),
    _t('n', 'english', 'ne-fig', 'Figures of Speech', 'ne-lang', 2),
    _t('n', 'english', 'ne-idom', 'Idioms & Collocations', 'ne-lang', 3),
  ];

  static final _nigerianScience = [
    _t('n', 'science', 'ns-life', 'Living Things', null, 1),
    _t('n', 'science', 'ns-cell', 'Cell Biology', 'ns-life', 1),
    _t('n', 'science', 'ns-org', 'Organ Systems', 'ns-life', 2),
    _t('n', 'science', 'ns-eco', 'Ecology', 'ns-life', 3),
    _t('n', 'science', 'ns-mat', 'Matter & Energy', null, 2),
    _t('n', 'science', 'ns-states', 'States of Matter', 'ns-mat', 1),
    _t('n', 'science', 'ns-chem', 'Chemical Reactions', 'ns-mat', 2),
    _t('n', 'science', 'ns-energy', 'Energy Transformations', 'ns-mat', 3),
    _t('n', 'science', 'ns-force', 'Force & Motion', null, 3),
    _t('n', 'science', 'ns-newton', "Newton's Laws", 'ns-force', 1),
    _t('n', 'science', 'ns-work', 'Work, Energy & Power', 'ns-force', 2),
  ];

  // ── Cambridge (IGCSE / O-Level) ─────────────────────────────────────

  static final _cambridgeMaths = [
    _t('c', 'maths', 'cm-number', 'Number', null, 1),
    _t('c', 'maths', 'cm-integers', 'Integers & Place Value', 'cm-number', 1),
    _t(
      'c',
      'maths',
      'cm-fractions',
      'Fractions, Decimals & Percentages',
      'cm-number',
      2,
    ),
    _t('c', 'maths', 'cm-ratio', 'Ratio & Proportion', 'cm-number', 3),
    _t('c', 'maths', 'cm-algebra', 'Algebra', null, 2),
    _t('c', 'maths', 'cm-simplify', 'Simplifying & Solving', 'cm-algebra', 1),
    _t('c', 'maths', 'cm-graphs', 'Graphs & Functions', 'cm-algebra', 2),
    _t('c', 'maths', 'cm-sequences', 'Sequences & nth Term', 'cm-algebra', 3),
    _t('c', 'maths', 'cm-shape', 'Shape & Space', null, 3),
    _t('c', 'maths', 'cm-measure', 'Measure & Mensuration', 'cm-shape', 1),
    _t('c', 'maths', 'cm-angles', 'Angles & Construction', 'cm-shape', 2),
    _t(
      'c',
      'maths',
      'cm-transform',
      'Transformations & Vectors',
      'cm-shape',
      3,
    ),
    _t('c', 'maths', 'cm-stats', 'Statistics & Probability', null, 4),
    _t(
      'c',
      'maths',
      'cm-collect',
      'Collecting & Representing Data',
      'cm-stats',
      1,
    ),
    _t('c', 'maths', 'cm-analys', 'Analysing Data', 'cm-stats', 2),
    _t('c', 'maths', 'cm-prob', 'Probability', 'cm-stats', 3),
  ];

  static final _cambridgeEnglish = [
    _t('c', 'english', 'ce-reading', 'Reading', null, 1),
    _t('c', 'english', 'ce-clos', 'Cloze & Comprehension', 'ce-reading', 1),
    _t('c', 'english', 'ce-infer', 'Inference & Analysis', 'ce-reading', 2),
    _t('c', 'english', 'ce-writ', 'Writing', null, 2),
    _t('c', 'english', 'ce-narr', 'Narrative & Descriptive', 'ce-writ', 1),
    _t(
      'c',
      'english',
      'ce-persuas',
      'Persuasive & Argumentative',
      'ce-writ',
      2,
    ),
    _t('c', 'english', 'ce-spoken', 'Spoken English', null, 3),
    _t('c', 'english', 'ce-drama', 'Drama & Role Play', 'ce-spoken', 1),
    _t('c', 'english', 'ce-debate', 'Debate & Discussion', 'ce-spoken', 2),
    _t('c', 'english', 'ce-lang', 'Language & Structure', null, 4),
    _t('c', 'english', 'ce-grammar', 'Grammar & Punctuation', 'ce-lang', 1),
    _t('c', 'english', 'ce-vocab', 'Vocabulary & Word Roots', 'ce-lang', 2),
  ];

  static final _cambridgeScience = [
    _t('c', 'science', 'cs-bio', 'Biology', null, 1),
    _t('c', 'science', 'cs-cells', 'Cells & Microscopy', 'cs-bio', 1),
    _t('c', 'science', 'cs-tissue', 'Tissues & Organisation', 'cs-bio', 2),
    _t(
      'c',
      'science',
      'cs-transport',
      'Transport in Living Things',
      'cs-bio',
      3,
    ),
    _t('c', 'science', 'cs-chem', 'Chemistry', null, 2),
    _t('c', 'science', 'cs-atom', 'Atomic Structure', 'cs-chem', 1),
    _t('c', 'science', 'cs-bond', 'Bonding & Structure', 'cs-chem', 2),
    _t(
      'c',
      'science',
      'cs-reaction',
      'Reactions & Stoichiometry',
      'cs-chem',
      3,
    ),
    _t('c', 'science', 'cs-phys', 'Physics', null, 3),
    _t('c', 'science', 'cs-forces', 'Forces & Motion', 'cs-phys', 1),
    _t('c', 'science', 'cs-energy', 'Energy Stores & Transfers', 'cs-phys', 2),
    _t('c', 'science', 'cs-waves', 'Waves & Sound', 'cs-phys', 3),
  ];

  // ── US (Common Core) ────────────────────────────────────────────────

  static final _usMaths = [
    _t('u', 'maths', 'um-number', 'Number & Operations', null, 1),
    _t('u', 'maths', 'um-ns', 'Number Sense & Place Value', 'um-number', 1),
    _t('u', 'maths', 'um-frac', 'Fractions & Decimals', 'um-number', 2),
    _t('u', 'maths', 'um-expr', 'Expressions & Equations', null, 2),
    _t('u', 'maths', 'um-eval', 'Evaluating Expressions', 'um-expr', 1),
    _t('u', 'maths', 'um-eq', 'One-Variable Equations', 'um-expr', 2),
    _t('u', 'maths', 'um-ineq', 'Inequalities', 'um-expr', 3),
    _t('u', 'maths', 'um-rp', 'Ratios & Proportional Relationships', null, 3),
    _t('u', 'maths', 'um-unit', 'Unit Rates & Ratios', 'um-rp', 1),
    _t('u', 'maths', 'um-pct', 'Percentages', 'um-rp', 2),
    _t('u', 'maths', 'um-geo', 'Geometry', null, 4),
    _t('u', 'maths', 'um-area', 'Area, Surface Area & Volume', 'um-geo', 1),
    _t('u', 'maths', 'um-py', 'Pythagorean Theorem', 'um-geo', 2),
    _t('u', 'maths', 'um-sp', 'Statistics & Probability', null, 5),
    _t('u', 'maths', 'um-data', 'Data Analysis & Displays', 'um-sp', 1),
    _t('u', 'maths', 'um-prob', 'Compound Events', 'um-sp', 2),
  ];

  static final _usEnglish = [
    _t('u', 'english', 'ue-rl', 'Reading: Literature', null, 1),
    _t('u', 'english', 'ue-char', 'Character & Theme Analysis', 'ue-rl', 1),
    _t('u', 'english', 'ue-fig', 'Figurative Language', 'ue-rl', 2),
    _t('u', 'english', 'ue-ri', 'Reading: Informational Text', null, 2),
    _t('u', 'english', 'ue-claim', 'Claim & Evidence', 'ue-ri', 1),
    _t('u', 'english', 'ue-struct', 'Text Structure & Purpose', 'ue-ri', 2),
    _t('u', 'english', 'ue-w', 'Writing', null, 3),
    _t('u', 'english', 'ue-narr', 'Narrative Writing', 'ue-w', 1),
    _t('u', 'english', 'ue-info', 'Informative / Explanatory', 'ue-w', 2),
    _t('u', 'english', 'ue-arg', 'Argumentative Writing', 'ue-w', 3),
    _t('u', 'english', 'ue-lang', 'Language & Conventions', null, 4),
    _t('u', 'english', 'ue-grammar', 'Grammar & Usage', 'ue-lang', 1),
    _t('u', 'english', 'ue-vocab', 'Vocabulary Acquisition', 'ue-lang', 2),
  ];

  static final _usScience = [
    _t('u', 'science', 'us-ls', 'Life Science', null, 1),
    _t('u', 'science', 'us-cells', 'Cells & Systems', 'us-ls', 1),
    _t('u', 'science', 'us-eco', 'Ecosystems & Interactions', 'us-ls', 2),
    _t('u', 'science', 'us-heredity', 'Heredity & Variation', 'us-ls', 3),
    _t('u', 'science', 'us-ps', 'Physical Science', null, 2),
    _t(
      'u',
      'science',
      'us-matter',
      'Structure & Properties of Matter',
      'us-ps',
      1,
    ),
    _t('u', 'science', 'us-chem', 'Chemical Reactions', 'us-ps', 2),
    _t('u', 'science', 'us-ef', 'Energy: Forces & Motion', null, 3),
    _t('u', 'science', 'us-forces', 'Forces & Newton Laws', 'us-ef', 1),
    _t('u', 'science', 'us-ework', 'Work & Energy', 'us-ef', 2),
    _t('u', 'science', 'us-ess', 'Earth & Space Science', null, 4),
    _t('u', 'science', 'us-plate', 'Plate Tectonics', 'us-ess', 1),
    _t('u', 'science', 'us-weather', 'Weather & Climate', 'us-ess', 2),
  ];

  // ── Australian (ACARA) ──────────────────────────────────────────────

  static final _australianMaths = [
    _t('a', 'maths', 'am-number', 'Number & Algebra', null, 1),
    _t('a', 'maths', 'am-props', 'Properties of Numbers', 'am-number', 1),
    _t(
      'a',
      'maths',
      'am-fraction',
      'Fractions, Decimals & Percentages',
      'am-number',
      2,
    ),
    _t('a', 'maths', 'am-fin', 'Financial Maths', 'am-number', 3),
    _t('a', 'maths', 'am-eq', 'Equations & Algebra', null, 2),
    _t('a', 'maths', 'am-sub', 'Substitution & Solving', 'am-eq', 1),
    _t('a', 'maths', 'am-linear', 'Linear Relationships', 'am-eq', 2),
    _t('a', 'maths', 'am-shape', 'Measurement & Geometry', null, 3),
    _t('a', 'maths', 'am-units', 'Units & Conversions', 'am-shape', 1),
    _t('a', 'maths', 'am-trig', 'Trigonometry', 'am-shape', 2),
    _t('a', 'maths', 'am-py', 'Pythagoras & Mensuration', 'am-shape', 3),
    _t('a', 'maths', 'am-stats', 'Statistics & Probability', null, 4),
    _t('a', 'maths', 'am-survey', 'Surveys & Data Analysis', 'am-stats', 1),
    _t('a', 'maths', 'am-chance', 'Chance & Probability', 'am-stats', 2),
  ];

  static final _australianEnglish = [
    _t('a', 'english', 'ae-reading', 'Reading & Viewing', null, 1),
    _t('a', 'english', 'ae-comp', 'Comprehension Strategies', 'ae-reading', 1),
    _t('a', 'english', 'ae-analys', 'Analysing Texts', 'ae-reading', 2),
    _t('a', 'english', 'ae-writing', 'Writing', null, 2),
    _t('a', 'english', 'ae-narr', 'Narrative & Imaginative', 'ae-writing', 1),
    _t('a', 'english', 'ae-persuasive', 'Persuasive Writing', 'ae-writing', 2),
    _t('a', 'english', 'ae-inform', 'Informative Writing', 'ae-writing', 3),
    _t('a', 'english', 'ae-speaking', 'Speaking & Listening', null, 3),
    _t(
      'a',
      'english',
      'ae-present',
      'Presentations & Recitals',
      'ae-speaking',
      1,
    ),
    _t('a', 'english', 'ae-discuss', 'Group Discussion', 'ae-speaking', 2),
    _t('a', 'english', 'ae-lang', 'Language', null, 4),
    _t('a', 'english', 'ae-grammar', 'Grammar & Vocabulary', 'ae-lang', 1),
    _t('a', 'english', 'ae-culture', 'Language & Culture', 'ae-lang', 2),
  ];

  static final _australianScience = [
    _t('a', 'science', 'as-bio', 'Biological Sciences', null, 1),
    _t('a', 'science', 'as-living', 'Living Things & Their Needs', 'as-bio', 1),
    _t('a', 'science', 'as-adapt', 'Adaptations & Environments', 'as-bio', 2),
    _t('a', 'science', 'as-chem', 'Chemical Sciences', null, 2),
    _t('a', 'science', 'as-matter', 'States & Mixtures', 'as-chem', 1),
    _t('a', 'science', 'as-sep', 'Separation Techniques', 'as-chem', 2),
    _t('a', 'science', 'as-phys', 'Physical Sciences', null, 3),
    _t('a', 'science', 'as-energy', 'Energy Transformations', 'as-phys', 1),
    _t('a', 'science', 'as-force', 'Forces & Motion', 'as-phys', 2),
    _t('a', 'science', 'as-elect', 'Electricity & Circuits', 'as-phys', 3),
    _t('a', 'science', 'as-ess', 'Earth & Space Sciences', null, 4),
    _t('a', 'science', 'as-rock', 'Rocks & The Rock Cycle', 'as-ess', 1),
    _t('a', 'science', 'as-water', 'Water & Weather', 'as-ess', 2),
  ];

  // ── Lookup table ────────────────────────────────────────────────────

  static Map<CurriculumTrack, Map<String, List<Topic>>> get _byTrack => {
    CurriculumTrack.nigerian: {
      'maths': _nigerianMaths,
      'english': _nigerianEnglish,
      'science': _nigerianScience,
    },
    CurriculumTrack.cambridge: {
      'maths': _cambridgeMaths,
      'english': _cambridgeEnglish,
      'science': _cambridgeScience,
    },
    CurriculumTrack.us: {
      'maths': _usMaths,
      'english': _usEnglish,
      'science': _usScience,
    },
    CurriculumTrack.australian: {
      'maths': _australianMaths,
      'english': _australianEnglish,
      'science': _australianScience,
    },
  };

  static Topic _t(
    String trackPrefix,
    String subject,
    String code,
    String name,
    String? parentId,
    int order,
  ) => Topic(
    id: '$trackPrefix-${subject.substring(0, 2)}-$code',
    subjectCode: subject,
    code: code,
    name: name,
    parentTopicId: parentId != null
        ? '$trackPrefix-${subject.substring(0, 2)}-$parentId'
        : null,
    curriculumTrack: CurriculumTrack.values.firstWhere(
      (t) =>
          t.name ==
          {
            'n': 'nigerian',
            'c': 'cambridge',
            'u': 'us',
            'a': 'australian',
          }[trackPrefix],
    ),
    order: order,
  );

  @override
  Future<List<Topic>> getTopics(
    Session session,
    String subjectCode,
    CurriculumTrack track,
  ) async {
    return _byTrack[track]?[subjectCode] ?? [];
  }

  @override
  Future<List<TopicNode>> getTopicTree(
    Session session,
    String subjectCode,
    CurriculumTrack track,
  ) async {
    final topics = await getTopics(session, subjectCode, track);
    return _buildTree(topics);
  }

  List<TopicNode> _buildTree(List<Topic> topics) {
    final byParent = <String?, List<Topic>>{};
    for (final t in topics) {
      byParent.putIfAbsent(t.parentTopicId, () => []).add(t);
    }

    List<TopicNode> build(String? parentId) {
      final children = byParent[parentId] ?? [];
      children.sort((a, b) => a.order.compareTo(b.order));
      return children
          .map(
            (t) => TopicNode(
              topic: t,
              children: build(t.id),
            ),
          )
          .toList();
    }

    return build(null);
  }

  @override
  Future<CurriculumPlan?> getPlan(
    Session session,
    String cycleId,
    String subjectLineId,
  ) async {
    return _plans['$cycleId:$subjectLineId'];
  }

  @override
  Future<CurriculumPlan> createPlan(
    Session session,
    String cycleId,
    String subjectLineId,
    String subjectCode,
    CurriculumTrack track,
    List<String> topicIds,
    Map<int, String> sessionTopicMap,
  ) async {
    final plan = CurriculumPlan(
      id: _nextId(),
      cycleId: cycleId,
      subjectLineId: subjectLineId,
      subjectCode: subjectCode,
      curriculumTrack: track,
      topicIds: topicIds,
      sessionTopicMap: sessionTopicMap,
      createdAt: DateTime.now().toUtc(),
    );
    _plans['$cycleId:$subjectLineId'] = plan;
    return plan;
  }
}
