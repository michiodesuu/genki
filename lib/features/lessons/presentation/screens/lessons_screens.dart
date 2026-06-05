import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/theme/sw_theme.dart';

// ─────────────────────────────────────────────────────────────────────
// Data models
// ─────────────────────────────────────────────────────────────────────
class _Radical {
  final String char, label;
  final bool mastered;
  const _Radical(this.char, this.label, {this.mastered = true});
}

class _QuizOption {
  final String jp, en;
  final bool correct;
  bool selected;
  _QuizOption({required this.jp, required this.en, required this.correct, this.selected = false});
}

// ─────────────────────────────────────────────────────────────────────
// Shared chrome — top bar + progress hairlines
// ─────────────────────────────────────────────────────────────────────
class _LessonTopBar extends StatelessWidget {
  final String counter;
  final Widget? trailing;
  final VoidCallback? onClose;

  const _LessonTopBar({required this.counter, this.trailing, this.onClose});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(22, 14, 22, 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: onClose ?? () => Navigator.maybePop(context),
                child: const Text('✕', style: TextStyle(fontFamily: SW.sans, fontSize: 16, color: SW.inkMute)),
              ),
              Text(counter, style: const TextStyle(fontFamily: SW.mono, fontSize: 12, color: SW.inkMute, letterSpacing: 1.6)),
              trailing ?? const Text('Skip', style: TextStyle(fontFamily: SW.sans, fontSize: 13, color: SW.inkMute)),
            ],
          ),
        ),
      ],
    );
  }
}

Widget _progressBar(int filled, int total) {
  return Padding(
    padding: const EdgeInsets.fromLTRB(22, 14, 22, 0),
    child: Row(
      children: List.generate(total, (i) => Expanded(
        child: Container(
          margin: EdgeInsets.only(right: i < total - 1 ? 4 : 0),
          height: 1.5,
          color: i < filled ? SW.ink : SW.ruleSoft,
        ),
      )),
    ),
  );
}

// ─────────────────────────────────────────────────────────────────────
// Radical composition chip
// ─────────────────────────────────────────────────────────────────────
class _RadicalChip extends StatelessWidget {
  final _Radical r;
  const _RadicalChip(this.r);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 44, height: 44,
          decoration: BoxDecoration(
            color: r.mastered ? SW.ink : SW.paper,
            shape: BoxShape.circle,
            border: r.mastered ? null : Border.all(color: SW.ink, width: 1.5),
          ),
          alignment: Alignment.center,
          child: Text(r.char, style: TextStyle(fontFamily: SW.serifJP, fontSize: 22, fontWeight: FontWeight.w500, color: r.mastered ? SW.paper : SW.ink)),
        ),
        const SizedBox(height: 4),
        Text(r.label, style: const TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 10, color: SW.inkMute)),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// 04 — Teaching screen (single kanji, taught in full)
// ─────────────────────────────────────────────────────────────────────
class TeachingScreen extends StatelessWidget {
  const TeachingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const radicals = [
      _Radical('日', 'sun',    mastered: true),
      _Radical('寺', 'temple', mastered: false),
    ];

    return Scaffold(
      backgroundColor: SW.paper,
      body: SafeArea(
        child: WashiBg(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _LessonTopBar(counter: 'TEACH · 02 / 06'),
              _progressBar(2, 6),

              Expanded(
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    // ── Kanji header ─────────────────────────────
                    Padding(
                      padding: const EdgeInsets.fromLTRB(22, 24, 22, 0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('時',
                            style: TextStyle(fontFamily: SW.serifJP, fontSize: 96, color: SW.ink, fontWeight: FontWeight.w500, height: 0.86),
                          ),
                          const SizedBox(width: 18),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Eyebrow('New kanji · 新出'),
                                  const SizedBox(height: 6),
                                  const Text('time, hour',
                                    style: TextStyle(fontFamily: SW.serif, fontSize: 26, color: SW.ink, fontWeight: FontWeight.w500, height: 1.1),
                                  ),
                                  const SizedBox(height: 10),
                                  _readingRow('音', 'ジ'),
                                  const SizedBox(height: 4),
                                  _readingRow('訓', 'とき'),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // ── Radical composition ──────────────────────
                    Padding(
                      padding: const EdgeInsets.fromLTRB(22, 20, 22, 0),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: SW.glass,
                          border: Border.all(color: SW.rule),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Eyebrow('How it\'s built · 成り立ち', color: SW.inkLight),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                _RadicalChip(radicals[0]),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 12),
                                  child: const Text('＋', style: TextStyle(fontFamily: SW.serif, fontSize: 18, color: SW.inkMute)),
                                ),
                                _RadicalChip(radicals[1]),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 12),
                                  child: const Text('→', style: TextStyle(fontFamily: SW.serif, fontSize: 18, color: SW.inkMute)),
                                ),
                                // Result
                                Column(
                                  children: [
                                    Container(
                                      width: 44, height: 44,
                                      decoration: BoxDecoration(border: Border.all(color: SW.shu)),
                                      alignment: Alignment.center,
                                      child: const Text('時', style: TextStyle(fontFamily: SW.serifJP, fontSize: 24, fontWeight: FontWeight.w500, color: SW.shu)),
                                    ),
                                    const SizedBox(height: 4),
                                    const Text('time', style: TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 10, color: SW.shu)),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            RichText(
                              text: const TextSpan(
                                style: TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 12.5, color: SW.inkSoft, height: 1.5),
                                children: [
                                  TextSpan(text: 'The '),
                                  TextSpan(text: 'sun', style: TextStyle(color: SW.ink, fontStyle: FontStyle.normal, fontWeight: FontWeight.w500)),
                                  TextSpan(text: ' over a '),
                                  TextSpan(text: 'temple', style: TextStyle(color: SW.ink, fontStyle: FontStyle.normal, fontWeight: FontWeight.w500)),
                                  TextSpan(text: ' — how the old ones marked the passing hours.'),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // ── Example sentence ─────────────────────────
                    Padding(
                      padding: const EdgeInsets.fromLTRB(22, 18, 22, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Eyebrow('In context · 例文', color: SW.inkLight),
                          const SizedBox(height: 8),
                          RichText(
                            text: TextSpan(
                              style: const TextStyle(fontFamily: SW.serifJP, fontSize: 18, color: SW.ink, height: 1.7),
                              children: [
                                const TextSpan(text: '今、'),
                                TextSpan(
                                  text: '時',
                                  style: TextStyle(
                                    color: SW.shu,
                                    decoration: TextDecoration.underline,
                                    decorationColor: SW.shu,
                                  ),
                                ),
                                const TextSpan(text: '間が ありますか。'),
                              ],
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            '"Do you have time right now?"',
                            style: TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 13, color: SW.inkMute),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),

              // ── CTA row ──────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 0, 22, 28),
                child: Row(
                  children: [
                    // Trace button (outline)
                    InkWell(
                      onTap: () {},
                      borderRadius: BorderRadius.circular(999),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(color: SW.ink),
                        ),
                        child: const Row(
                          children: [
                            Text('筆', style: TextStyle(fontFamily: SW.serifJP, fontSize: 15, color: SW.ink)),
                            SizedBox(width: 8),
                            Text('Trace', style: TextStyle(fontFamily: SW.sans, fontSize: 13, color: SW.ink, fontWeight: FontWeight.w500)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: PillBtn(
                        primary: true,
                        onTap: () => Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => const QuizScreen()),
                        ),
                        child: const Text('Got it · 次へ'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _readingRow(String label, String reading) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        SizedBox(
          width: 24,
          child: Text(label, style: const TextStyle(fontFamily: SW.mono, fontSize: 9, color: SW.inkLight, letterSpacing: 1.6)),
        ),
        const SizedBox(width: 8),
        Text(reading, style: const TextStyle(fontFamily: SW.serifJP, fontSize: 16, color: SW.ink)),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// 05 — Quiz / check (multiple-choice, immediate feedback)
// ─────────────────────────────────────────────────────────────────────
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});
  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> with SingleTickerProviderStateMixin {
  late final List<_QuizOption> _options;
  bool _answered = false;
  late AnimationController _feedbackCtrl;
  late Animation<Offset> _feedbackSlide;

  @override
  void initState() {
    super.initState();
    _options = [
      _QuizOption(jp: 'じかん', en: '— what time',            correct: false),
      _QuizOption(jp: 'じかん', en: 'time, hours',             correct: true),
      _QuizOption(jp: 'ときどき', en: 'sometimes',             correct: false),
      _QuizOption(jp: 'じこく', en: 'the time (on a clock)',   correct: false),
    ];
    _feedbackCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 300));
    _feedbackSlide = Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero)
        .animate(CurvedAnimation(parent: _feedbackCtrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _feedbackCtrl.dispose();
    super.dispose();
  }

  void _select(int idx) {
    if (_answered) return;
    HapticFeedback.selectionClick();
    setState(() {
      _options[idx].selected = true;
      _answered = true;
    });
    _feedbackCtrl.forward();
  }

  bool get _isCorrect => _options.any((o) => o.selected && o.correct);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SW.paper,
      body: SafeArea(
        child: WashiBg(
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _LessonTopBar(
                    counter: 'CHECK · 04 / 06',
                    trailing: Row(
                      children: List.generate(3, (_) => const Padding(
                        padding: EdgeInsets.only(left: 1),
                        child: Text('♥', style: TextStyle(fontFamily: SW.sans, fontSize: 18, color: SW.shu, height: 1)),
                      )),
                    ),
                  ),
                  _progressBar(4, 6),

                  // Prompt
                  const Padding(
                    padding: EdgeInsets.fromLTRB(22, 28, 22, 0),
                    child: Eyebrow('Choose the meaning · 意味は？'),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: Column(
                      children: [
                        Text('時間',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontFamily: SW.serifJP, fontSize: 72, color: SW.ink, height: 1.0, fontWeight: FontWeight.w500),
                        ),
                        SizedBox(height: 8),
                        Text('じかん',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontFamily: SW.serifJP, fontSize: 15, color: SW.inkMute, letterSpacing: 1.0),
                        ),
                      ],
                    ),
                  ),

                  // Options
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.fromLTRB(22, 0, 22, 0),
                      itemCount: _options.length,
                      itemBuilder: (ctx, i) {
                        final o = _options[i];
                        final isRight = o.selected && o.correct;
                        final isWrong = o.selected && !o.correct;

                        Color borderColor = SW.rule;
                        Color bgColor    = Colors.transparent;
                        if (_answered) {
                          if (isRight)  { borderColor = SW.ink; bgColor = SW.ink.withOpacity(0.05); }
                          if (isWrong)  { borderColor = SW.shu; bgColor = SW.shu.withOpacity(0.05); }
                        }

                        return GestureDetector(
                          onTap: () => _select(i),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                            decoration: BoxDecoration(
                              color: bgColor,
                              border: Border.all(color: borderColor),
                            ),
                            child: Row(
                              children: [
                                // Circle indicator
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 180),
                                  width: 26, height: 26,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: isRight ? SW.ink : Colors.transparent,
                                    border: Border.all(color: isRight ? SW.ink : isWrong ? SW.shu : SW.rule),
                                  ),
                                  alignment: Alignment.center,
                                  child: isRight
                                    ? const Icon(Icons.check, color: SW.paper, size: 14)
                                    : Text(
                                        String.fromCharCode(65 + i),
                                        style: TextStyle(fontFamily: SW.mono, fontSize: 11, color: isWrong ? SW.shu : SW.inkMute),
                                      ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Text(o.en,
                                    style: TextStyle(
                                      fontFamily: SW.serif,
                                      fontSize: 15,
                                      color: isRight ? SW.ink : isWrong ? SW.shu : SW.ink,
                                      fontWeight: isRight ? FontWeight.w600 : FontWeight.w500,
                                    ),
                                  ),
                                ),
                                if (isRight)
                                  const Text('正', style: TextStyle(fontFamily: SW.serifJP, fontSize: 14, color: SW.ink)),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),

              // ── Feedback bar slides up from bottom ─────────────
              if (_answered)
                Positioned(
                  left: 0, right: 0, bottom: 0,
                  child: SlideTransition(
                    position: _feedbackSlide,
                    child: Container(
                      decoration: BoxDecoration(
                        color: _isCorrect ? SW.glass : SW.shu.withOpacity(0.08),
                        border: Border(top: BorderSide(color: _isCorrect ? SW.ink : SW.shu)),
                      ),
                      padding: const EdgeInsets.fromLTRB(22, 16, 22, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              Hanko(_isCorrect ? '正' : '誤', size: 40, tilt: -5, fontSize: 20),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _isCorrect ? 'Correct · 時間 = time, hours' : 'Not quite · try again',
                                      style: const TextStyle(fontFamily: SW.serif, fontSize: 15, color: SW.ink, fontWeight: FontWeight.w500),
                                    ),
                                    const SizedBox(height: 2),
                                    const Text(
                                      '時 (hour) + 間 (interval) — the space between hours.',
                                      style: TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 12, color: SW.inkMute),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 14, bottom: 28),
                            child: PillBtn(
                              primary: true,
                              onTap: () => Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(builder: (_) => const LevelUpScreen()),
                              ),
                              child: const Text('Continue · 進む'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// 06 — Lesson complete + level progress
// ─────────────────────────────────────────────────────────────────────
class LevelUpScreen extends StatefulWidget {
  const LevelUpScreen({super.key});
  @override
  State<LevelUpScreen> createState() => _LevelUpScreenState();
}

class _LevelUpScreenState extends State<LevelUpScreen> with TickerProviderStateMixin {
  late final AnimationController _barCtrl;
  late final Animation<double>   _barOld;
  late final Animation<double>   _barNew;

  @override
  void initState() {
    super.initState();
    _barCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _barOld  = Tween<double>(begin: 0.0, end: 0.40).animate(CurvedAnimation(parent: _barCtrl, curve: const Interval(0.0, 0.5, curve: Curves.easeOut)));
    _barNew  = Tween<double>(begin: 0.0, end: 0.20).animate(CurvedAnimation(parent: _barCtrl, curve: const Interval(0.4, 1.0, curve: Curves.easeOut)));
    Future.delayed(const Duration(milliseconds: 400), () {
      if (mounted) _barCtrl.forward();
    });
  }

  @override
  void dispose() {
    _barCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const stats = [
      ('6',     'Items learned',  '4 kanji · 2 vocab'),
      ('100%',  'First-try',      'no mistakes'),
      ('+40',   'Gems',           'unit bonus'),
    ];

    return Scaffold(
      backgroundColor: SW.paper,
      body: SafeArea(
        child: WashiBg(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Top bar
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 14, 22, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.maybePop(context),
                      child: const Text('‹ Course', style: TextStyle(fontFamily: SW.sans, fontSize: 13, color: SW.inkMute)),
                    ),
                    const Eyebrow('Unit cleared · 修了'),
                    const Text('Share', style: TextStyle(fontFamily: SW.sans, fontSize: 13, color: SW.inkMute)),
                  ],
                ),
              ),

              // Full progress line
              const Padding(
                padding: EdgeInsets.fromLTRB(22, 14, 22, 0),
                child: Rule(),
              ),

              Expanded(
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    // ── Hero stamps ───────────────────────────────
                    Padding(
                      padding: const EdgeInsets.fromLTRB(22, 30, 22, 0),
                      child: Stack(
                        clipBehavior: Clip.none,
                        alignment: Alignment.center,
                        children: [
                          Column(
                            children: [
                              SizedBox(
                                width: 240, height: 100,
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  alignment: Alignment.center,
                                  children: [
                                    // Main stamp
                                    Transform.rotate(
                                      angle: -5 * math.pi / 180,
                                      child: const Hanko('修', size: 84, tilt: 0, fontSize: 40),
                                    ),
                                    // Side stamps
                                    Positioned(
                                      left: 14, top: 50,
                                      child: Transform.rotate(
                                        angle: 7 * math.pi / 180,
                                        child: const Hanko('時', size: 44, tilt: 0, fontSize: 20),
                                      ),
                                    ),
                                    Positioned(
                                      right: 14, top: 54,
                                      child: Transform.rotate(
                                        angle: -8 * math.pi / 180,
                                        child: const Hanko('間', size: 44, tilt: 0, fontSize: 20),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 26),
                              RichText(
                                textAlign: TextAlign.center,
                                text: const TextSpan(
                                  style: TextStyle(fontFamily: SW.serif, fontSize: 28, color: SW.ink, fontWeight: FontWeight.w500, height: 1.2, letterSpacing: -0.05),
                                  children: [
                                    TextSpan(text: 'You can tell the time\nin '),
                                    TextSpan(text: 'Japanese', style: TextStyle(fontStyle: FontStyle.italic, color: SW.shu)),
                                    TextSpan(text: ' now.'),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 10),
                              const Text(
                                'Six new items, all correct on the first pass.\nThey join your reviews tonight.',
                                textAlign: TextAlign.center,
                                style: TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 13, color: SW.inkMute, height: 1.5),
                              ),
                            ],
                          ),
                          // Vertical label
                          const Positioned(
                            right: 0, top: 0,
                            child: VertLabel('時間・修了', size: 11),
                          ),
                        ],
                      ),
                    ),

                    // ── Stat row ──────────────────────────────────
                    Padding(
                      padding: const EdgeInsets.fromLTRB(22, 28, 22, 0),
                      child: IntrinsicHeight(
                        child: Row(
                          children: stats.asMap().entries.map((e) {
                            final i = e.key;
                            final s = e.value;
                            return Expanded(
                              child: Container(
                                padding: EdgeInsets.only(left: i == 0 ? 0 : 10, right: 10),
                                decoration: i == 0 ? null : const BoxDecoration(
                                  border: Border(left: BorderSide(color: SW.rule)),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Eyebrow(s.$2, color: SW.inkLight),
                                    const SizedBox(height: 6),
                                    Text(s.$1,
                                      style: const TextStyle(fontFamily: SW.serif, fontSize: 30, color: SW.ink, fontWeight: FontWeight.w500, height: 1.0, letterSpacing: -0.1),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(s.$3,
                                      style: const TextStyle(fontFamily: SW.sans, fontSize: 10, color: SW.inkLight, height: 1.35),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ),

                    const Padding(
                      padding: EdgeInsets.fromLTRB(22, 24, 22, 0),
                      child: Rule(),
                    ),

                    // ── Level progress bar ────────────────────────
                    Padding(
                      padding: const EdgeInsets.fromLTRB(22, 18, 22, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Eyebrow('Level 13 progress · 進度'),
                              Text('3 / 5 UNITS', style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkMute, letterSpacing: 0.8)),
                            ],
                          ),
                          const SizedBox(height: 12),
                          // Animated progress bar
                          AnimatedBuilder(
                            animation: _barCtrl,
                            builder: (_, __) {
                              return SizedBox(
                                height: 4,
                                child: Stack(
                                  children: [
                                    // Background
                                    Container(color: SW.ruleSoft),
                                    // Old progress
                                    FractionallySizedBox(
                                      widthFactor: _barOld.value,
                                      child: Container(color: SW.inkLight),
                                    ),
                                    // New gained
                                    Positioned(
                                      left: MediaQuery.of(context).size.width * _barOld.value - 44,
                                      top: 0, bottom: 0,
                                      width: MediaQuery.of(context).size.width * _barNew.value,
                                      child: Container(color: SW.ink),
                                    ),
                                    // Tick marks (unit separators)
                                    ...([0.20, 0.40, 0.60, 0.80].map((frac) => Positioned(
                                      left: (MediaQuery.of(context).size.width - 44) * frac,
                                      top: -2, bottom: -2,
                                      width: 1,
                                      child: Container(color: SW.paper),
                                    ))),
                                  ],
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 8),
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('40%',
                                style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkLight, letterSpacing: 0.4, decoration: TextDecoration.lineThrough),
                              ),
                              Text('→ 60% · 2 units to checkpoint',
                                style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.shu, letterSpacing: 0.4),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 32),
                  ],
                ),
              ),

              // ── CTA ──────────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 0, 22, 28),
                child: Column(
                  children: [
                    PillBtn(
                      primary: true,
                      onTap: () => Navigator.maybePop(context),
                      child: const Text('Next unit · 場所 →'),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {},
                          child: Container(
                            decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: SW.shu))),
                            padding: const EdgeInsets.only(bottom: 2),
                            child: const Text('Study the grammar →', style: TextStyle(fontFamily: SW.sans, fontSize: 12, color: SW.shu)),
                          ),
                        ),
                        const SizedBox(width: 22),
                        GestureDetector(
                          onTap: () => Navigator.maybePop(context),
                          child: Container(
                            decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: SW.rule))),
                            padding: const EdgeInsets.only(bottom: 2),
                            child: const Text('Take a break', style: TextStyle(fontFamily: SW.sans, fontSize: 12, color: SW.inkMute)),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// Stubs kept for router compatibility
// ─────────────────────────────────────────────────────────────────────
class JourneyMapScreen extends StatelessWidget {
  const JourneyMapScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: SW.paper,
    appBar: AppBar(backgroundColor: SW.paper, elevation: 0, title: const Eyebrow('Journey · 旅路')),
    body: const Center(child: Text('Journey map — 60 levels', style: TextStyle(fontFamily: SW.serif, fontSize: 16, color: SW.inkMute))),
  );
}

class LevelDetailScreen extends StatelessWidget {
  const LevelDetailScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: SW.paper,
    appBar: AppBar(backgroundColor: SW.paper, elevation: 0, title: const Eyebrow('Level · 階')),
    body: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Level 13 · 時間', style: TextStyle(fontFamily: SW.serifJP, fontSize: 32, color: SW.ink)),
          const SizedBox(height: 16),
          PillBtn(
            primary: true,
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TeachingScreen())),
            child: const Text('Start lesson'),
          ),
        ],
      ),
    ),
  );
}

class LessonIntroScreen extends StatelessWidget {
  const LessonIntroScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: SW.paper,
    body: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Lesson intro', style: TextStyle(fontFamily: SW.serif, fontSize: 20, color: SW.ink)),
          const SizedBox(height: 24),
          PillBtn(
            primary: true,
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TeachingScreen())),
            child: const Text('Begin · はじめる'),
          ),
        ],
      ),
    ),
  );
}
